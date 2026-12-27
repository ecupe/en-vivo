// EN VIVO - navegador real para la PC del setup (complemento de VISE).
// El script en_vivo.luau manda eventos "en_vivo.web"; este complemento abre Edge (o Chrome) con un
// perfil propio y lo coloca justo encima del hueco de la pantalla de la PC.
// No toca la memoria del juego.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <tlhelp32.h>
#include <dwmapi.h>
#include <userenv.h>
#include <shlobj.h>
#include <mmdeviceapi.h>
#include <audiopolicy.h>
#include <string>
#include <vector>
#include <map>
#include <set>
#include <mutex>
#include <thread>
#include <atomic>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include "vise.h"

namespace {
struct Orden { std::string cmd, app; double x = 0, y = 0, w = 0, h = 0, v = 0; };
struct Pagina { const char* app; const wchar_t* url; bool completa, juego = false; int alto = 0; }; // alto: juegos de tamano fijo, para agrandarlos
// Solo se abren estas direcciones; desde ahi navegas a donde quieras.
const Pagina PAGINAS[] = {
    { "google", L"https://www.google.com/", true },
    { "youtube", L"https://www.youtube.com/", false },
    { "spotify", L"https://open.spotify.com/", false },
    // Juegos 3D gratis, siempre en la pagina de quien los hizo.
    { "zombie", L"https://www.adityabawankule.io/game/zombie-town/index.html", false, true, 640 },
    { "hexgl", L"https://hexgl.bkcore.com/play/", false, true },
    { "slow", L"https://slowroads.io/", false, true },
    { "poly", L"https://www.kodub.com/apps/polytrack", false, true },
    { "bruno", L"https://bruno-simon.com/", false, true },
    { "q1k3", L"https://phoboslab.org/q1k3/", false, true },
    { "krunker", L"https://krunker.io/", false, true },
};

const vise_host_api_v1* g_host = nullptr;
vise_handle_t g_sub{};
std::mutex g_mx;
std::vector<Orden> g_cola;
std::thread g_hilo;
std::atomic<bool> g_fin{ false };

vise_str_view_t V(const char* s) { return { s, strlen(s) }; }
void registrar(const std::string& t) { if (g_host) g_host->log(g_host->ctx, VISE_LOG_INFO, { t.data(), t.size() }); }
void emitir(const char* nombre, const std::string& json) {
    if (g_host) g_host->emit_event(g_host->ctx, V(nombre), { json.data(), json.size() }, VISE_EVENT_EMIT_DEFERRED);
}

// El mensaje es un JSON plano: basta con buscar la clave.
size_t valor(const std::string& j, const char* k) {
    std::string b = std::string("\"") + k + "\"";
    size_t p = j.find(b);
    if (p == std::string::npos) return p;
    p += b.size();
    while (p < j.size() && (j[p] == ' ' || j[p] == ':')) p++;
    return p;
}
double num(const std::string& j, const char* k) {
    size_t p = valor(j, k);
    if (p == std::string::npos) return 0;
    double v = strtod(j.c_str() + p, nullptr);
    return std::isfinite(v) ? v : 0;
}
std::string txt(const std::string& j, const char* k) {
    size_t p = valor(j, k);
    if (p == std::string::npos || p >= j.size() || j[p] != '"') return "";
    size_t q = j.find('"', p + 1);
    return q == std::string::npos ? "" : j.substr(p + 1, q - p - 1);
}

void VISE_CALL al_recibir(void*, vise_str_view_t, vise_str_view_t p) {
    if (!p.data || !p.len) return;
    std::string j(p.data, p.len);
    Orden o{ txt(j, "cmd"), txt(j, "app"), num(j, "x"), num(j, "y"), num(j, "w"), num(j, "h"), num(j, "v") };
    std::lock_guard<std::mutex> l(g_mx);
    if (g_cola.size() < 256) g_cola.push_back(o);
}

// ---- Raton para el escritorio de la PC --------------------------------------
std::atomic<long> g_dx{ 0 }, g_dy{ 0 }, g_rueda{ 0 }, g_clic{ 0 };
HHOOK g_gancho = nullptr;
HWND g_juego = nullptr;
LRESULT CALLBACK raton(int n, WPARAM w, LPARAM l) {
    if (n == HC_ACTION && GetForegroundWindow() == g_juego) {
        auto* m = reinterpret_cast<MSLLHOOKSTRUCT*>(l);
        if (w == WM_MOUSEMOVE) {
            POINT c;
            if (GetCursorPos(&c)) { g_dx += m->pt.x - c.x; g_dy += m->pt.y - c.y; }
        } else if (w == WM_LBUTTONDOWN) g_clic++;
        else if (w == WM_MOUSEWHEEL) g_rueda += (short)HIWORD(m->mouseData);
    }
    return CallNextHookEx(nullptr, n, w, l);
}

struct Navegador {
    HANDLE proceso = nullptr, trabajo = nullptr;
    DWORD pid = 0;
    std::map<std::string, HWND> ventanas;
    std::string actual, esperando;  // app en pantalla / app que se esta abriendo
    ULONGLONG espera_hasta = 0, nacio = 0;
    double rx = 0, ry = 0, rw = 1, rh = 1;
    std::vector<std::pair<HWND, ULONGLONG>> por_cerrar; // juegos que se estan cerrando
    static bool es_juego(const std::string& a) { for (auto& p : PAGINAS) if (a == p.app) return p.juego; return false; }
    bool visible = false, tuvo_foco = false, os_abierto = false, oculto_por_foco = false;
    float volumen = 1.f, puesto = -1.f;
    ULONGLONG agrandar_en = 0;

    // Usa el zoom del propio navegador (Ctrl 0 y Ctrl +) hasta el mayor que quepa.
    void agrandar(HWND h) {
        int alto = 0;
        for (auto& p : PAGINAS) if (actual == p.app) alto = p.alto;
        RECT c{}; GetClientRect(h, &c);
        double cabe = alto ? (c.bottom - 40) * 96.0 / std::max<UINT>(96, GetDpiForWindow(h)) / alto : 0;
        std::vector<INPUT> v;
        auto tecla = [&](WORD k, bool sube) { INPUT i{}; i.type = INPUT_KEYBOARD; i.ki.wVk = k; i.ki.dwFlags = sube ? KEYEVENTF_KEYUP : 0; v.push_back(i); };
        tecla(VK_CONTROL, false); tecla('0', false); tecla('0', true);
        for (double paso : { 1.1, 1.25, 1.5, 1.75, 2.0, 2.5, 3.0 }) if (paso <= cabe) { tecla(VK_ADD, false); tecla(VK_ADD, true); }
        tecla(VK_CONTROL, true);
        SendInput((UINT)v.size(), v.data(), sizeof(INPUT));
    }

    static BOOL CALLBACK buscar_juego(HWND h, LPARAM l) {
        DWORD p = 0; GetWindowThreadProcessId(h, &p);
        if (p != GetCurrentProcessId() || !IsWindowVisible(h) || GetWindow(h, GW_OWNER)) return TRUE;
        wchar_t c[64] = L""; GetClassNameW(h, c, 64);
        if (!wcscmp(c, L"ConsoleWindowClass")) return TRUE;
        RECT r; GetClientRect(h, &r);
        auto* m = reinterpret_cast<std::pair<HWND, LONG>*>(l);
        if (r.right * r.bottom > m->second) *m = { h, r.right * r.bottom };
        return TRUE;
    }
    void juego() {
        if (g_juego && IsWindow(g_juego)) return;
        std::pair<HWND, LONG> m{ nullptr, 0 };
        EnumWindows(buscar_juego, (LPARAM)&m);
        g_juego = m.first;
    }

    std::vector<HWND> lista_ventanas() {
        struct D { DWORD pid; std::vector<HWND> v; } d{ pid, {} };
        EnumWindows([](HWND h, LPARAM l) -> BOOL {
            auto* d = reinterpret_cast<D*>(l);
            DWORD p = 0; GetWindowThreadProcessId(h, &p);
            wchar_t c[64] = L""; GetClassNameW(h, c, 64);
            if (p == d->pid && IsWindowVisible(h) && !GetWindow(h, GW_OWNER) && !wcsncmp(c, L"Chrome_WidgetWin_", 17)
                && GetWindowTextLengthW(h) > 0) d->v.push_back(h);
            return TRUE;
        }, (LPARAM)&d);
        return d.v;
    }

    static std::wstring ejecutable() {
        const std::pair<const wchar_t*, const wchar_t*> c[] = {
            { L"ProgramFiles(x86)", L"\\Microsoft\\Edge\\Application\\msedge.exe" },
            { L"ProgramFiles", L"\\Microsoft\\Edge\\Application\\msedge.exe" },
            { L"ProgramFiles", L"\\Google\\Chrome\\Application\\chrome.exe" },
            { L"ProgramFiles(x86)", L"\\Google\\Chrome\\Application\\chrome.exe" } };
        for (auto& x : c) {
            wchar_t b[MAX_PATH]; DWORD n = GetEnvironmentVariableW(x.first, b, MAX_PATH);
            if (!n || n >= MAX_PATH) continue;
            std::wstring r = std::wstring(b) + x.second;
            if (GetFileAttributesW(r.c_str()) != INVALID_FILE_ATTRIBUTES) return r;
        }
        return L"";
    }
    static std::wstring perfil() {
        wchar_t b[MAX_PATH]; DWORD n = GetEnvironmentVariableW(L"EN_VIVO_PERFIL", b, MAX_PATH); // solo para pruebas
        if (n && n < MAX_PATH) return b;
        n = GetEnvironmentVariableW(L"LOCALAPPDATA", b, MAX_PATH);
        return (n && n < MAX_PATH) ? std::wstring(b) + L"\\EnVivoPC\\navegador" : L"";
    }

    bool vivo() const { return proceso && WaitForSingleObject(proceso, 0) == WAIT_TIMEOUT; }
    void limpiar() {
        if (proceso) CloseHandle(proceso);
        if (trabajo) CloseHandle(trabajo);
        proceso = trabajo = nullptr; pid = 0; por_cerrar.clear(); ventanas.clear(); esperando.clear(); visible = false; puesto = -1;
    }

    RECT hueco() {
        RECT c{}; GetClientRect(g_juego, &c);
        POINT o{ 0, 0 }; ClientToScreen(g_juego, &o);
        RECT r;
        r.left = o.x + (LONG)(rx * c.right); r.top = o.y + (LONG)(ry * c.bottom);
        r.right = r.left + std::max<LONG>(400, (LONG)(rw * c.right)); r.bottom = r.top + std::max<LONG>(300, (LONG)(rh * c.bottom));
        return r;
    }

    // Si el juego corre como administrador, Edge y Chrome se cierran y se vuelven a abrir solos con permisos
    // normales, y se pierde la ventana. Por eso el navegador se abre desde el principio con los permisos del
    // Explorador de Windows (los de tu usuario). Nunca se abre como administrador.
    static bool crear_normal(const std::wstring& exe, std::wstring cl, PROCESS_INFORMATION& pi) {
        DWORD ep = 0; GetWindowThreadProcessId(GetShellWindow(), &ep);
        HANDLE ex = ep ? OpenProcess(PROCESS_CREATE_PROCESS | PROCESS_QUERY_LIMITED_INFORMATION, FALSE, ep) : nullptr;
        if (!ex) return false;
        HANDLE tk = nullptr; void* amb = nullptr;
        if (OpenProcessToken(ex, TOKEN_QUERY | TOKEN_DUPLICATE, &tk)) { CreateEnvironmentBlock(&amb, tk, FALSE); CloseHandle(tk); }
        SIZE_T n = 0; InitializeProcThreadAttributeList(nullptr, 1, 0, &n);
        std::vector<char> mem(n);
        STARTUPINFOEXW si{}; si.StartupInfo.cb = sizeof si;
        si.lpAttributeList = reinterpret_cast<LPPROC_THREAD_ATTRIBUTE_LIST>(mem.data());
        bool ok = false;
        if (InitializeProcThreadAttributeList(si.lpAttributeList, 1, 0, &n)) {
            if (UpdateProcThreadAttribute(si.lpAttributeList, 0, PROC_THREAD_ATTRIBUTE_PARENT_PROCESS, &ex, sizeof ex, nullptr, nullptr))
                ok = CreateProcessW(exe.c_str(), cl.data(), nullptr, nullptr, FALSE,
                    CREATE_SUSPENDED | EXTENDED_STARTUPINFO_PRESENT | CREATE_UNICODE_ENVIRONMENT, amb, nullptr, &si.StartupInfo, &pi);
            DeleteProcThreadAttributeList(si.lpAttributeList);
        }
        if (!ok) registrar("[en_vivo_web] no pude usar los permisos del Explorador, error " + std::to_string(GetLastError()));
        if (amb) DestroyEnvironmentBlock(amb);
        CloseHandle(ex);
        return ok;
    }
    static bool elevado() {
        HANDLE t = nullptr; TOKEN_ELEVATION e{}; DWORD n = 0;
        if (!OpenProcessToken(GetCurrentProcess(), TOKEN_QUERY, &t)) return false;
        bool r = GetTokenInformation(t, TokenElevation, &e, sizeof e, &n) && e.TokenIsElevated; CloseHandle(t);
        return r;
    }

    bool lanzar(const Pagina& p) {
        std::wstring exe = ejecutable(), dir = perfil();
        if (exe.empty() || dir.empty()) { emitir("en_vivo.web.estado", "{\"error\":\"No encontre Edge ni Chrome\"}"); return false; }
        SHCreateDirectoryExW(nullptr, dir.c_str(), nullptr);
        RECT r = hueco();
        wchar_t g[128];
        swprintf(g, 128, L" --window-position=%ld,%ld --window-size=%ld,%ld", r.left, r.top, r.right - r.left, r.bottom - r.top);
        std::wstring cl = L"\"" + exe + L"\" --user-data-dir=\"" + dir + L"\" --no-first-run --no-default-browser-check"
            L" --hide-crash-restore-bubble --disable-background-mode" + g + (p.completa ? L" --new-window " : L" --app=") + p.url;
        STARTUPINFOW si{ sizeof si }; PROCESS_INFORMATION pi{};
        bool primero = !vivo();
        if (primero) limpiar();
        if (!crear_normal(exe, cl, pi) && (elevado() || !CreateProcessW(exe.c_str(), cl.data(), nullptr, nullptr, FALSE, CREATE_SUSPENDED, nullptr, nullptr, &si, &pi))) {
            emitir("en_vivo.web.estado", "{\"error\":\"No pude abrir el navegador\"}"); return false;
        }
        if (primero) {
            // Si el juego se cierra, el navegador se cierra con el.
            trabajo = CreateJobObjectW(nullptr, nullptr);
            JOBOBJECT_EXTENDED_LIMIT_INFORMATION li{}; li.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
            SetInformationJobObject(trabajo, JobObjectExtendedLimitInformation, &li, sizeof li);
            BOOL enlazado = AssignProcessToJobObject(trabajo, pi.hProcess);
            registrar(std::string("[en_vivo_web] abro el navegador; juego como administrador: ") + (elevado() ? "si" : "no") + ", enlazado: " + (enlazado ? "si" : "no"));
            proceso = pi.hProcess; pid = pi.dwProcessId; nacio = GetTickCount64();
        } else CloseHandle(pi.hProcess);
        ResumeThread(pi.hThread); CloseHandle(pi.hThread);
        esperando = p.app; espera_hasta = GetTickCount64() + 20000;
        return true;
    }

    // Pasa el foco aunque la ventana activa sea de otro programa.
    static void enfocar(HWND h) {
        HWND f = GetForegroundWindow();
        if (f == h) return;
        DWORD yo = GetCurrentThreadId(), t = f ? GetWindowThreadProcessId(f, nullptr) : 0;
        bool u = t && t != yo && AttachThreadInput(yo, t, TRUE);
        SetForegroundWindow(h);
        if (u) AttachThreadInput(yo, t, FALSE);
    }

    void colocar(HWND h, bool forzar) {
        RECT r = hueco(), v{}, e{};
        GetWindowRect(h, &v);
        HMONITOR mon = MonitorFromWindow(h, MONITOR_DEFAULTTONEAREST);
        MONITORINFO mi{ sizeof mi }; GetMonitorInfoW(mon, &mi);
        if (!forzar && v.left <= mi.rcMonitor.left && v.top <= mi.rcMonitor.top && v.right >= mi.rcMonitor.right && v.bottom >= mi.rcMonitor.bottom)
            return; // video a pantalla completa: se respeta
        if (IsIconic(h) || IsZoomed(h)) ShowWindow(h, SW_RESTORE);
        RECT b{ 0, 0, 0, 0 }; // Windows deja un borde invisible alrededor
        if (SUCCEEDED(DwmGetWindowAttribute(h, DWMWA_EXTENDED_FRAME_BOUNDS, &e, sizeof e)) && e.right > e.left)
            b = { e.left - v.left, e.top - v.top, v.right - e.right, v.bottom - e.bottom };
        if (b.left < 0 || b.left > 30 || b.right < 0 || b.right > 30 || b.bottom < 0 || b.bottom > 30 || b.top < 0 || b.top > 30) b = { 0, 0, 0, 0 };
        RECT q{ r.left - b.left, r.top - b.top, r.right + b.right, r.bottom + b.bottom };
        if (forzar || memcmp(&q, &v, sizeof q))
            SetWindowPos(h, HWND_TOPMOST, q.left, q.top, q.right - q.left, q.bottom - q.top, SWP_NOACTIVATE | SWP_SHOWWINDOW);
    }

    void mostrar(const std::string& app) {
        for (auto it = ventanas.begin(); it != ventanas.end();) {
            if (it->first == app || !IsWindow(it->second)) { ++it; continue; }
            ShowWindow(it->second, SW_HIDE);
            if (!es_juego(it->first)) { ++it; continue; }
            PostMessageW(it->second, WM_CLOSE, 0, 0); // un solo juego abierto a la vez
            por_cerrar.push_back({ it->second, GetTickCount64() });
            it = ventanas.erase(it);
        }
        HWND h = ventanas[app];
        ShowWindow(h, SW_SHOWNA);
        colocar(h, true);
        colocar(h, true); // la segunda vez ya se conoce el borde
        enfocar(h);
        RECT r = hueco();
        ClipCursor(nullptr);
        SetCursorPos((r.left + r.right) / 2, (r.top + r.bottom) / 2);
        visible = true; tuvo_foco = false; oculto_por_foco = false;
        agrandar_en = 0;
        for (auto& p : PAGINAS) if (app == p.app && p.alto) agrandar_en = GetTickCount64() + 1500;
        emitir("en_vivo.web.estado", "{\"visible\":true}");
    }
    void ocultar(bool volver) {
        auto it = ventanas.find(actual);
        if (it != ventanas.end() && IsWindow(it->second)) {
            SetWindowPos(it->second, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE);
            if (volver && g_juego) enfocar(g_juego);
            ShowWindow(it->second, SW_HIDE);
            if (es_juego(actual)) { // un juego escondido seguiria gastando la tarjeta grafica: se cierra
                PostMessageW(it->second, WM_CLOSE, 0, 0);
                por_cerrar.push_back({ it->second, GetTickCount64() });
                ventanas.erase(it);
            }
        }
        visible = false; actual.clear(); esperando.clear();
        emitir("en_vivo.web.estado", "{\"visible\":false}");
    }
    void cerrar() {
        if (visible) ocultar(true);
        puesto = -1; aplicar_volumen(1.f);
        for (auto& [a, h] : ventanas) if (IsWindow(h)) PostMessageW(h, WM_CLOSE, 0, 0);
        if (proceso) WaitForSingleObject(proceso, 4000);
        limpiar();
    }

    // Baja solo el sonido de este navegador (busca sus procesos hijos).
    void aplicar_volumen(float v) {
        if (!pid || std::fabs(v - puesto) < 0.01f) return;
        std::set<DWORD> mios{ pid };
        HANDLE s = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
        if (s == INVALID_HANDLE_VALUE) return;
        PROCESSENTRY32W e{ sizeof e };
        for (BOOL k = Process32FirstW(s, &e); k; k = Process32NextW(s, &e)) if (e.th32ParentProcessID == pid) mios.insert(e.th32ProcessID);
        CloseHandle(s);
        IMMDeviceEnumerator* en = nullptr; IMMDevice* d = nullptr; IAudioSessionManager2* m = nullptr; IAudioSessionEnumerator* l = nullptr;
        bool hecho = false;
        if (SUCCEEDED(CoCreateInstance(__uuidof(MMDeviceEnumerator), nullptr, CLSCTX_ALL, IID_PPV_ARGS(&en)))
            && SUCCEEDED(en->GetDefaultAudioEndpoint(eRender, eMultimedia, &d))
            && SUCCEEDED(d->Activate(__uuidof(IAudioSessionManager2), CLSCTX_ALL, nullptr, (void**)&m))
            && SUCCEEDED(m->GetSessionEnumerator(&l))) {
            int n = 0; l->GetCount(&n);
            for (int i = 0; i < n; i++) {
                IAudioSessionControl* c = nullptr; IAudioSessionControl2* c2 = nullptr; ISimpleAudioVolume* sv = nullptr; DWORD p = 0;
                if (SUCCEEDED(l->GetSession(i, &c)) && SUCCEEDED(c->QueryInterface(IID_PPV_ARGS(&c2))) && SUCCEEDED(c2->GetProcessId(&p))
                    && mios.count(p) && SUCCEEDED(c->QueryInterface(IID_PPV_ARGS(&sv)))) { sv->SetMasterVolume(v, nullptr); hecho = true; }
                if (sv) sv->Release(); if (c2) c2->Release(); if (c) c->Release();
            }
        }
        if (l) l->Release(); if (m) m->Release(); if (d) d->Release(); if (en) en->Release();
        if (hecho) puesto = v;
    }

    void orden(const Orden& o) {
        juego();
        if (!g_juego) return;
        if (o.cmd == "abrir") {
            if (o.w > 0.05 && o.h > 0.05 && o.x >= 0 && o.y >= 0 && o.x + o.w <= 1.001 && o.y + o.h <= 1.001) { rx = o.x; ry = o.y; rw = o.w; rh = o.h; }
            for (auto& p : PAGINAS) if (o.app == p.app) {
                actual = o.app;
                auto it = ventanas.find(o.app);
                if (vivo() && it != ventanas.end() && IsWindow(it->second)) mostrar(o.app);
                else if (esperando != o.app) { if (!lanzar(p)) actual.clear(); }
            }
        } else if (o.cmd == "ocultar") ocultar(true);
        else if (o.cmd == "cerrar") cerrar();
        else if (o.cmd == "volumen") volumen = (float)std::clamp(o.v, 0.0, 1.0);
        else if (o.cmd == "os") {
            os_abierto = o.v > 0.5;
            if (os_abierto && !g_gancho) g_gancho = SetWindowsHookExW(WH_MOUSE_LL, raton, GetModuleHandleW(nullptr), 0);
            if (!os_abierto && g_gancho) { UnhookWindowsHookEx(g_gancho); g_gancho = nullptr; }
            g_dx = g_dy = g_rueda = g_clic = 0;
        } else if (o.cmd == "hola") {
                SYSTEMTIME f; GetLocalTime(&f); // el reloj de la PC del juego muestra la fecha de hoy
                char b[80]; snprintf(b, sizeof b, "{\"listo\":true,\"fecha\":\"%04d-%02d-%02d\"}", f.wYear, f.wMonth, f.wDay);
                emitir("en_vivo.web.estado", b);
            }
        else if (visible && GetForegroundWindow() != nullptr) { // el mando mueve el raton de verdad
            INPUT i{}; i.type = INPUT_MOUSE;
            if (o.cmd == "mover") { i.mi.dwFlags = MOUSEEVENTF_MOVE; POINT c; GetCursorPos(&c); SetCursorPos(c.x + (int)o.x, c.y + (int)o.y); return; }
            if (o.cmd == "rueda") { i.mi.dwFlags = MOUSEEVENTF_WHEEL; i.mi.mouseData = (DWORD)(int)o.v; SendInput(1, &i, sizeof i); return; }
            if (o.cmd == "clic") {
                POINT c; GetCursorPos(&c); RECT r{}; GetWindowRect(ventanas[actual], &r);
                if (!PtInRect(&r, c)) return;
                INPUT d[2]{}; d[0].type = d[1].type = INPUT_MOUSE; d[0].mi.dwFlags = MOUSEEVENTF_LEFTDOWN; d[1].mi.dwFlags = MOUSEEVENTF_LEFTUP;
                SendInput(2, d, sizeof(INPUT));
            }
        }
    }

    void vigilar() {
        ULONGLONG t = GetTickCount64();
        if (proceso && !vivo()) {
            bool pronto = t - nacio < 8000 && por_cerrar.empty();
            if (pronto) { DWORD c = 0; GetExitCodeProcess(proceso, &c); registrar("[en_vivo_web] el navegador se cerro a los " + std::to_string(t - nacio) + " ms, codigo " + std::to_string(c)); }
            bool sola = !por_cerrar.empty() && !visible && esperando.empty(); // se cerro por ser el ultimo juego
            std::string volver_a = !por_cerrar.empty() && !visible ? esperando : std::string();
            limpiar(); actual.clear();
            if (sola) return;
            if (!volver_a.empty()) { // pidieron otra pagina justo mientras se cerraba
                for (auto& p : PAGINAS) if (volver_a == p.app) { actual = volver_a; if (!lanzar(p)) actual.clear(); }
                return;
            }
            emitir("en_vivo.web.estado", pronto ? "{\"error\":\"El navegador se cerro al abrir. Intentalo otra vez\",\"visible\":false}" : "{\"visible\":false}");
            if (g_juego) enfocar(g_juego);
            return;
        }
        for (size_t i = 0; i < por_cerrar.size();) {
            if (!IsWindow(por_cerrar[i].first)) { por_cerrar.erase(por_cerrar.begin() + i); continue; }
            // Si la pagina pregunta "seguro que quieres salir" y no queda nada mas abierto, se cierra el navegador.
            if (t - por_cerrar[i].second > 2500 && ventanas.empty() && esperando.empty() && trabajo) { TerminateJobObject(trabajo, 0); return; }
            i++;
        }
        if (!esperando.empty()) {
            for (HWND h : lista_ventanas()) {
                bool conocida = false;
                for (auto& [a, k] : ventanas) if (k == h) conocida = true;
                for (auto& q : por_cerrar) if (q.first == h) conocida = true;
                if (conocida) continue;
                std::string app = esperando; esperando.clear();
                ventanas[app] = h;
                if (actual == app) mostrar(app); else ShowWindow(h, SW_HIDE);
                break;
            }
            if (!esperando.empty() && t > espera_hasta) {
                esperando.clear(); actual.clear();
                emitir("en_vivo.web.estado", "{\"error\":\"El navegador tarda demasiado\",\"visible\":false}");
            }
            return;
        }
        if (!visible) return;
        HWND h = ventanas[actual], f = GetForegroundWindow();
        if (!IsWindow(h) || !(IsWindowVisible(h) || oculto_por_foco)) { ventanas.erase(actual); ocultar(false); enfocar(g_juego); return; }
        DWORD pf = 0; if (f) GetWindowThreadProcessId(f, &pf);
        if (pf == pid) {
            // Los juegos encierran el raton para mirar alrededor: solo se suelta el encierro del juego grande.
            if (!tuvo_foco || !es_juego(actual)) ClipCursor(nullptr);
            tuvo_foco = true;
            if (agrandar_en && t > agrandar_en && f == h) { agrandar_en = 0; agrandar(h); }
            if (GetAsyncKeyState(VK_HOME) & 0x8000) { ocultar(true); return; }
        } else if (f == g_juego) {
            if (oculto_por_foco) { ShowWindow(h, SW_SHOWNA); colocar(h, true); oculto_por_foco = false; enfocar(h); return; }
            if (tuvo_foco && (GetAsyncKeyState(VK_LBUTTON) & 0x8001)) { ocultar(false); return; } // clic fuera: vuelve al escritorio
        } else if (f && !oculto_por_foco) { // cambiaste a otro programa: no tapar
            ShowWindow(h, SW_HIDE); oculto_por_foco = true; return;
        }
        if (!oculto_por_foco) colocar(h, false);
    }
};

void hilo() {
    SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
    CoInitializeEx(nullptr, COINIT_MULTITHREADED);
    Navegador n;
    ULONGLONG lento = 0, son = 0;
    while (!g_fin) {
        MsgWaitForMultipleObjects(0, nullptr, FALSE, n.os_abierto || n.visible ? 12 : 60, QS_ALLINPUT);
        MSG m; while (PeekMessageW(&m, nullptr, 0, 0, PM_REMOVE)) { TranslateMessage(&m); DispatchMessageW(&m); }
        std::vector<Orden> c;
        { std::lock_guard<std::mutex> l(g_mx); c.swap(g_cola); }
        for (auto& o : c) n.orden(o);
        if (n.os_abierto) {
            long dx = g_dx.exchange(0), dy = g_dy.exchange(0), r = g_rueda.exchange(0), k = g_clic.exchange(0);
            if (dx || dy || r || k) {
                char b[128]; snprintf(b, sizeof b, "{\"dx\":%ld,\"dy\":%ld,\"rueda\":%ld,\"clic\":%ld}", dx, dy, r, k);
                emitir("en_vivo.raton", b);
            }
        }
        ULONGLONG t = GetTickCount64();
        if (t - lento > 100) { lento = t; n.vigilar(); }
        if (t - son > 400) { son = t; if (n.vivo()) { static ULONGLONG rep = 0; if (t - rep > 3000) { rep = t; n.puesto = -1; } n.aplicar_volumen(n.volumen); } }
    }
    if (g_gancho) UnhookWindowsHookEx(g_gancho);
    n.cerrar();
    CoUninitialize();
}
} // namespace

VISE_PLUGIN_ENTRY(const vise_host_api_v1* host, vise_plugin_info_v1* info) {
    if (!host || !info) return VISE_ERR_INVALID_ARG;
    *info = { sizeof *info, VISE_ABI_MAJOR, 4, V("EnVivoWeb"), V("1.2.0"), V("EN VIVO") };
    // Solo usa funciones de la version 1.3 del ABI.
    if (host->abi_major != 1 || host->abi_minor < 3 || host->size < offsetof(vise_host_api_v1, register_script)) return VISE_ERR_ABI_MISMATCH;
    g_host = host; g_fin = false;
    vise_status_t s = host->subscribe_event(host->ctx, V("en_vivo.web"), al_recibir, nullptr, &g_sub);
    if (s != VISE_OK) { g_host = nullptr; return s; }
    g_hilo = std::thread(hilo);
    registrar("[en_vivo_web] navegador listo");
    return VISE_OK;
}
VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1* host) {
    if (!g_host) return;
    host->unsubscribe_event(host->ctx, g_sub);
    g_fin = true;
    if (g_hilo.joinable()) g_hilo.join();
    g_host = nullptr;
}
