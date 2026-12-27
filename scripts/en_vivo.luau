-- ============================================================================
--  EN VIVO  -  single-player streamer mod (VISE)  /  mod de streamer para un jugador
--  In game text: English by default. Change it in the menu or in PC > Settings.
--  Texto en el juego: ingles. Para ponerlo en espanol: menu > Language.
--
--  TECLADO                          DUALSENSE
--  Re Pag   empezar/cortar directo  (desde el menu)
--  Inicio   abrir/cerrar el menu    L1 + cruceta abajo
--  G        usar lo que miras       Cuadrado   (PC, luces, cajas, altavoces...)
--  En la PC: raton o flechas, clic/Enter, Borrar para volver, Inicio para apagar
--
--  Como esta ordenado este archivo:
--    1. AJUSTES     numeros faciles de cambiar
--    2. CATALOGO    muebles y mejoras (modelos que ya trae el juego)
--    3. CHAT        lo que escribe la gente
--    4. DATOS       lo que se guarda y lo que pasa ahora mismo
--    5. JUEGO       funciones que hablan con el juego
--    6. SETUP       crear, colocar y mover los muebles
--    7. DIRECTO     espectadores, donaciones, sucesos y retos
--   7b. ENTREGA     repartidor de Sahara, unboxing e instalacion
--    8. MENU        opciones y botones
--   8b. INTERACTUAR usar cada pieza mirandola
--   8c. CAMARAS     webcam y vistas
--   8d. CANALES     streamers NPC de TUICH
--   8e. JOYSYSTEM   juegos 3D web de la PC
--   8f. SISTEMA     escritorio y aplicaciones
--    9. BUCLE       lo que se repite en cada momento
--   9b. IDIOMA      ingles (principal) y espanol
--   10. PANTALLA    lo que se dibuja
-- ============================================================================

-- 1. AJUSTES -----------------------------------------------------------------
local AJUSTES = {
    tecla_directo = "PageUp",
    tecla_menu = "Home",
    precio_setup = 600,        -- el primer escritorio con todo lo basico
    distancia_uso = 3.0,       -- metros para poder sentarte
    distancia_crear = 45.0,    -- los muebles aparecen al acercarte
    distancia_quitar = 70.0,   -- y desaparecen al alejarte
    mensajes_en_pantalla = 9,
    fuerza_luz = 900,          -- brillo de la luz de color del setup
}

-- 2. CATALOGO ----------------------------------------------------------------
-- Cada nivel: { nombre, precio, piezas }.
-- Cada pieza: { modelo, sitio, x, y, giro }
--   sitio "mesa"  = encima de la mesa: x e y van de -1 a 1 (izquierda/derecha, cerca/fondo)
--   giro 0 = mirando hacia ti cuando estas sentado
--   sitio "suelo" = en el piso: x e y son metros desde el centro de la mesa
-- El nivel 1 de lo que tiene "incluido" viene con el setup.
local PI = math.pi
local CATALOGO = {
    { id = "mesa", nombre = "Mesa", peso = 3, incluido = true, niveles = {
        { "Mesa barata", 0, { { "prop_am_desk_cheap_01a", "centro", 0, 0, 0 } } },
        { "Mesa negra", 700, { { "prop_am_desk_office_04a", "centro", 0, 0, 0 } } },
        { "Mesa de oficina", 1600, { { "prop_am_desk_office_10e", "centro", 0, 0, 0 } } },
        { "Mesa premium", 3800, { { "prop_am_desk_office_13a", "centro", 0, 0, 0 } } },
    } },
    { id = "silla", nombre = "Silla", peso = 4, incluido = true, niveles = {
        { "Silla usada", 0, { { "prop_am_chair_office_01a", "suelo", 0, -0.75, PI } } },
        { "Silla comoda", 450, { { "prop_am_chair_office_sn42_01b", "suelo", 0, -0.75, PI } } },
        { "Silla ejecutiva", 1200, { { "prop_am_chair_office_06a", "suelo", 0, -0.75, PI } } },
        { "Silla gamer", 2500, { { "prop_am_chair_gaming_01a", "suelo", 0, -0.75, PI } } },
    } },
    { id = "monitor", nombre = "Monitores", peso = 11, incluido = true, niveles = {
        { "Monitor de tubo", 0, { { "prop_am_monitor_crt_01a", "mesa", 0, 0.35, 0 } } },
        { "Monitor LCD", 900, { { "prop_am_monitor_lcd_01a", "mesa", 0, 0.45, 0 } } },
        { "Dos monitores", 2400, {
            { "prop_am_monitor_lcd_01d", "mesa", -0.36, 0.45, 0.18 },
            { "prop_am_monitor_lcd_01d", "mesa", 0.36, 0.45, -0.18 } } },
        { "Tres monitores", 5200, {
            { "prop_am_monitor_lcd_01d", "mesa", 0, 0.55, 0 },
            { "prop_am_monitor_lcd_01d", "mesa", -0.68, 0.4, 0.4 },
            { "prop_am_monitor_lcd_01d", "mesa", 0.68, 0.4, -0.4 } } },
    } },
    { id = "perifericos", nombre = "Teclado y mouse", peso = 5, incluido = true, niveles = {
        { "Teclado y mouse basicos", 0, {
            { "prop_am_pc_keyboard_01a", "mesa", 0, -0.45, 0 },
            { "prop_am_pc_mouse_01a", "mesa", 0.4, -0.45, 0 } } },
        { "Mouse gamer", 350, {
            { "prop_am_pc_keyboard_01a", "mesa", 0, -0.45, 0 },
            { "prop_am_pc_mouse_03a", "mesa", 0.4, -0.45, 0 } } },
        { "Mouse gamer y auriculares", 950, {
            { "prop_am_pc_keyboard_01a", "mesa", 0, -0.45, 0 },
            { "prop_am_pc_mouse_03a", "mesa", 0.4, -0.45, 0 },
            { "prop_am_headphones_pro_01a", "mesa", 0.78, -0.35, 0 } } },
    } },
    { id = "camara", nombre = "Camara", peso = 13, niveles = {
        { "Camara de accion", 400, { { "prop_am_camera_action_01a", "mesa", 0.3, 0.05, 0 } } },
        { "Camara digital", 1500, { { "prop_am_camera_digital_02a", "mesa", 0.3, 0.05, 0 } } },
        { "Camara profesional", 4500, { { "prop_am_camera_video_01a", "mesa", 0.3, 0.05, 0 } } },
    } },
    { id = "microfono", nombre = "Microfono", peso = 12, niveles = {
        { "Auriculares con microfono", 250, { { "prop_am_headphones_01a", "mesa", -0.78, -0.35, 0 } } },
        { "Microfono de mesa", 1100, { { "prop_am_microphone_tabletop_02a", "mesa", -0.42, -0.1, 0 } } },
        { "Microfono de estudio", 3200, { { "prop_am_microphone_stand_02a", "suelo", -1.05, -0.35, 0 } } },
    } },
    { id = "luces", nombre = "Luces", peso = 7, niveles = {
        { "Lampara de escritorio", 200, { { "prop_am_light_table_task_01a", "mesa", -0.85, 0.5, 0 } } },
        { "Lampara de pie", 800, {
            { "prop_am_light_table_task_01a", "mesa", -0.85, 0.5, 0 },
            { "prop_am_light_floor_task_02a", "suelo", -1.2, 0.2, 0 } } },
        { "Luces y neon", 2600, {
            { "prop_am_light_floor_task_02a", "suelo", -1.2, 0.2, 0 },
            { "prop_am_light_floor_task_02a", "suelo", 1.35, 0.2, 0 },
            { "prop_am_sign_neon_cocktail_01a", "pared", 0, 0.5, 0 } } },
    } },
    -- La musica de la PC se oye mas fuerte y mas lejos con mejores altavoces.
    { id = "altavoces", nombre = "Altavoces", peso = 5, niveles = {
        { "Altavoz Sahara", 160, { { "prop_am_speaker_sahara_01a", "mesa", -0.62, 0.45, 0 } } },
        { "Altavoces de estudio", 900, {
            { "prop_am_speaker_04a", "mesa", -0.8, 0.6, 0.25 },
            { "prop_am_speaker_04a", "mesa", 0.8, 0.6, -0.25 } } },
        { "Equipo de fiesta", 2800, {
            { "prop_am_speaker_stage_01a", "suelo", -1.5, 0.35, 0.3 },
            { "prop_am_speaker_stage_01a", "suelo", 1.65, 0.35, -0.3 } } },
    } },
}
CATALOGO.por_id = {}
for _, c in ipairs(CATALOGO) do CATALOGO.por_id[c.id] = c end

-- La PC se mejora por componentes. La torre que ves cambia con su nivel medio.
-- Cada modelo: { imagen, nombre, nivel, precio }. Las imagenes estan en scripts/en_vivo_img.
-- El primero de cada lista viene incluido.
local COMPONENTES = {
    { id = "procesador", nombre = "Procesador", modelos = {
        { "cpu1", "Intel Core i3", 1, 0 },
        { "cpu2i", "Intel Core Ultra 5", 2, 900 }, { "cpu2a", "AMD Ryzen 5 9600X", 2, 950 },
        { "cpu3i", "Intel Core Ultra 7", 3, 2100 }, { "cpu3a", "AMD Ryzen 7 9800X3D", 3, 2300 },
        { "cpu4i", "Intel Core Ultra 9", 4, 4700 }, { "cpu4a", "AMD Ryzen 9 9950X3D", 4, 5000 } } },
    { id = "grafica", nombre = "Tarjeta grafica", modelos = {
        { "gpu1", "Grafica usada", 1, 0 },
        { "gpu2a", "AMD Radeon RX 9060 XT", 2, 1300 }, { "gpu2n", "NVIDIA GeForce RTX 5060", 2, 1400 },
        { "gpu3a", "AMD Radeon RX 9070 XT", 3, 3600 }, { "gpu3n", "NVIDIA GeForce RTX 5070", 3, 3800 },
        { "gpu4n", "NVIDIA GeForce RTX 5090", 4, 9000 } } },
    { id = "memoria", nombre = "Memoria RAM", modelos = {
        { "ram1", "8 GB DDR4", 1, 0 }, { "ram2", "16 GB DDR5", 2, 400 },
        { "ram3", "32 GB DDR5", 3, 1100 }, { "ram4", "64 GB DDR5", 4, 2600 } } },
    { id = "internet", nombre = "Internet", modelos = {
        { "red1", "Wifi del vecino", 1, 0 }, { "red2", "Cable 300 Mbps", 2, 500 },
        { "red3", "Fibra 1 Gbps", 3, 1500 }, { "red4", "Fibra 10 Gbps", 4, 4000 } } },
}
local NIVEL_MAX_PC = 4
local TORRES = { "prop_am_pc_tower_01a", "prop_am_pc_tower_02a", "prop_am_pc_tower_04a" }
local PESO_PC = 40

-- 3. CHAT --------------------------------------------------------------------
local USUARIOS = { "ViceKing99", "luchito_ok", "MangoLoco", "xX_Tiburon_Xx", "caro.gg", "ElPrimo305",
    "NocheNeon", "pixelpau", "DonCaimán", "sofi_live", "TurboNico", "la_vecina", "Gator_Fan", "ola_nocturna",
    "KebabKing", "rayo_azul", "Juancho77", "BailaVice", "noob_eterno", "TitoRamen", "LunaLuz", "elmodder",
    "PanConQueso", "Zeta_Ocho", "flamenco.rosa", "capi_playa", "SrPelicano", "vale_vale" }

local CHAT = {
    calle = { "buenas buenas", "primera vez que te veo, me quedo", "que bien se ve la ciudad", "saludos desde Quito",
        "saludos desde Buenos Aires", "haz algo loco", "donde es eso?", "alguien mas lo ve en el trabajo?", "te sigo hace meses",
        "ponte musica", "F por los que se fueron", "esto es mejor que la tele", "vamos a la playa", "que hambre tengo",
        "mod cuando", "roba un auto lindo", "pide pizza", "jajajaja", "el mejor directo de Vice City", "sigue asi crack" },
    mesa = { "que juego es?", "buenas noches a todos", "sube el volumen", "esa partida la ganas", "enfocate!!",
        "que buen setup", "que PC tienes?", "haz un tour del setup", "gg", "otra, otra!", "te la jugaste", "que manco jaja",
        "toma agua", "postura!!", "llevas horas ahi sentado", "saluda al chat", "nivel profesional", "clip de eso",
        "yo lo hacia mejor", "esa silla se ve comoda" },
    inicio = { "PRIMERO", "llegue!!", "por fin en vivo", "buenas!!", "me salte la clase por esto", "ya era hora" },
    rapido = { "FRENA", "vas volando", "nos vamos a matar", "MAS RAPIDO", "ese velocimetro explota", "agarrense" },
    choque = { "JAJAJA el auto", "quien te dio la licencia", "ese auto era nuevo", "clip clip clip", "auch",
        "el seguro no cubre eso", "manejas con los pies?" },
    disparo = { "que haces??", "tranquilo vaquero", "PUM PUM", "te van a bannear", "se armo", "corran" },
    policia = { "la policia!!", "corre corre corre", "te estan buscando", "mi mama me dijo que no viera esto",
        "ESTRELLAS", "escondete en un callejon" },
    escape = { "los perdiste, crack", "maestro del escape", "imposible jajaja", "ni la vieron venir" },
    muerte = { "F", "F en el chat", "jajaja no puede ser", "F F F", "se murio en vivo", "RIP", "descansa rey" },
    salto = { "VUELA", "eso fue un salto olimpico", "aterriza como puedas", "10 de 10" },
    agua = { "cuidado los caimanes", "el telefono!!", "nada nada nada" },
    jugada = { "QUE JUGADA", "WOOOOO", "clip de eso YA", "eres un pro", "imposible esa", "aim perfecto" },
    fallo = { "jajaja que malo", "eso dolio verlo", "apaga y vamonos", "fue el lag seguro", "mi abuela juega mejor" },
    saludo = { "hola!!", "me saludo a mi", "saludos desde Guayaquil", "saludos desde Montevideo", "aqui presente", "holaaa crack" },
    sorteo = { "YO YO YO", "nunca gano nada", "que gane yo porfa", "SORTEO!!", "ya compre la vitrina", "arreglado jaja" },
    anuncio = { "anuncios no...", "voy por agua", "otro anuncio??", "bueno, hay que comer", "me salio uno de Sahara" },
    musica = { "temazo", "como se llama esa cancion?", "sube el volumen", "que buena musica", "esa la bailo yo", "pasa la playlist" },
    microfono = { "te escuchamos", "ese ASMR", "que voz de radio", "1 2 3 probando", "se oye clarito" },
    unboxing = { "UNBOXING!!", "que sera que sera", "abre abre abre", "me encanta esta parte", "directo a la caja", "huele a nuevo", "Sahara nunca falla", "que envidia" },
    lag = { "LAG", "se ve pixelado", "se congelo?", "cambia esa PC por favor", "estoy viendo un powerpoint", "F5 F5 F5" },
    calidad = { "que nitido se ve", "esa calidad si", "parece de cine", "se escucha increible" },
    donacion = { "ESA DONACION", "que generoso", "yo tengo 2 pesos nomas", "gracias por apoyar" },
    reto = { "HAZLO", "no te atreves", "reto reto reto", "dale que puedes" },
    logrado = { "LO LOGRO", "increible", "me debes una apuesta", "leyenda" },
    fallado = { "buuu", "cobarde", "bueno, a la proxima", "yo si lo hacia" },
}

local FRASES_DONACION = { "sigue asi", "para la PC nueva", "comprate algo rico", "no se lo digas a mi esposa",
    "saludame!", "por las risas", "para la fianza", "te lo ganaste" }

-- 4. DATOS -------------------------------------------------------------------
local en_vivo = false
local espectadores = 0

-- Lo que se guarda en disco.
local G = { idioma = 1, seguidores = 0, ganado = 0, directos = 0, record = 0, retos = 0,
    niveles = {}, pc = {}, modelos = {}, pedidos = {}, lugar = nil, movidas = {} }

-- Lo que pasa ahora mismo (no se guarda).
local A = { ped = nil, x = 0, y = 0, z = 0, reloj = 0, hype = 0, objetivo = 0, exacto = 0, lag = 0, sesion = 0,
    ganado = 0, nuevos = 0, sucio = false, guardar_en = 0, aviso = nil, aviso_hasta = 0, sentado = false }
local mensajes = {}       -- chat visible
local alerta = nil        -- donacion grande en pantalla
local reto = nil          -- reto activo
local menu = { abierto = false, pagina = "principal", fila = 1, items = {} }
local modo = nil          -- nil, "colocar" o "ajustar"
local piezas = {}         -- muebles que existen: [clave] = { modelo, h, pedido, ... }
local huerfanos = {}      -- pedidos que ya no queremos: se borran al llegar

local function azar(lista) return lista[math.random(1, #lista)] end
local function limitar(v, a, b) if v < a then return a elseif v > b then return b end return v end
local function registrar(t) vise.log("[en_vivo] " .. t) end
local function avisar(t) A.aviso = t; A.aviso_hasta = A.reloj + 5; registrar(t) end

local function dinero_texto(n)
    local s = tostring(math.floor(n + 0.5))
    local con
    repeat s, con = string.gsub(s, "^(%d+)(%d%d%d)", G.idioma == 2 and "%1.%2" or "%1,%2") until con == 0
    return "$" .. s
end

local function guardar()
    A.sucio = false
    A.guardar_en = A.reloj + 10
    local ok, bien = pcall(vise.storage.set, "progreso", G)
    if not ok or bien == false then registrar("no se pudo guardar el progreso: " .. tostring(bien):sub(1, 120)) end
end

local function numero(v, defecto)
    if type(v) == "number" and v == v and v > -1e12 and v < 1e12 then return v end
    return defecto
end

local function cargar()
    local ok, d = pcall(vise.storage.get, "progreso")
    if ok and type(d) == "table" then
        for _, k in ipairs({ "seguidores", "ganado", "directos", "record", "retos", "fondo", "titulo", "sin_calle", "guia", "sin_guia" }) do G[k] = numero(d[k], 0) end
        G.idioma = numero(d.idioma, G.idioma)
        if type(d.niveles) == "table" then G.niveles = d.niveles end
        if type(d.modelos) == "table" then G.modelos = d.modelos end
        if type(d.movidas) == "table" then G.movidas = d.movidas end
        local l = d.lugar
        if type(l) == "table" and numero(l.x) and numero(l.y) and numero(l.z) and numero(l.h) then G.lugar = l end
    end
    for _, c in ipairs(CATALOGO) do
        G.niveles[c.id] = limitar(math.floor(numero(G.niveles[c.id], 0)), c.incluido and 1 or 0, #c.niveles)
    end
    for _, c in ipairs(COMPONENTES) do
        local puesto = c.modelos[1]
        for _, m in ipairs(c.modelos) do if m[1] == G.modelos[c.id] then puesto = m end end
        G.modelos[c.id], G.pc[c.id] = puesto[1], puesto[3]
    end
    -- Pedidos pagados que aun no estaban instalados: se comprueban contra el catalogo.
    if ok and type(d) == "table" and type(d.pedidos) == "table" then
        for _, p in ipairs(d.pedidos) do
            if type(p) == "table" then
                for _, c in ipairs(CATALOGO) do
                    local n = numero(p.nivel, 0)
                    if c.id == p.id and c.niveles[n] and n > G.niveles[c.id] then
                        table.insert(G.pedidos, { id = c.id, nivel = n, nombre = c.niveles[n][1] })
                    end
                end
                for _, c in ipairs(COMPONENTES) do
                    for _, m in ipairs(c.modelos) do
                        if c.id == p.id and m[1] == p.modelo and m[1] ~= G.modelos[c.id] then
                            table.insert(G.pedidos, { id = c.id, modelo = m[1], nivel = m[3], nombre = m[2] })
                        end
                    end
                end
            end
        end
    end
end

-- 5. JUEGO -------------------------------------------------------------------
-- Llama a una funcion del juego sin que un fallo rompa el mod.
local function N(nombre, firma, ...)
    local r = { pcall(vise.native.call, nombre, firma, ...) }
    if r[1] then return r[2], r[3], r[4] end
    return nil
end

local function existe(h)
    return h ~= nil and vise.native.handle_valid(h) and N("ENTITY::DOES_ENTITY_EXIST", "h->b", h) == true
end

-- El efectivo del personaje. Sumar 0 solo lo lee.
local EFECTIVO = 0x96F2DE61
local function mover_dinero(cantidad)
    local saldo = N("VISE::_ADD_CASH", "u32,i64->i64", EFECTIVO, math.floor(cantidad))
    if type(saldo) == "number" and saldo >= 0 then return saldo end
    return nil
end

local function cobrar(precio)
    if precio <= 0 then return true end
    local antes = mover_dinero(0)
    if antes == nil then avisar("No pude leer tu dinero, no te cobre nada"); return false end
    if antes < precio then avisar("Te faltan " .. dinero_texto(precio - antes)); return false end
    local despues = mover_dinero(-precio)
    if despues == nil or antes - despues < precio then
        if despues ~= nil and antes > despues then mover_dinero(antes - despues) end
        avisar("El juego no acepto el pago")
        return false
    end
    return true
end

local function ganar(cantidad)
    cantidad = math.floor(cantidad)
    if cantidad <= 0 or mover_dinero(cantidad) == nil then return false end
    A.ganado = A.ganado + cantidad
    G.ganado = G.ganado + cantidad
    A.sucio = true
    return true
end

local function altura_suelo(x, y, z_pies)
    local salida, normal = buffer.create(16), buffer.create(16)
    if N("MISC::GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD", "v3,buf,buf->b", x, y, z_pies + 0.8, salida, normal) == true then
        local z = buffer.readf32(salida, 0)
        if z == z and math.abs(z - z_pies) < 0.7 then return z end
    end
    return z_pies
end

local medidas = {}
local function medir(modelo)
    if medidas[modelo] then return medidas[modelo] end
    local a, b = buffer.create(16), buffer.create(16)
    local ok = pcall(vise.native.call, "MISC::GET_MODEL_DIMENSIONS", "u64,buf,buf->", vise.mm3_64(modelo), a, b)
    if not ok then return nil end
    local m = { x1 = buffer.readf32(a, 0), y1 = buffer.readf32(a, 4), z1 = buffer.readf32(a, 8),
        x2 = buffer.readf32(b, 0), y2 = buffer.readf32(b, 4), z2 = buffer.readf32(b, 8) }
    local ancho, fondo, alto = m.x2 - m.x1, m.y2 - m.y1, m.z2 - m.z1
    -- Medidas absurdas = el juego todavia no conoce el modelo.
    if not (ancho > 0.01 and ancho < 6 and fondo > 0.005 and fondo < 6 and alto > 0.005 and alto < 5) then return nil end
    medidas[modelo] = m
    return m
end

-- 6. SETUP -------------------------------------------------------------------
local function nivel_pc()
    local suma, maximo = 0, 0
    for _, c in ipairs(COMPONENTES) do
        suma = suma + G.pc[c.id] - 1
        maximo = maximo + NIVEL_MAX_PC - 1
    end
    return suma / maximo -- de 0 a 1
end

-- Calidad total del setup, de 0 a 100.
local function calidad_setup()
    local total = 12 + (PESO_PC - 12) * nivel_pc()
    for _, c in ipairs(CATALOGO) do
        local base = c.incluido and 1 or 0
        total = total + c.peso * (G.niveles[c.id] - base) / (#c.niveles - base)
    end
    if (A.mesa_limpia or 0) > A.reloj then total = total + 4 end
    return limitar(total, 0, 100)
end

local function resolucion(q)
    if q < 20 then return "480p" elseif q < 40 then return "720p" elseif q < 60 then return "1080p"
    elseif q < 82 then return "1440p" end
    return "4K"
end

-- Lista de muebles que deberian existir segun tus mejoras.
local function piezas_deseadas()
    local lista = {}
    for _, c in ipairs(CATALOGO) do
        local nivel = c.niveles[G.niveles[c.id]]
        if nivel then
            for i, p in ipairs(nivel[3]) do
                table.insert(lista, { clave = c.id .. i, nombre = c.nombre .. (#nivel[3] > 1 and (" " .. i) or ""),
                    modelo = p[1], sitio = p[2], x = p[3], y = p[4], giro = p[5] })
            end
        end
    end
    local torre = TORRES[limitar(1 + math.floor(nivel_pc() * 2.99), 1, #TORRES)]
    table.insert(lista, { clave = "torre", nombre = "Torre de la PC", modelo = torre, sitio = "suelo", x = 0.95, y = 0.05, giro = 0 })
    return lista
end

local function girar(x, y, h)
    return x * math.cos(h) - y * math.sin(h), x * math.sin(h) + y * math.cos(h)
end

local function movida(clave)
    local m = G.movidas[clave]
    if type(m) ~= "table" then return 0, 0, 0, 0 end
    return numero(m.x, 0), numero(m.y, 0), numero(m.z, 0), numero(m.r, 0)
end

-- Tamano de la mesa actual: medio ancho, medio fondo, alto y si hay que girarla.
local function datos_mesa()
    local m = medir(CATALOGO[1].niveles[G.niveles.mesa][3][1][1])
    if not m then return 0.7, 0.35, 0.75, false end
    local a, f, alto = (m.x2 - m.x1) / 2, (m.y2 - m.y1) / 2, m.z2 - m.z1
    if alto > 1.0 or alto < 0.4 then alto = 0.75 end -- mesas con repisa
    if f > a then return f, a, alto, true end
    return a, f, alto, false
end

-- Donde va una pieza en el mundo.
local function posicion(p, lugar)
    local a, f, alto, girada = datos_mesa()
    local x, y, z, r = p.x, p.y, 0, p.giro
    if p.sitio == "mesa" then
        x, y, z = x * a, y * f, alto
        local d = medir(p.modelo)
        if d then
            local largo, fondo = d.x2 - d.x1, d.y2 - d.y1
            if p.clave:find("monitor", 1, true) then
                y = math.min(y, f - fondo / 2 + 0.03) -- que no se salga por atras
                if fondo > 0.3 then y = f - fondo / 2 + 0.03 end -- los de tubo, pegados al fondo
            elseif p.modelo:find("keyboard", 1, true) then
                y = -f + fondo / 2 + 0.04 -- teclado al borde, cerca de ti
            elseif p.modelo:find("mouse", 1, true) then
                x, y = math.min(math.max(x, 0.34), a - largo / 2 - 0.02), -f + fondo / 2 + 0.07
            end
        end
    elseif p.sitio == "pared" then
        x, y, z = x * a, y * f + f * 0.5, alto + 0.75
    elseif p.sitio == "suelo" then
        if x > 0.1 then x = x + a - 0.7 elseif x < -0.1 then x = x - a + 0.7 end
        if y < -0.5 then y = y - f + 0.35 end
    elseif girada then
        r = r + PI / 2
    end
    local mx, my, mz, mr = movida(p.clave)
    x, y, z, r = x + mx, y + my, z + mz, r + mr
    local rumbo = lugar.h + r -- visto en el juego: el frente de estos modelos es -Y, hacia ti
    local wx, wy = girar(x, y, lugar.h)
    local wz = lugar.z + z
    -- El punto de origen de un modelo no siempre esta en su centro ni en su base.
    local m = medir(p.modelo)
    if m then
        local cx, cy = girar((m.x1 + m.x2) / 2, (m.y1 + m.y2) / 2, rumbo)
        wx, wy, wz = wx - cx, wy - cy, wz - m.z1
    end
    return lugar.x + wx, lugar.y + wy, wz, rumbo
end

local function poner(p, lugar)
    if not p.h then return end
    local x, y, z, rumbo = posicion(p, lugar)
    N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", p.h, x, y, z, false, false, false, 0.0)
    N("ENTITY::SET_ENTITY_HEADING", "h,f32->", p.h, rumbo)
end

local function lugar_actual() return (modo and modo.lugar) or G.lugar end

local function poner_todo()
    local lugar = lugar_actual()
    if not lugar then return end
    for _, p in pairs(piezas) do poner(p, lugar) end
end

local function borrar_objeto(h)
    if existe(h) then N("OBJECT::DELETE_OBJECT", "buf->", buffer.fromstring(h)) end
end

local function quitar_pieza(clave)
    local p = piezas[clave]
    if not p then return end
    piezas[clave] = nil
    if p.pedido then table.insert(huerfanos, { pedido = p.pedido, hasta = A.reloj + 60 }) end
    if p.h then borrar_objeto(p.h) end
end

local function quitar_todo()
    local claves = {}
    for clave in pairs(piezas) do table.insert(claves, clave) end
    for _, clave in ipairs(claves) do quitar_pieza(clave) end
end

-- Compara lo que hay con lo que deberia haber: solo cambia las diferencias.
local function actualizar_piezas()
    local quiero = {}
    for _, d in ipairs(piezas_deseadas()) do quiero[d.clave] = d end
    local sobran = {}
    for clave, p in pairs(piezas) do
        if not quiero[clave] or quiero[clave].modelo ~= p.modelo then table.insert(sobran, clave) end
    end
    for _, clave in ipairs(sobran) do quitar_pieza(clave) end
    for clave, d in pairs(quiero) do
        if not piezas[clave] then
            piezas[clave] = d
        else
            local p = piezas[clave]
            p.x, p.y, p.giro, p.sitio, p.nombre = d.x, d.y, d.giro, d.sitio, d.nombre
        end
    end
    poner_todo()
end

local function estado_pedido(pedido)
    local ok, estado, h = pcall(vise.native.call, "VISE::_CREATE_RESULT", "u32->i32,h", pedido)
    if not ok then return 3, nil end
    return estado, h
end

local function soltar_pedido(pedido) N("VISE::_CREATE_RELEASE", "u32->", pedido) end

local function aspecto(p)
    local fantasma = modo ~= nil and modo.tipo == "colocar"
    if fantasma then
        N("ENTITY::SET_ENTITY_ALPHA", "h,i32,b->", p.h, 170, false)
    else
        N("ENTITY::RESET_ENTITY_ALPHA", "h->", p.h)
    end
    -- Solo la mesa choca: asi la silla no empuja al personaje al sentarse.
    local choca = not fantasma and p.clave == "mesa1"
    N("ENTITY::SET_ENTITY_COLLISION", "h,b,b,b->", p.h, choca, choca, false)
end

local function aspecto_todo()
    for _, p in pairs(piezas) do if p.h then aspecto(p) end end
end

-- El juego crea los objetos poco a poco: aqui se piden y se recogen.
local function atender_piezas()
    for i = #huerfanos, 1, -1 do
        local o = huerfanos[i]
        local estado, h = estado_pedido(o.pedido)
        if estado == 2 and h then
            if o.persona then N("ENTITY::DELETE_ENTITY", "buf->", buffer.fromstring(h)) else borrar_objeto(h) end
        end
        if estado ~= 1 or A.reloj > o.hasta then
            soltar_pedido(o.pedido)
            table.remove(huerfanos, i)
        end
    end
    local lugar = lugar_actual()
    if not lugar then return end
    local pidiendo = 0
    for _, p in pairs(piezas) do
        if p.pedido then
            local estado, h = estado_pedido(p.pedido)
            if estado == 2 and h and vise.native.handle_valid(h) then
                soltar_pedido(p.pedido)
                p.pedido, p.h = nil, h
                N("ENTITY::SET_ENTITY_AS_MISSION_ENTITY", "h,b,b->", h, true, true)
                N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", h, true)
                aspecto(p)
                poner_todo() -- con la mesa ya cargada se conocen sus medidas
            elseif estado ~= 1 or A.reloj > p.hasta then
                registrar("no aparecio " .. p.modelo)
                table.insert(huerfanos, { pedido = p.pedido, hasta = A.reloj + 60 })
                p.pedido, p.fallos, p.reintentar = nil, (p.fallos or 0) + 1, A.reloj + 5
            else
                pidiendo = pidiendo + 1
            end
        elseif p.h and A.reloj > (p.revisar or 0) then
            p.revisar = A.reloj + 2
            if not existe(p.h) then p.h = nil end
        end
    end
    for _, p in pairs(piezas) do
        if pidiendo >= 3 then break end
        if not p.h and not p.pedido and (p.fallos or 0) < 3 and A.reloj > (p.reintentar or 0) then
            local modelo = vise.mm3_64(p.modelo)
            if N("STREAMING::IS_MODEL_VALID", "u64->b", modelo) == false then
                registrar("este juego no tiene " .. p.modelo)
                p.fallos = 3
            else
                local x, y, z = posicion(p, lugar)
                local pedido = N("VISE::_CREATE_OBJECT_TRACKED", "u64,v3,b->u32", modelo, x, y, z, false)
                if type(pedido) == "number" and pedido ~= 0 then
                    p.pedido, p.hasta = pedido, A.reloj + 15
                    pidiendo = pidiendo + 1
                else
                    p.fallos, p.reintentar = (p.fallos or 0) + 1, A.reloj + 5
                end
            end
        end
    end
end

local function distancia_setup()
    if not G.lugar then return 1e9 end
    local dx, dy, dz = A.x - G.lugar.x, A.y - G.lugar.y, A.z - 1 - G.lugar.z
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

-- Sentarse: escenas que ya trae el juego, de la mejor a la mas simple.
local ESCENAS = { "sit_officechair_atdesk_computer", "sit_chair_atdesk_computer", "sit_officechair", "sit_chair" }
local asiento = nil -- { paso, escena, ... } mientras se sienta

local function soltar_escena()
    if asiento and asiento.recurso then N("STREAMING::_REMOVE_SCENARIO_ASSET", "u32->b", asiento.recurso) end
end

local function choque_silla(si)
    local p = piezas.silla1
    if p and p.h and existe(p.h) then N("ENTITY::SET_ENTITY_COLLISION", "h,b,b,b->", p.h, si, si, false) end
end
-- Cada escena se prueba de tres maneras: 1 en un punto, 2 donde estas (ya puesto en la silla), 3 directo en la silla.
local INTENTOS = { { 3, 1 }, { 3, 3 }, { 3, 2 }, { 4, 2 }, { 1, 1 } }
local function pedir_escena(n)
    soltar_escena()
    asiento = { n = n, escena = ESCENAS[INTENTOS[n][1]], modo = INTENTOS[n][2], paso = "cargar", hasta = A.reloj + 2.5 }
    asiento.hash = vise.joaat(asiento.escena)
    local id = N("STREAMING::_REQUEST_SCENARIO_TYPE_FOR_PED", "h,u32,i32,i32->i32", A.ped, asiento.hash, 15, 0)
    if type(id) == "number" and id ~= 0 then asiento.recurso = id end
end
local function levantarse()
    if not A.sentado and not asiento then return end
    soltar_escena()
    asiento, A.sentado = nil, false
    choque_silla(true)
    if A.ped then N("TASK::CLEAR_PED_TASKS", "h,b->", A.ped, true) end
end

local function sentarse()
    if not A.ped or A.sentado or asiento then return end
    if N("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", A.ped, false, false, false) == true then return end
    pedir_escena(1)
end

local function usando_escena()
    return N("PED::IS_PED_USING_ANY_SCENARIO", "h,b->b", A.ped, false) == true
        or N("TASK::IS_PED_ACTIVE_IN_SCENARIO", "h,b->b", A.ped, false) == true
end

local function atender_asiento()
    if asiento and asiento.paso == "cargar" then
        local lista = not asiento.recurso
            or N("STREAMING::_HAS_SCENARIO_TYPE_LOADED", "u32->b", asiento.recurso) == true
        if lista or A.reloj > asiento.hasta then
            local _, f = datos_mesa()
            local sx, sy, sz, sr = movida("asiento")
            local wx, wy = girar(sx, -0.40 - f + sy, G.lugar.h)
            local x, y, z, h = G.lugar.x + wx, G.lugar.y + wy, G.lugar.z + sz, G.lugar.h + sr
            choque_silla(false) -- la silla empuja al personaje si no se quita el choque
            N("TASK::CLEAR_PED_TASKS_IMMEDIATELY", "h,b,b->", A.ped, false, false)
            if asiento.modo == 2 then
                N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", A.ped, x, y, z + 1, false, false, false, 0)
                N("ENTITY::SET_ENTITY_HEADING", "h,f32->", A.ped, h)
                N("TASK::TASK_START_SCENARIO_IN_PLACE_HASH", "h,u32,i32,b,u32,f32,b->", A.ped, asiento.hash, -1, true, 0, h, false)
            else
                local directo = asiento.modo == 3
                N("TASK::TASK_START_SCENARIO_AT_POSITION", "h,u32,v3,f32,i32,b,b,u32,f32,b->", A.ped, asiento.hash, x, y, z, h, -1, directo, directo, 0, -1.0, false)
            end
            N("PED::SET_PED_KEEP_TASK", "h,b->", A.ped, true)
            asiento.paso, asiento.hasta = "comprobar", A.reloj + 2.5
        end
    elseif asiento then
        if usando_escena() then
            A.sentado, A.sentado_desde = true, A.reloj
            registrar("sentado con " .. asiento.escena .. ", forma " .. asiento.modo)
            asiento.paso = "listo"
            local recurso = asiento.recurso
            asiento = nil
            if recurso then N("STREAMING::_REMOVE_SCENARIO_ASSET", "u32->b", recurso) end
        elseif A.reloj > asiento.hasta then
            registrar("no se sento con " .. asiento.escena .. ", forma " .. asiento.modo)
            if asiento.n < #INTENTOS then
                pedir_escena(asiento.n + 1)
            else
                soltar_escena()
                asiento = nil
                choque_silla(true)
                avisar("No pude sentarte: haz el directo de pie")
            end
        end
    elseif A.sentado and A.reloj > (A.revisar_asiento or 0) then
        A.revisar_asiento = A.reloj + 1
        if not usando_escena() then A.sentado = false; choque_silla(true) end
    end
end

-- 7. DIRECTO -----------------------------------------------------------------
local function escribir(tipo, usuario)
    local lista = CHAT[tipo]
    if not lista then return end
    local texto = azar(lista)
    if #mensajes > 0 and mensajes[#mensajes].texto == texto then texto = azar(lista) end
    local n = math.random(1, #USUARIOS)
    table.insert(mensajes, { usuario = usuario or USUARIOS[n], texto = texto, color = n, nace = A.reloj })
    while #mensajes > AJUSTES.mensajes_en_pantalla do table.remove(mensajes, 1) end
end

local pendientes = {} -- reacciones que el chat escribira en los proximos segundos
local function reaccion(tipo, cuantas, hype)
    A.hype = limitar(A.hype + (hype or 0), 0, 1)
    for _ = 1, math.min(cuantas, 1 + math.floor(espectadores / 2)) do
        if #pendientes < 12 then table.insert(pendientes, { tipo = tipo, cuando = A.reloj + math.random() * 3 }) end
    end
end

-- Calidad del directo ahora: en la mesa cuenta todo, en la calle solo camara e internet.
local function calidad_directo()
    if A.sentado then return calidad_setup() end
    local cam = G.niveles.camara / 3
    local red = (G.pc.internet - 1) / 3
    return 8 + 30 * cam + 22 * red
end

local function donar()
    local base = azar({ 2, 5, 5, 10, 10, 20, 25 })
    if math.random() < 0.06 then base = azar({ 50, 100, 250 }) end
    local cantidad = math.floor(base * (1 + math.min(espectadores, 5000) / 400))
    if not ganar(cantidad) then return end
    alerta = { texto = azar(USUARIOS) .. " dono " .. dinero_texto(cantidad), frase = azar(FRASES_DONACION), hasta = A.reloj + 5 }
    reaccion("donacion", 2, 0.05)
end

local RETOS = {
    { id = "velocidad", texto = "Llega a 160 km/h", tiempo = 90, premio = 150 },
    { id = "estrellas", texto = "Consigue 2 estrellas", tiempo = 120, premio = 250 },
    { id = "salto", texto = "Vuela 1 segundo en un vehiculo", tiempo = 120, premio = 200 },
    { id = "limpio", texto = "Conduce 60 s sin chocar", tiempo = 150, premio = 200, meta = 60 },
    { id = "nadar", texto = "Nada 10 segundos", tiempo = 150, premio = 150, meta = 10 },
    { id = "escapar", texto = "Pierde a la policia", tiempo = 240, premio = 350 },
    { id = "maraton", texto = "Aguanta 2 minutos en el setup", tiempo = 180, premio = 200, meta = 120 },
}

local function nuevo_reto()
    local lista = {}
    for _, r in ipairs(RETOS) do
        local sirve
        if A.sentado then sirve = r.id == "maraton"
        elseif (A.estrellas or 0) > 0 then sirve = r.id == "escapar"
        else sirve = r.id ~= "maraton" and r.id ~= "escapar" end
        if sirve and r.id ~= A.ultimo_reto then table.insert(lista, r) end
    end
    if #lista == 0 then return end
    local r = azar(lista)
    A.ultimo_reto = r.id
    reto = { id = r.id, texto = r.texto, meta = r.meta, avance = 0, fin = A.reloj + r.tiempo,
        premio = math.floor(r.premio * (1 + math.min(espectadores, 3000) / 300)) }
    reaccion("reto", 3, 0.05)
end

local function terminar_reto(ganado)
    local r = reto
    reto = nil
    A.reto_en = A.reloj + math.random(50, 100)
    if ganado then
        G.retos = G.retos + 1
        ganar(r.premio)
        local extra = 3 + math.floor(espectadores * 0.15)
        G.seguidores = G.seguidores + extra
        A.nuevos = A.nuevos + extra
        alerta = { texto = "RETO CUMPLIDO  +" .. dinero_texto(r.premio), frase = r.texto, hasta = A.reloj + 5 }
        reaccion("logrado", 4, 0.35)
    else
        reaccion("fallado", 3, -0.1)
    end
    A.sucio = true
end

local function atender_reto(dt)
    if not reto then
        if A.reloj > (A.reto_en or 0) then
            nuevo_reto()
            A.reto_en = A.reloj + 60
        end
        return
    end
    local r, listo = reto, false
    if r.id == "velocidad" then listo = A.en_auto and A.kmh >= 160
    elseif r.id == "estrellas" then listo = A.estrellas >= 2
    elseif r.id == "escapar" then listo = A.estrellas == 0 and not A.muerto
    elseif r.id == "salto" then listo = A.en_auto and (A.aire or 0) >= 1
    elseif r.id == "limpio" then
        if A.choque_ahora then r.avance = 0 elseif A.en_auto and A.kmh > 30 then r.avance = r.avance + dt end
    elseif r.id == "nadar" then if A.nadando then r.avance = r.avance + dt end
    elseif r.id == "maraton" then if A.sentado then r.avance = r.avance + dt end
    end
    if r.meta and r.avance >= r.meta then listo = true end
    if listo then terminar_reto(true)
    elseif A.reloj > r.fin or A.muerto then terminar_reto(false) end
end

-- Lee lo que hace el personaje y avisa al chat.
local function cada(clave, segundos)
    A.espera = A.espera or {}
    if A.reloj < (A.espera[clave] or 0) then return false end
    A.espera[clave] = A.reloj + segundos
    return true
end

local function mirar_juego(dt)
    local ped = A.ped
    A.choque_ahora = false
    local muerto = N("ENTITY::IS_ENTITY_DEAD", "h->b", ped) == true
    if muerto and not A.muerto then reaccion("muerte", 6, 0.4) end
    A.muerto = muerto
    local estrellas = N("PLAYER::GET_PLAYER_WANTED_LEVEL", "h->i32", ped) or 0
    if estrellas > (A.estrellas or 0) then reaccion("policia", 3, 0.2 + estrellas * 0.05)
    elseif estrellas == 0 and (A.estrellas or 0) > 0 and not muerto then reaccion("escape", 3, 0.25) end
    A.estrellas = estrellas
    A.en_auto = N("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", ped, false, false, false) == true
    A.nadando = N("PED::IS_PED_SWIMMING", "h->b", ped) == true
    if A.nadando and cada("agua", 40) then reaccion("agua", 2, 0.05) end
    if N("PED::IS_PED_SHOOTING", "h->b", ped) == true and cada("disparo", 9) then reaccion("disparo", 3, 0.15) end
    A.kmh = 0
    if A.en_auto then
        local auto = N("PED::GET_VEHICLE_PED_IS_USING", "h,b->h", ped, false)
        if existe(auto) then
            A.kmh = (N("ENTITY::GET_ENTITY_SPEED", "h->f32", auto) or 0) * 3.6
            local salud = N("VEHICLE::GET_VEHICLE_BODY_HEALTH", "h->f32", auto) -- de 0 a 1
            if salud and A.auto == auto and A.salud_auto and A.salud_auto - salud > 0.015 then
                A.choque_ahora = true
                if cada("choque", 5) then reaccion("choque", 3, 0.2) end
            end
            A.auto, A.salud_auto = auto, salud
            if A.kmh > 140 and cada("rapido", 22) then reaccion("rapido", 3, 0.15) end
            if N("ENTITY::IS_ENTITY_IN_AIR", "h->b", auto) == true then
                A.aire = (A.aire or 0) + dt
                if A.aire > 0.9 and cada("salto", 8) then reaccion("salto", 3, 0.2) end
            else
                A.aire = 0
            end
        end
    else
        A.auto, A.salud_auto, A.aire = nil, nil, 0
    end
end

local function empezar_directo()
    if en_vivo then return end
    en_vivo = true
    A.sesion, A.ganado, A.nuevos, A.hype, A.exacto, A.lag = 0, 0, 0, 0.3, 0, 0
    A.estrellas, A.reto_en, A.maximo = 0, A.reloj + 40, 0
    A.siguiente_mensaje, A.donacion_en = A.reloj + 2, A.reloj + 15
    espectadores, mensajes, pendientes, reto, alerta = 0, {}, {}, nil, nil
    for i = 1, 4 do table.insert(pendientes, { tipo = "inicio", cuando = A.reloj + i * 1.5 }) end
    if G.lugar and not modo and distancia_setup() < AJUSTES.distancia_uso then sentarse() end
    registrar("directo empezado")
end

local function terminar_directo(motivo)
    if not en_vivo then return end
    en_vivo, reto, alerta = false, nil, nil
    local anuncios = math.floor(A.sesion / 60 * (A.maximo or 0) * 0.06)
    if anuncios > 0 then ganar(anuncios) end
    G.directos = G.directos + 1
    avisar(string.format("Directo terminado: %d min, +%d seguidores, %s", math.floor(A.sesion / 60), A.nuevos, dinero_texto(A.ganado)))
    if motivo ~= "sigue sentado" then levantarse() end
    espectadores = 0
    guardar()
end

local function atender_directo(dt)
    A.sesion = A.sesion + dt
    A.hype = limitar(A.hype - dt * 0.012, 0, 1)
    local q = calidad_directo() / 100
    -- Espectadores: dependen de tus seguidores, la calidad y la emocion.
    local base = 3 + 0.55 * G.seguidores ^ 0.78
    A.objetivo = base * (0.45 + 1.5 * q) * (0.7 + 2.3 * A.hype)
    if A.lag > 0 then A.lag = A.lag - dt; A.objetivo = A.objetivo * 0.6 end
    A.exacto = A.exacto + (A.objetivo - A.exacto) * math.min(1, dt * 0.09)
    espectadores = math.floor(A.exacto + 0.5)
    if espectadores > (A.maximo or 0) then A.maximo = espectadores end
    if espectadores > G.record then G.record = espectadores; A.sucio = true end
    -- Seguidores
    A.acumulado = (A.acumulado or 0) + dt * (0.06 + espectadores * 0.0035 * (0.4 + q + 1.5 * A.hype))
    if A.acumulado >= 1 then
        local n = math.floor(A.acumulado)
        A.acumulado = A.acumulado - n
        G.seguidores, A.nuevos, A.sucio = G.seguidores + n, A.nuevos + n, true
    end
    -- Donaciones: como mucho una cada 7 segundos
    if A.reloj > A.donacion_en then
        A.donacion_en = A.reloj + 7
        if math.random() < limitar(0.03 + espectadores * 0.006 * (0.5 + q + A.hype), 0, 0.5) then donar() end
    end
    -- En la mesa: jugadas y lag segun la PC
    if A.sentado then
        if cada("partida", 18) and math.random() < 0.7 then
            if math.random() < 0.4 + 0.35 * nivel_pc() then reaccion("jugada", 4, 0.28) else reaccion("fallo", 3, 0.1) end
        end
        if cada("lag", 25) and math.random() < ((A.pc_limpia or 0) > A.reloj and 0.18 or 0.45) * (1 - nivel_pc()) ^ 1.5 then
            A.lag = 6
            reaccion("lag", 4, -0.15)
        end
        if q > 0.6 and cada("calidad", 45) then reaccion("calidad", 2, 0.05) end
    end
    -- Chat
    for i = #pendientes, 1, -1 do
        if A.reloj > pendientes[i].cuando then
            escribir(pendientes[i].tipo)
            table.remove(pendientes, i)
        end
    end
    if A.reloj > A.siguiente_mensaje then
        escribir(A.sentado and "mesa" or "calle")
        A.siguiente_mensaje = A.reloj + limitar(7 / (1 + espectadores) ^ 0.4, 0.5, 6) * (0.6 + math.random() * 0.8)
    end
    if alerta and A.reloj > alerta.hasta then alerta = nil end
    atender_reto(dt)
end

-- 7b. ENTREGA SAHARA ---------------------------------------------------------
-- Lo que compras llega en una caja: espera -> reparto -> caja -> unboxing -> instalar.
-- Un pedido solo se borra de la lista cuando queda instalado: si mueres o te vas,
-- el repartidor vuelve a traerlo.
local REPARTO = {
    tecla = "G", boton = "SQUARE",
    espera_min = 20, espera_max = 40,    -- segundos hasta que llega
    repartidor = "s_m_x_aa_deliverydrivercorporate_00",
    caja = "prop_am_box_cardboard_sahara_02a_carry",
    caja_vacia = "prop_am_rub_cardboard_flat_01a",
}
-- Lo que se ve en tus manos al instalar cada cosa.
local EN_MANO = { gpu2n = "ev_gpu_nvidia", gpu3n = "ev_gpu_nvidia", gpu4n = "ev_gpu_nvidia",
    gpu2a = "ev_gpu_amd", gpu3a = "ev_gpu_amd", gpu1 = "ev_gpu_basica",
    red2 = "prop_am_modem_01a", red3 = "prop_am_modem_01a", red4 = "prop_am_modem_01a",
    camara = "prop_am_camera_digital_02a", microfono = "prop_am_microphone_tabletop_02a", perifericos = "prop_am_pc_keyboard_01a" }

local entrega = nil     -- { paso, desde, ... }
local temporales = {}   -- objetos y personas que solo existen durante la entrega
local huellas = {}      -- por donde caminaste: el repartidor entra por el mismo camino

local function crear_temporal(nombre, modelo, x, y, z, rumbo, persona)
    local hash = vise.mm3_64(modelo)
    if N("STREAMING::IS_MODEL_VALID", "u64->b", hash) == false then
        registrar("este juego no tiene " .. modelo)
        temporales[nombre] = { fallo = true }
        return
    end
    local pedido
    if persona == "auto" then pedido = N("VISE::_CREATE_VEHICLE_TRACKED", "u64,v3,f32->u32", hash, x, y, z, rumbo)
    elseif persona then pedido = N("VISE::_CREATE_PED_TRACKED", "u64,v3,f32->u32", hash, x, y, z, rumbo)
    else pedido = N("VISE::_CREATE_OBJECT_TRACKED", "u64,v3,b->u32", hash, x, y, z, false) end
    if type(pedido) ~= "number" or pedido == 0 then temporales[nombre] = { fallo = true }; return end
    temporales[nombre] = { pedido = pedido, hasta = A.reloj + 12, persona = persona, modelo = modelo }
end

local function borrar_entidad(h)
    if existe(h) then N("ENTITY::DELETE_ENTITY", "buf->", buffer.fromstring(h)) end
end

local function quitar_temporal(nombre)
    local t = temporales[nombre]
    if not t then return end
    temporales[nombre] = nil
    if t.pedido then table.insert(huerfanos, { pedido = t.pedido, hasta = A.reloj + 60, persona = t.persona }) end
    if t.h then
        if t.persona then borrar_entidad(t.h)
        else
            if existe(t.h) then N("ENTITY::DETACH_ENTITY", "h,b,b->", t.h, false, false) end
            borrar_objeto(t.h)
        end
    end
end

local function atender_temporales()
    for _, t in pairs(temporales) do
        if t.pedido then
            local estado, h = estado_pedido(t.pedido)
            if estado == 2 and h and vise.native.handle_valid(h) then
                soltar_pedido(t.pedido)
                t.pedido, t.h, t.nace = nil, h, A.reloj
                N("ENTITY::SET_ENTITY_AS_MISSION_ENTITY", "h,b,b->", h, true, true)
                if t.persona == "auto" then
                    N("VEHICLE::SET_VEHICLE_ON_GROUND_PROPERLY", "h,b,i32,b->b", h, true, 0, true)
                elseif t.persona then
                    N("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS", "h,b->", h, true)
                else
                    N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", h, true)
                    N("ENTITY::SET_ENTITY_COLLISION", "h,b,b,b->", h, false, false, false)
                end
            elseif estado ~= 1 or A.reloj > t.hasta then
                registrar("no aparecio " .. t.modelo)
                table.insert(huerfanos, { pedido = t.pedido, hasta = A.reloj + 60, persona = t.persona })
                t.pedido, t.fallo = nil, true
            end
        end
        -- El juego a veces entrega a la persona o al auto invisible: se pide mostrarlo varias veces.
        if t.persona and t.h and A.reloj < t.nace + 8 and A.reloj > (t.ver_en or 0) and existe(t.h) then
            t.ver_en = A.reloj + 0.5
            N("ENTITY::SET_ENTITY_VISIBLE", "h,b->", t.h, true)
            N("ENTITY::SET_ENTITY_ALPHA", "h,i32,b->", t.h, 255, false)
        end
    end
end

local function mano(nombre)
    local t = temporales[nombre]
    if t and t.h and existe(t.h) then return t.h end
    return nil
end
local function listo(nombre)
    local t = temporales[nombre]
    return t == nil or t.h ~= nil or t.fallo == true
end

-- Pone un objeto delante del pecho de una persona.
local function sujetar(nombre, persona, adelante, alto)
    local h = mano(nombre)
    if not h then return end
    N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", h, false)
    N("ENTITY::ATTACH_ENTITY_TO_ENTITY", "h,h,i32,v3,v3,b,b,b,b,i32->", h, persona, -1, 0.0, adelante, alto, 0.0, 0.0, 0.0,
        false, false, false, false, 2)
end

local function soltar_en(nombre, x, y, z, rumbo)
    local h = mano(nombre)
    if not h then return end
    N("ENTITY::DETACH_ENTITY", "h,b,b->", h, false, false)
    local m = medir(temporales[nombre].modelo)
    N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", h, x, y, z - (m and m.z1 or 0), false, false, false, 0.0)
    N("ENTITY::SET_ENTITY_HEADING", "h,f32->", h, rumbo or 0)
    N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", h, true)
end

-- Caminar por el mapa esquivando paredes.
local function caminar(ped, x, y, z, cerca)
    local b = buffer.create(0x80)
    buffer.writef32(b, 0x08, x)
    buffer.writef32(b, 0x0C, y)
    buffer.writef32(b, 0x10, z)
    buffer.writef32(b, 0x18, 1.0)    -- paso normal
    buffer.writei32(b, 0x20, -1)
    buffer.writef32(b, 0x24, cerca)
    buffer.writef32(b, 0x2C, 40000)
    buffer.writef32(b, 0x58, 40000)
    N("TASK::TASK_FOLLOW_NAV_MESH_TO_COORD", "h,sbuf->", ped, b) -- vise-validate: ignore
end

local function metros(x1, y1, z1, x2, y2, z2)
    return math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2 + (z1 - z2) ^ 2)
end

local function guardar_huella()
    if A.muerto_ahora or A.en_auto_ahora then huellas = {}; return end
    local u = huellas[#huellas]
    local d = u and metros(u[1], u[2], u[3], A.x, A.y, A.z) or 99
    if d > 6 then huellas = {} end -- viaje rapido o cambio de lugar
    if d > 0.8 then
        table.insert(huellas, { A.x, A.y, A.z })
        if #huellas > 60 then table.remove(huellas, 1) end
    end
end

-- Camino de llegada: hasta 16 metros de tus propios pasos, del mas lejano a ti.
local function camino_llegada()
    local ruta, largo, ax, ay, az = {}, 0, A.x, A.y, A.z
    for i = #huellas, 1, -1 do
        local p = huellas[i]
        largo = largo + metros(ax, ay, az, p[1], p[2], p[3])
        ax, ay, az = p[1], p[2], p[3]
        table.insert(ruta, 1, p)
        if largo > 16 then break end
    end
    -- Que no aparezca pegado a ti si solo diste vueltas en el mismo sitio.
    local mejor, lejos = 1, 0
    for i, p in ipairs(ruta) do
        local d = metros(p[1], p[2], p[3], A.x, A.y, A.z)
        if d > lejos then mejor, lejos = i, d end
    end
    for _ = 2, mejor do table.remove(ruta, 1) end
    if lejos < 3 then
        local _, _, r = N("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2)
        r = numero(r, 0)
        ruta = { { A.x + math.sin(r) * 3, A.y - math.cos(r) * 3, A.z } } -- detras de la camara
    end
    return ruta
end

-- Escenas cortas del personaje (agacharse, trabajar...). Nunca bloquean la entrega si fallan.
local gesto = nil
local function parar_gesto()
    if not gesto then return end
    if gesto.recurso then N("STREAMING::_REMOVE_SCENARIO_ASSET", "u32->b", gesto.recurso) end
    if gesto.activo and A.ped then N("TASK::CLEAR_PED_TASKS", "h,b->", A.ped, true) end
    gesto = nil
end
local function hacer_gesto(escena, rumbo)
    parar_gesto()
    gesto = { hash = vise.joaat(escena), rumbo = rumbo, hasta = A.reloj + 3 }
    local id = N("STREAMING::_REQUEST_SCENARIO_TYPE_FOR_PED", "h,u32,i32,i32->i32", A.ped, gesto.hash, 15, 0)
    if type(id) == "number" and id ~= 0 then gesto.recurso = id end
end
local function atender_gesto()
    if not gesto or gesto.activo then return end
    if not gesto.recurso or A.reloj > gesto.hasta
        or N("STREAMING::_HAS_SCENARIO_TYPE_LOADED", "u32->b", gesto.recurso) == true then
        gesto.activo = true
        N("TASK::TASK_START_SCENARIO_IN_PLACE_HASH", "h,u32,i32,b,u32,f32,b->", A.ped, gesto.hash, -1, true, 0, gesto.rumbo, false)
    end
end

local function rumbo_hacia(x, y) return math.atan2(-(x - A.x), y - A.y) end

local function cambiar_paso(paso)
    entrega.paso, entrega.desde = paso, A.reloj
end

local function cancelar_entrega()
    parar_gesto()
    for _, nombre in ipairs({ "repartidor", "caja", "mano", "carton" }) do quitar_temporal(nombre) end
    entrega = nil
end

local function pedido_en_camino(id)
    for _, p in ipairs(G.pedidos) do if p.id == id then return p end end
    return nil
end

local function hacer_pedido(p)
    table.insert(G.pedidos, p)
    guardar()
    avisar("Pedido a Sahara: " .. p.nombre)
end

local function instalar_pedidos(lista)
    for _, p in ipairs(lista) do
        if p.modelo then G.modelos[p.id], G.pc[p.id] = p.modelo, p.nivel
        else G.niveles[p.id] = math.max(G.niveles[p.id], p.nivel) end
        for i = #G.pedidos, 1, -1 do if G.pedidos[i] == p then table.remove(G.pedidos, i) end end
    end
    actualizar_piezas()
    guardar()
end

local function pide_accion()
    return not menu.abierto and A.reloj > (A.no_accion or 0) and (vise.input.just_pressed(REPARTO.tecla) or vise.input.pad_just_pressed(REPARTO.boton))
end

local function atender_entrega()
    local muerto = N("ENTITY::IS_ENTITY_DEAD", "h->b", A.ped) == true
    local en_auto = N("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", A.ped, false, false, false) == true
    A.muerto_ahora, A.en_auto_ahora = muerto, en_auto
    guardar_huella()
    atender_temporales()
    atender_gesto()
    if temporales.carton and entrega == nil and A.reloj > (A.tirar_carton or 0) then quitar_temporal("carton") end

    if not entrega then
        if #G.pedidos > 0 and G.lugar then
            if distancia_setup() < 15 and not en_auto and not muerto then
                entrega = { paso = "espera", desde = A.reloj, llega = A.reloj + math.random(REPARTO.espera_min, REPARTO.espera_max) }
            end
        end
        return
    end
    if muerto or not G.lugar or distancia_setup() > 35 then cancelar_entrega(); return end
    local e, t = entrega, A.reloj - entrega.desde

    if e.paso == "espera" then
        if A.reloj > e.llega and not en_auto then
            e.lista = {}
            for _, p in ipairs(G.pedidos) do table.insert(e.lista, p) end
            e.ruta, e.n = camino_llegada(), 1
            local p = e.ruta[1]
            local rumbo = math.atan2(-(A.x - p[1]), A.y - p[2])
            quitar_temporal("carton")
            crear_temporal("repartidor", REPARTO.repartidor, p[1], p[2], p[3], rumbo, true)
            crear_temporal("caja", REPARTO.caja, p[1], p[2], p[3] - 1, 0)
            cambiar_paso("crear")
        end
    elseif e.paso == "crear" then
        if listo("repartidor") and listo("caja") then
            local r = mano("repartidor")
            if r then sujetar("caja", r, 0.42, 0.08) end
            e.progreso_en, e.ultima = A.reloj + 4, nil
            cambiar_paso("andar")
        end
    elseif e.paso == "andar" then
        local r = mano("repartidor")
        local rx, ry, rz
        if r and N("ENTITY::IS_ENTITY_DEAD", "h->b", r) ~= true then rx, ry, rz = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", r, true) end
        local d = rx and metros(rx, ry, rz, A.x, A.y, A.z) or 0
        if not rx or d < 2.0 or t > 45 then
            -- Deja la caja en el suelo, entre los dos.
            local cx, cy = A.x, A.y
            if rx and d < 4 then cx, cy = (rx + A.x) / 2, (ry + A.y) / 2
            else
                local _, _, c = N("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2)
                c = numero(c, 0)
                cx, cy = A.x - math.sin(c) * 0.9, A.y + math.cos(c) * 0.9
            end
            e.cx, e.cy, e.cz = cx, cy, altura_suelo(cx, cy, A.z - 1)
            soltar_en("caja", e.cx, e.cy, e.cz, 0)
            if r and rx then
                local f = e.ruta[1]
                caminar(r, f[1], f[2], f[3] - 1, 0.6)
                e.adios = A.reloj + 14
            end
            avisar("Sahara: paquete entregado")
            cambiar_paso("caja")
        elseif A.reloj > (e.orden_en or 0) then
            e.orden_en = A.reloj + 1.5
            caminar(r, A.x, A.y, A.z - 1, 1.6)
            if e.ultima == nil or d < e.ultima - 0.3 then
                e.ultima, e.progreso_en = d, A.reloj + 5
            elseif A.reloj > e.progreso_en then
                -- Atascado (puerta cerrada, casa sin caminos): avanza por tus pasos.
                e.n = e.n + 2
                e.progreso_en, e.ultima = A.reloj + 3, nil
                local p = e.ruta[e.n]
                if p and metros(p[1], p[2], p[3], A.x, A.y, A.z) > 1.8 then
                    N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", r, p[1], p[2], p[3], false, false, false, 0.0)
                else
                    e.desde = A.reloj - 46 -- ya no hay mas camino: entrega aqui
                end
            end
        end
    elseif e.paso == "caja" then
        if metros(e.cx, e.cy, e.cz + 1, A.x, A.y, A.z) < 1.9 and not en_auto and pide_accion() then
            if A.sentado or asiento then levantarse()
            else
                e.rumbo = rumbo_hacia(e.cx, e.cy)
                hacer_gesto("kneel_browse_box", e.rumbo)
                cambiar_paso("abrir")
                if en_vivo then reaccion("unboxing", 5, 0.3) end
            end
        end
    elseif e.paso == "abrir" then
        e.progreso = limitar(t / 6, 0, 1)
        if metros(e.cx, e.cy, e.cz + 1, A.x, A.y, A.z) > 3.5 then
            parar_gesto()
            e.progreso = nil
            cambiar_paso("caja")
        elseif t > 6 then
            parar_gesto()
            quitar_temporal("caja")
            crear_temporal("carton", REPARTO.caja_vacia, e.cx, e.cy, e.cz, 0)
            e.progreso, e.carta = nil, 1
            cambiar_paso("mostrar")
        end
    elseif e.paso == "mostrar" then
        -- Una carta por cada cosa que venia en la caja.
        if t > 3 then
            if e.carta < #e.lista then e.carta = e.carta + 1; cambiar_paso("mostrar")
            else
                e.carta = nil
                for _, p in ipairs(e.lista) do
                    local modelo = EN_MANO[p.modelo or p.id]
                    if modelo then
                        crear_temporal("mano", modelo, A.x, A.y, A.z, 0)
                        break
                    end
                end
                cambiar_paso("llevar")
            end
        end
    elseif e.paso == "llevar" then
        if not e.en_mano and mano("mano") then
            e.en_mano = true
            sujetar("mano", A.ped, 0.38, 0.12)
        elseif listo("mano") and distancia_setup() < 2.4 and not en_auto and pide_accion() then
            if A.sentado or asiento then levantarse()
            else
                -- Las piezas de PC se montan en la torre; lo demas, en la mesa.
                local destino = piezas.torre
                e.tx, e.ty, e.tz = G.lugar.x, G.lugar.y, G.lugar.z + 0.75
                local pc = false
                for _, p in ipairs(e.lista) do if p.modelo then pc = true end end
                if pc and destino and destino.h then
                    local x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", destino.h, true)
                    if x then e.tx, e.ty, e.tz = x, y, z + 0.15 end
                end
                e.mx, e.my, e.mz = nil, nil, nil
                hacer_gesto(pc and "squat_browse_toolbox" or "stand_workbench_clean_carpart", rumbo_hacia(e.tx, e.ty))
                cambiar_paso("instalar")
            end
        end
    elseif e.paso == "instalar" then
        e.progreso = limitar(t / 7, 0, 1)
        local h = mano("mano")
        if h and t > 1.5 then
            -- La pieza sale de tus manos y entra poco a poco en la PC.
            if not e.mx then
                e.mx, e.my, e.mz = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", h, true)
                N("ENTITY::DETACH_ENTITY", "h,b,b->", h, false, false)
                N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", h, true)
            end
            if e.mx then
                local k = limitar((t - 1.5) / 4, 0, 1)
                k = k * k * (3 - 2 * k)
                N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", h, e.mx + (e.tx - e.mx) * k, e.my + (e.ty - e.my) * k,
                    e.mz + (e.tz - e.mz) * k, false, false, false, 0.0)
                N("ENTITY::SET_ENTITY_HEADING", "h,f32->", h, G.lugar.h + PI / 2)
            end
        end
        if distancia_setup() > 4 then
            parar_gesto()
            quitar_temporal("mano")
            e.progreso, e.en_mano = nil, true
            cambiar_paso("llevar")
        elseif t > 7 then
            parar_gesto()
            quitar_temporal("mano")
            quitar_temporal("repartidor")
            instalar_pedidos(e.lista)
            avisar(#e.lista == 1 and ("Instalado: " .. e.lista[1].nombre) or (#e.lista .. " mejoras instaladas"))
            if en_vivo then reaccion("calidad", 4, 0.3) end
            A.tirar_carton = A.reloj + 25
            entrega = nil
            return
        end
    end

    -- El repartidor se va y desaparece lejos de ti.
    if e.adios then
        local r = mano("repartidor")
        local x, y, z
        if r then x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", r, true) end
        if not x or A.reloj > e.adios or metros(x, y, z, A.x, A.y, A.z) > 13 then
            e.adios = nil
            quitar_temporal("repartidor")
        end
    end
end

-- Texto de ayuda de la entrega para la pantalla: titulo, detalle.
local function texto_entrega()
    if not entrega then
        if #G.pedidos > 0 and G.lugar then return "Tu pedido te espera", "Ve a tu setup para recibirlo" end
        return nil
    end
    local e, boton = entrega, "Pulsa " .. REPARTO.tecla .. " o Cuadrado"
    if e.paso == "espera" then return "Pedido en camino", "Llega en " .. math.max(0, math.ceil(e.llega - A.reloj)) .. " s" end
    if e.paso == "crear" or e.paso == "andar" then return "Tu repartidor esta aqui", "Quedate cerca para recibir la caja" end
    if e.paso == "caja" then return "Paquete entregado", "Acercate a la caja. " .. boton .. " para abrir" end
    if e.paso == "abrir" then return "Abriendo el paquete...", "" end
    if e.paso == "llevar" then return "Instala tu pedido", "Junto al setup: " .. boton:lower() end
    if e.paso == "instalar" then return "Instalando...", "" end
    return nil
end

local OS -- la PC: se define mas abajo

-- 8. MENU --------------------------------------------------------------------
-- Colocar todo el setup: sigue a tu mirada hasta que confirmas.
local function empezar_colocar()
    levantarse()
    menu.abierto = false
    modo = { tipo = "colocar", distancia = 1.7, giro = 0, alto = 0,
        lugar = { x = A.x, y = A.y, z = A.z - 1, h = 0 } }
    actualizar_piezas()
    aspecto_todo()
end

local function empezar_ajustar()
    if distancia_setup() > 8 then avisar("Acercate a tu setup"); return end
    levantarse()
    local lista = {}
    for _, d in ipairs(piezas_deseadas()) do table.insert(lista, { clave = d.clave, nombre = d.nombre }) end
    table.insert(lista, { clave = "asiento", nombre = "Donde te sientas" })
    menu.abierto = false
    local copia = {}
    for clave in pairs(G.movidas) do
        local x, y, z, r = movida(clave)
        copia[clave] = { x = x, y = y, z = z, r = r }
    end
    modo = { tipo = "ajustar", lista = lista, n = 1, copia = copia }
end

local function comprar_mueble(c)
    local sig = c.niveles[G.niveles[c.id] + 1]
    if not sig then avisar("Ya tienes lo mejor"); return end
    if not G.lugar then avisar("Primero coloca tu setup"); return end
    if pedido_en_camino(c.id) then avisar("Ya viene en camino"); return end
    if not cobrar(sig[2]) then return end
    hacer_pedido({ id = c.id, nivel = G.niveles[c.id] + 1, nombre = sig[1] })
end

local function comprar_componente(c, m)
    if G.modelos[c.id] == m[1] then avisar("Ya lo tienes instalado"); return end
    if m[3] < G.pc[c.id] then avisar("El que tienes es mejor"); return end
    if not G.lugar then avisar("Primero coloca tu setup"); return end
    if pedido_en_camino(c.id) then avisar("Ya viene en camino"); return end
    if not cobrar(m[4]) then return end
    hacer_pedido({ id = c.id, modelo = m[1], nivel = m[3], nombre = m[2] })
end

local function ir_a(pagina) menu.pagina, menu.fila = pagina, 1 end

local function fila_mejora(items, c, nivel, comprar)
    local sig = c.niveles[nivel + 1]
    local actual = c.niveles[nivel]
    table.insert(items, { texto = c.nombre .. ": " .. (actual and actual[1] or "nada"),
        derecha = pedido_en_camino(c.id) and "EN CAMINO" or (sig and dinero_texto(sig[2]) or "MAX"),
        nota = sig and ("Siguiente: " .. sig[1]) or "Ya tienes lo mejor",
        imagen = "p_" .. c.id .. math.min(#c.niveles, nivel + 1), mueble = true, nivel = math.min(#c.niveles, nivel + 1),
        accion = function() comprar(c) end })
end

-- Paginas de ayuda: cada fila explica una cosa.
local AYUDA = {
    { "1. Coloca tu setup", "Compralo aqui y ponlo en una casa. Mira al suelo para apuntar", "mover" },
    { "2. Empieza un directo", "Acercate a la mesa y elige Empezar directo, o pulsa Re Pag", "directo" },
    { "3. Haz cosas emocionantes", "El chat reacciona a choques, policia y saltos. Los retos pagan", "mapa" },
    { "4. Gana dinero y mejora", "Pide piezas mejores: llegan en caja y tu las instalas", "chip" },
    { "5. Usa la PC", "Mira la PC y pulsa G o Cuadrado: juegos, internet y TUICH", "pc" },
    { "6. Conoce a otros streamers", "Andan por la calle y en auto. Acercate y saluda", "silla" },
}

local function armar_menu()
    local it = {}
    if menu.pagina == "principal" then
        table.insert(it, { grupo = "DIRECTO", icono = en_vivo and "parar" or "directo", texto = en_vivo and "Terminar directo" or "Empezar directo",
            nota = en_vivo and "Cierra el directo y guarda lo que ganaste" or "Cerca del setup te sientas solo. Tambien sirve en la calle",
            accion = function() menu.abierto = false; if en_vivo then terminar_directo() else empezar_directo() end end })
        if G.lugar and distancia_setup() < AJUSTES.distancia_uso then
            table.insert(it, { icono = "pc", texto = "Usar la PC", nota = "Internet, TUICH, juegos, camara y tienda", accion = function() OS.encender() end })
            table.insert(it, { icono = "silla", texto = (A.sentado or asiento) and "Levantarme" or "Sentarme", nota = "Sentarte sin encender la PC",
                accion = function() menu.abierto = false; if A.sentado or asiento then levantarse() else sentarse() end end })
        end
        table.insert(it, { grupo = "TU SETUP", icono = "mover", texto = G.lugar and "Mover todo el setup" or "Comprar y colocar setup",
            derecha = (not G.lugar and not G.pagado) and dinero_texto(AJUSTES.precio_setup) or "",
            nota = G.lugar and "Llevalo a otro lugar o a otra casa" or "Mesa, silla, monitor y PC. Ponlo en cualquier casa", accion = empezar_colocar })
        if G.lugar then
            table.insert(it, { icono = "pieza", texto = "Mover pieza por pieza", nota = "Acomoda cada objeto y tu asiento", accion = empezar_ajustar })
            table.insert(it, { icono = "guardar", texto = "Guardar el setup", nota = "Lo quita de aqui. Conservas las mejoras",
                accion = function()
                    menu.abierto = false
                    levantarse()
                    quitar_todo()
                    G.lugar = nil
                    guardar()
                    avisar("Setup guardado: colocalo gratis cuando quieras")
                end })
            table.insert(it, { grupo = "MEJORAS", icono = "equipo", texto = "Mejorar equipo", derecha = ">", nota = "Mesa, silla, monitores, camara, microfono, luces",
                accion = function() ir_a("equipo") end })
            table.insert(it, { icono = "chip", texto = "Mejorar la PC", derecha = ">", nota = "Procesador, grafica, RAM e internet: menos lag", accion = function() ir_a("pc") end })
        end
        table.insert(it, { grupo = "OPCIONES", icono = "mapa", texto = "Streamers por el mapa", derecha = G.sin_calle == 1 and "NO" or "SI",
            nota = "Te cruzas con otros streamers en la calle y en auto",
            accion = function() G.sin_calle = G.sin_calle == 1 and 0 or 1; guardar() end })
        table.insert(it, { icono = "guardar", texto = "Guia paso a paso", derecha = (G.sin_guia == 1 or not OS.guia.pasos[math.max(1, numero(G.guia, 1))]) and "NO" or "SI",
            nota = "Misiones cortas para tu primer directo",
            accion = function()
                if G.sin_guia == 1 or not OS.guia.pasos[math.max(1, numero(G.guia, 1))] then G.sin_guia, G.guia = 0, 1 else G.sin_guia = 1 end
                guardar()
            end })
        table.insert(it, { icono = "ayuda", texto = "Como se juega", derecha = ">", nota = "Guia rapida en 6 pasos", accion = function() ir_a("ayuda") end })
        table.insert(it, { icono = "idioma", texto = "Idioma: " .. (G.idioma == 2 and "Espanol" or "English"), derecha = "",
            nota = G.idioma == 2 and "Switch to English" or "Cambiar a espanol", accion = function() OS.cambiar_idioma() end })
    elseif menu.pagina == "ayuda" then
        for _, a in ipairs(AYUDA) do table.insert(it, { texto = a[1], nota = a[2], icono = a[3], derecha = "", accion = function() end }) end
    elseif menu.pagina == "equipo" then
        for _, c in ipairs(CATALOGO) do fila_mejora(it, c, G.niveles[c.id], comprar_mueble) end
    elseif menu.pagina == "pc" then
        for _, c in ipairs(COMPONENTES) do
            local puesto
            for _, m in ipairs(c.modelos) do if m[1] == G.modelos[c.id] then puesto = m end end
            table.insert(it, { texto = c.nombre .. ": " .. puesto[2], derecha = ">", nota = "Ver modelos", imagen = puesto[1],
                nivel = puesto[3], accion = function() ir_a(c.id) end })
        end
    else
        for _, c in ipairs(COMPONENTES) do
            if c.id == menu.pagina then
                for _, m in ipairs(c.modelos) do
                    local puesto = m[1] == G.modelos[c.id]
                    local peor = m[3] < G.pc[c.id]
                    local viene = pedido_en_camino(c.id)
                    table.insert(it, { texto = m[2], imagen = m[1], nivel = m[3],
                        derecha = puesto and "INSTALADO" or (viene and viene.modelo == m[1] and "EN CAMINO") or (peor and "-" or dinero_texto(m[4])),
                        nota = puesto and "Lo tienes puesto" or (peor and "El que tienes es mejor" or "Pedir a Sahara"),
                        accion = function() comprar_componente(c, m) end })
                end
            end
        end
    end
    menu.items = it
    menu.fila = limitar(menu.fila, 1, #it)
    local nombres = { principal = "Menu principal", equipo = "Mejorar equipo", pc = "Mejorar la PC", ayuda = "Como se juega" }
    menu.titulo = nombres[menu.pagina]
    for _, c in ipairs(COMPONENTES) do if c.id == menu.pagina then menu.titulo = c.nombre end end
    -- Que conviene hacer ahora.
    if not G.lugar then menu.guia = "Primero compra tu setup y colocalo en una casa"
    elseif en_vivo then menu.guia = "Estas en vivo: haz algo emocionante o cumple un reto"
    elseif G.pedidos and #G.pedidos > 0 then menu.guia = "Tienes un pedido en camino: espera cerca de tu setup"
    elseif distancia_setup() >= AJUSTES.distancia_uso then menu.guia = "Acercate a tu setup para sentarte y usar la PC"
    else menu.guia = "Todo listo: empieza un directo o enciende la PC" end
    local q = math.floor(calidad_setup())
    menu.seguidores, menu.calidad, menu.imagen = tostring(G.seguidores), q, resolucion(q)
    menu.saldo = A.saldo and dinero_texto(A.saldo) or ""
end

-- Botones: teclado y mando a la vez.
local function pulsa(tecla, boton)
    return vise.input.just_pressed(tecla) or (boton ~= nil and vise.input.pad_just_pressed(boton))
end
local function mantiene(tecla, boton)
    return vise.input.is_down(tecla) or (boton ~= nil and vise.input.pad_is_down(boton))
end

-- Con el menu abierto estos botones no hacen nada en el juego.
local BLOQUEAR = {}
for _, nombre in ipairs({ "INPUT_PHONE", "INPUT_SELECT_WEAPON", "INPUT_JUMP", "INPUT_SPRINT", "INPUT_ATTACK", "INPUT_AIM",
    "INPUT_COVER", "INPUT_ENTER", "INPUT_RELOAD", "INPUT_MELEE_ATTACK", "INPUT_DUCK", "INPUT_CONTEXT" }) do
    table.insert(BLOQUEAR, vise.joaat(nombre))
end
local function bloquear_botones()
    for _, c in ipairs(BLOQUEAR) do N("PAD::DISABLE_CONTROL_ACTION", "i32,u32,b->", 0, c, true) end
end

local function atender_menu()
    if pulsa("UP", "DPAD_UP") then menu.fila = menu.fila > 1 and menu.fila - 1 or #menu.items end
    if pulsa("DOWN", "DPAD_DOWN") then menu.fila = menu.fila < #menu.items and menu.fila + 1 or 1 end
    if pulsa("ENTER", "CROSS") then
        local it = menu.items[menu.fila]
        if it then it.accion() end
        A.saldo = mover_dinero(0)
        if menu.abierto then armar_menu() end
    elseif pulsa("BACKSPACE", "CIRCLE") then
        if menu.pagina == "principal" then menu.abierto = false
        else
            ir_a((menu.pagina == "equipo" or menu.pagina == "pc" or menu.pagina == "ayuda") and "principal" or "pc")
            armar_menu()
        end
    end
end

local function cerrar_modo()
    modo = nil
    aspecto_todo()
    poner_todo()
end

local function atender_colocar(dt)
    local m = modo
    if mantiene("LEFT", "DPAD_LEFT") then m.giro = m.giro + dt * 1.4 end
    if mantiene("RIGHT", "DPAD_RIGHT") then m.giro = m.giro - dt * 1.4 end
    local altura = mantiene("SHIFT", "L1")
    local paso = (mantiene("UP", "DPAD_UP") and 1 or 0) - (mantiene("DOWN", "DPAD_DOWN") and 1 or 0)
    if altura then m.alto = limitar(m.alto + paso * dt * 0.4, -1, 2)
    else m.distancia = limitar(m.distancia + paso * dt * 1.2, 0.9, 5) end
    local _, _, rumbo = N("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2) -- en radianes
    rumbo = numero(rumbo, 0)
    local x, y = A.x - math.sin(rumbo) * m.distancia, A.y + math.cos(rumbo) * m.distancia
    m.lugar = { x = x, y = y, z = altura_suelo(x, y, A.z - 1) + m.alto, h = rumbo + m.giro }
    poner_todo()
    if pulsa("ENTER", "CROSS") then
        if not G.lugar and not G.pagado then
            if not cobrar(AJUSTES.precio_setup) then return end
            G.pagado = true
        end
        G.lugar = m.lugar
        cerrar_modo()
        guardar()
        avisar("Setup colocado. Acercate y empieza tu directo")
    elseif pulsa("BACKSPACE", "CIRCLE") then
        if not G.lugar then quitar_todo() end
        cerrar_modo()
    end
end

local function atender_ajustar(dt)
    local m = modo
    if pulsa("TAB", "R1") then m.n = m.n < #m.lista and m.n + 1 or 1 end
    if pulsa("Q", "L1") then m.n = m.n > 1 and m.n - 1 or #m.lista end
    local clave = m.lista[m.n].clave
    local x, y, z, r = movida(clave)
    local lado = (mantiene("RIGHT", "DPAD_RIGHT") and 1 or 0) - (mantiene("LEFT", "DPAD_LEFT") and 1 or 0)
    local frente = (mantiene("UP", "DPAD_UP") and 1 or 0) - (mantiene("DOWN", "DPAD_DOWN") and 1 or 0)
    if lado ~= 0 or frente ~= 0 then
        if mantiene("SHIFT", "SQUARE") then
            r, z = r - lado * dt * 1.4, limitar(z + frente * dt * 0.25, -2, 3)
        else
            x, y = limitar(x + lado * dt * 0.3, -4, 4), limitar(y + frente * dt * 0.3, -4, 4)
        end
        G.movidas[clave] = { x = x, y = y, z = z, r = r }
        if piezas[clave] then poner(piezas[clave], G.lugar) end
    end
    if pulsa("DELETE", "TRIANGLE") then
        G.movidas[clave] = nil
        if piezas[clave] then poner(piezas[clave], G.lugar) end
    end
    if pulsa("ENTER", "CROSS") then
        cerrar_modo()
        guardar()
        avisar("Cambios guardados")
    elseif pulsa("BACKSPACE", "CIRCLE") then
        G.movidas = m.copia
        cerrar_modo()
    end
end

-- 8b. INTERACTUAR ------------------------------------------------------------
-- Mira una pieza de tu setup de cerca y usala sin abrir el menu.
local CAM = { id = nil }
OS = { abierto = false, app = "escritorio", botones = {}, lista = {}, foco = 1, cx = 960, cy = 540, W = 1920,
    pagina = "inicio", inicio = false, vista = 1, zoom = 0, giro = 0, alto = 0, filtro = 1, web_volumen = 1, silencio = false }
local INTER = { objetivo = nil, trabajo = nil, luces = 1 }

function OS.mandar(t) if vise.events then pcall(vise.events.emit, "en_vivo.web", t) end end

local LUCES = { { "rosa", 255, 60, 150 }, { "azul", 50, 130, 255 }, { "morada", 150, 60, 255 }, { "calida", 255, 190, 120 }, { "apagada" } }

function INTER.trabajar(escena, segundos, texto, fin)
    if entrega and entrega.paso ~= "espera" then avisar("Primero termina con tu pedido"); return end
    INTER.trabajo = { hasta = A.reloj + segundos, total = segundos, texto = texto, fin = fin }
    hacer_gesto(escena, rumbo_hacia(G.lugar.x, G.lugar.y))
end

-- Que hace cada pieza: texto y accion.
function INTER.accion(clave)
    local id = clave:match("^%a+")
    if id == "silla" or id == "monitor" or id == "perifericos" then
        return "Usar la PC", OS.encender
    elseif id == "torre" then
        return "Limpiar la PC por dentro", function()
            INTER.trabajar("squat_browse_toolbox", 5, "Limpiando el polvo...", function()
                A.pc_limpia = A.reloj + 600
                avisar("PC limpia: menos lag durante 10 minutos")
                if en_vivo then reaccion("calidad", 2, 0.1) end
            end)
        end
    elseif id == "mesa" then
        return "Ordenar la mesa", function()
            INTER.trabajar("stand_workbench_clean_carpart", 5, "Ordenando la mesa...", function()
                A.mesa_limpia = A.reloj + 600
                avisar("Mesa ordenada: tu directo se ve mejor durante 10 minutos")
            end)
        end
    elseif id == "camara" then
        return en_vivo and "Terminar el directo" or "Empezar un directo", function()
            if en_vivo then terminar_directo() else empezar_directo() end
        end
    elseif id == "microfono" then
        return "Probar el microfono", function()
            if en_vivo then if cada("microfono", 20) then reaccion("microfono", 4, 0.12) end
            else avisar("Probando, probando... se escucha perfecto") end
        end
    elseif id == "luces" then
        return "Cambiar la luz", function()
            INTER.luces = INTER.luces % #LUCES + 1
            avisar("Luz " .. LUCES[INTER.luces][1])
        end
    elseif id == "altavoces" then
        return OS.silencio and "Encender los altavoces" or "Silenciar los altavoces", function()
            OS.silencio = not OS.silencio
            avisar(OS.silencio and "Altavoces en silencio" or "Altavoces encendidos")
        end
    end
    return nil
end

local function a_pantalla(x, y, z)
    local bx, by = buffer.create(8), buffer.create(8)
    if N("GRAPHICS::GET_SCREEN_COORD_FROM_WORLD_COORD", "v3,buf,buf->b", x, y, z, bx, by) ~= true then return nil end
    return buffer.readf32(bx, 0), buffer.readf32(by, 0)
end

function INTER.buscar()
    INTER.objetivo = nil
    if not G.lugar or distancia_setup() > 3.5 or A.en_auto_ahora or A.muerto_ahora then return end
    local cx, cy, cz = N("CAMERA::GET_GAMEPLAY_CAM_COORD", "->v3")
    local rx, _, rz = N("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2)
    if not cx or not rz then return end
    local fx, fy, fz = -math.sin(rz) * math.cos(rx), math.cos(rz) * math.cos(rx), math.sin(rx)
    local mejor, nota = nil, 0.8
    for clave, p in pairs(piezas) do
        if p.h and INTER.accion(clave) then
            local x, y, z, rumbo = posicion(p, G.lugar)
            local m = medir(p.modelo)
            if m then
                local ox, oy = girar((m.x1 + m.x2) / 2, (m.y1 + m.y2) / 2, rumbo)
                x, y, z = x + ox, y + oy, z + (m.z1 + m.z2) / 2
            end
            local dx, dy, dz = x - cx, y - cy, z - cz
            local d = math.sqrt(dx * dx + dy * dy + dz * dz)
            if d > 0.05 and metros(x, y, 0, A.x, A.y, 0) < 2.2 then
                local punto = (dx * fx + dy * fy + dz * fz) / d
                if clave == "mesa1" then punto = punto - 0.005 end -- la mesa no tapa a lo que tiene encima
                if punto > nota then mejor, nota = { clave = clave, x = x, y = y, z = z }, punto end
            end
        end
    end
    INTER.objetivo = mejor
end

function INTER.atender(dt)
    local t = INTER.trabajo
    if t then
        if A.muerto_ahora or A.en_auto_ahora or distancia_setup() > 4 then
            INTER.trabajo = nil
            parar_gesto()
        elseif A.reloj > t.hasta then
            INTER.trabajo = nil
            parar_gesto()
            t.fin()
        end
        return
    end
    local ocupado = entrega and entrega.paso ~= "espera" and entrega.paso ~= "crear" and entrega.paso ~= "andar"
    if menu.abierto or modo or OS.abierto or ocupado or asiento or OS.pendiente then INTER.objetivo = nil; INTER.texto = nil; return end
    if A.sentado then
        INTER.objetivo, INTER.texto, INTER.px = nil, "Encender la PC", nil
        if pide_accion() then OS.encender() end
        if vise.input.just_pressed("BACKSPACE") or vise.input.pad_just_pressed("CIRCLE") then levantarse() end
        return
    end
    if cada("mirar", 0.12) then INTER.buscar() end
    local o = INTER.objetivo
    INTER.texto = nil
    if not o or not piezas[o.clave] then return end
    local texto, accion = INTER.accion(o.clave)
    INTER.texto, INTER.px, INTER.py = texto, a_pantalla(o.x, o.y, o.z)
    if pide_accion() then accion() end
end

-- Luz de color del setup: solo dura un instante, por eso se repite siempre.
function INTER.alumbrar()
    if not G.lugar or not piezas.mesa1 or distancia_setup() > 25 then return end
    local l = LUCES[INTER.luces]
    if G.niveles.luces > 0 and l[2] then
        local x, y = girar(0, 0.1, G.lugar.h)
        N("GRAPHICS::DRAW_LIGHT_WITH_RANGE", "v3,i32,i32,i32,f32,f32->", G.lugar.x + x, G.lugar.y + y, G.lugar.z + 1.5,
            l[2], l[3], l[4], 3.0 + G.niveles.luces, AJUSTES.fuerza_luz * G.niveles.luces)
    end
end

-- Volumen de la musica segun tus altavoces y lo lejos que estas.
local ALCANCE = { [0] = { 0.4, 6 }, { 0.65, 10 }, { 0.85, 16 }, { 1.0, 30 } }
function OS.sonido()
    if not OS.web_listo or not cada("sonido", 0.3) then return end
    local a = ALCANCE[G.niveles.altavoces] or ALCANCE[0]
    local d = math.max(0, distancia_setup() - 1.5)
    local v = OS.silencio and 0 or a[1] * OS.web_volumen * limitar(1 - d / a[2], 0, 1) ^ 1.5
    if math.abs(v - (OS.enviado or -1)) > 0.015 then
        OS.enviado = v
        OS.mandar({ cmd = "volumen", v = v })
    end
end

-- 8c. CAMARAS ----------------------------------------------------------------
function CAM.poner(x, y, z, cabeceo, rumbo, fov, suave)
    if not CAM.id then
        local id = N("CAMERA::CREATE_CAMERA_WITH_PARAMS", "u32,v3,v3,f32,b,i32->i32", vise.joaat("DEFAULT_SCRIPTED_CAMERA"),
            x, y, z, cabeceo, 0.0, rumbo, fov, true, 2)
        if type(id) ~= "number" or id == 0 then return false end
        CAM.id = id
        N("CAMERA::SET_CAM_ACTIVE", "i32,b->", id, true)
        N("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", true, suave > 0, suave, true, false, 0)
        return true
    end
    N("CAMERA::SET_CAM_COORD", "i32,v3,b->", CAM.id, x, y, z, false)
    N("CAMERA::SET_CAM_ROT", "i32,v3,i32,b->", CAM.id, cabeceo, 0.0, rumbo, 2, false)
    N("CAMERA::SET_CAM_FOV", "i32,f32->", CAM.id, fov)
    return true
end

function CAM.quitar(suave)
    if not CAM.id then return end
    N("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", false, suave > 0, suave, true, false, 0)
    N("CAMERA::SET_CAM_ACTIVE", "i32,b->", CAM.id, false)
    N("CAMERA::DESTROY_CAM", "i32,b->", CAM.id, false)
    CAM.id = nil
end

-- Apunta para que el objetivo quede en el centro de un hueco de la pantalla, no en el centro de todo.
function CAM.mirar(x, y, z, tx, ty, tz, angulo, hueco, suave)
    local dx, dy, dz = tx - x, ty - y, tz - z
    local rumbo, cabeceo = math.atan2(-dx, dy), math.atan2(dz, math.sqrt(dx * dx + dy * dy))
    local fov = angulo
    if hueco then
        local t = math.tan(math.rad(angulo) / 2) * 1080 / hueco.h
        fov = limitar(2 * math.deg(math.atan(t)), 20, 100)
        t = math.tan(math.rad(fov) / 2)
        rumbo = rumbo + math.atan((hueco.x + hueco.w / 2 - OS.W / 2) / 540 * t)
        cabeceo = cabeceo + math.atan((hueco.y + hueco.h / 2 - 540) / 540 * t)
    end
    return CAM.poner(x, y, z, cabeceo, rumbo, fov, suave or 0)
end

function CAM.cabeza()
    local x, y, z = N("PED::GET_PED_BONE_COORDS", "h,i32,v3->v3", A.ped, 0x34C53E77, 0, 0, 0)
    if x and metros(x, y, z, A.x, A.y, A.z) < 1.8 and math.abs(z - A.z) > 0.01 then return x, y, z end
    return A.x, A.y, A.z + (A.sentado and 0.35 or 0.65)
end

-- Donde esta el frente del monitor, en metros desde el centro de la mesa.
function CAM.monitor()
    local _, f, alto = datos_mesa()
    local p = piezas.monitor1
    local m = p and medir(p.modelo)
    if not m then return f * 0.2, alto + 0.3, alto + 0.5 end
    local fondo, h = m.y2 - m.y1, m.z2 - m.z1
    local y = fondo > 0.3 and f - fondo + 0.03 or math.min(p.y * f, f - fondo / 2 + 0.03) - fondo / 2
    return y, alto + h * 0.55, alto + h
end

function CAM.del_setup(x, y, z)
    local wx, wy = girar(x, y, G.lugar.h)
    return G.lugar.x + wx, G.lugar.y + wy, G.lugar.z + z
end

local VISTAS = { "Webcam", "Lateral", "Desde atras" }
function CAM.directo(hueco, solo_cara)
    local y, _, arriba = CAM.monitor()
    local tx, ty, tz = CAM.cabeza()
    local angulo = 40 - OS.zoom * 6
    if OS.vista == 1 or solo_cara then
        local x0, y0, z0 = CAM.del_setup(OS.giro * 0.12, y - 0.06, arriba + 0.06 + OS.alto * 0.06)
        CAM.mirar(x0, y0, z0, tx, ty, tz - 0.06, angulo, hueco)
    elseif OS.vista == 2 then
        local x0, y0, z0 = CAM.del_setup(1.5 + OS.giro * 0.1, -0.9, 1.45 + OS.alto * 0.12)
        CAM.mirar(x0, y0, z0, tx, ty, tz - 0.15, angulo + 8, hueco)
    else
        local x0, y0, z0 = CAM.del_setup(0.65 + OS.giro * 0.15, -1.9, 1.75 + OS.alto * 0.12)
        local mx, my, mz = CAM.del_setup(0, 0.1, 0.95)
        CAM.mirar(x0, y0, z0, mx, my, mz, angulo + 14, hueco)
    end
end

-- 8d. CANALES DE NPC ---------------------------------------------------------
-- Cada streamer es una persona real del juego y habla con las voces del propio juego.
--   cuarto: se arma lejos de tu vista, solo mientras lo miras
--   calle:  esta de pie en un lugar real del mapa
--   auto:   maneja por la zona con la camara en el tablero
-- Los de calle y auto tambien aparecen cerca de ti: puedes saludarlos en persona.
local V = { canal = nil, chat = {}, seguidos = {}, dinero = {}, fuera = {}, visto = {}, proximo = 90 }
-- Puntos del recorrido de ejemplo de VISE (licencia MIT), revisados para esta version del juego.
V.lugares = {
    playa = { "Vice Beach", 123.02, -1631.72, 15.0 }, centro = { "Vice City", -1102.21, 789.84, 5.5 },
    metro = { "Vice City Este", -488.0, 1252.0, 6.5 }, keys = { "Los Keys", -2275.58, -5708.98, 4.33 },
    pantano = { "Grassrivers", -4495.0, -3739.0, 6.5 }, costa = { "Costa sur", -3066.57, -3686.25, 2.28 },
    puerto = { "Port Gellhorn", -6373.7, 3844.0, 17.5 }, monte = { "Mount Kalaga", -2868.0, 6081.0, 156.0 },
}
-- { tipo, lugar, animacion de pie o auto }. Los que no estan aqui transmiten desde su cuarto.
V.donde = {
    GatorDan = { "calle", "pantano", "stand_smoke" }, SkateNico = { "calle", "playa", "stand_cellphone" },
    ProTurista = { "calle", "keys", "stand_cellphone" }, CubanitoFM = { "calle", "centro", "stand_drink" },
    HippieSol = { "calle", "monte", "stand_drink" },
    MC_Calle8 = { "auto", "metro", "sultan" }, TurnoDeNoche = { "auto", "costa", "stanierg2" },
    ReyDelPodcast = { "auto", "puerto", "baller8" },
}
local CANALES = {
    { "LunaBytes", "a_f_y_aa_hipsterarty_casual_mixed_mid_00", "sit_officechair_atdesk_computer", "Solo charlando", "Cafe, musica y chisme", 640, { 255, 90, 170 }, "prop_am_shelf_com_w_03a", "ella" },
    { "GatorDan", "a_m_x_aa_swampfolk_casual_mixed_low_00", "sit_chair_drink", "Vida en el pantano", "Hoy les cuento lo del caiman", 1850, { 120, 220, 90 }, "mint_shelf_wood_02a", "el" },
    { "DropKingTY", "a_m_y_aa_hypebeast_casual_mixed_high_00", "stand_cellphone", "Moda", "Abriendo zapatillas carisimas", 3200, { 255, 60, 60 }, "prop_am_shelf_storage_tarp_01", "el" },
    { "SkateNico", "a_m_y_aa_skatewear_casual_mixed_mid_00", "sit_chair_smoke", "Deportes", "Viendo sus trucos (y caidas)", 910, { 80, 170, 255 }, "prop_am_shelf_metal_04a", "el" },
    { "DonaMarta", "a_f_o_aa_genpopretireecasual_mixed_mixed_mid_00", "sit_chair_read_magazine", "Solo charlando", "La abuela lee sus mensajes", 5400, { 255, 200, 130 }, "mint_shelves_wooden_01a", "ella" },
    { "MC_Calle8", "a_m_y_aa_hiphop_casual_mixed_mid_00", "stand_drink", "Musica", "Freestyle con palabras del chat", 2300, { 170, 80, 255 }, "prop_am_shelf_com_w_05a", "el" },
    { "ArteViejo", "a_m_x_aa_streetartist_casual_mixed_mid_00", "sit_chair_tablet", "Arte", "Pintando un mural digital", 480, { 90, 230, 210 }, "prop_am_shelf_metal_05a", "el" },
    { "CubanitoFM", "a_m_y_aa_genpopcuban_casual_mixed_mid_00", "stand_smoke", "Musica", "Salsa toda la noche", 1270, { 255, 150, 50 }, "prop_am_shelf_bamboo_01a", "el" },
    { "TurnoDeNoche", "a_f_x_aa_genpop_casual_mixed_low_00", "sit_chair_cellphone", "Solo charlando", "No puedo dormir, hablemos", 210, { 70, 90, 220 }, "prop_am_shelf_com_w_04b", "ella" },
    { "ProTurista", "a_m_y_aa_tourist_casual_mixed_mid_00", "sit_chair_laptop", "Viajes", "Me perdi en Vice City", 760, { 255, 230, 90 }, "mint_shelving_unit_01a", "el" },
    { "ReyDelPodcast", "a_m_x_aa_entrepreneurbohemian_casual_mixed_mid_00", "sit_chair_attable_interested_forward_drink", "Podcast", "Como ganar tu primer millon", 1490, { 230, 190, 90 }, "mint_shelves_office_01a", "el" },
    { "HippieSol", "a_f_x_aa_genpopcountryrural_casual_mixed_mid_00", "sit_chair", "Bienestar", "Respira conmigo 10 horas", 330, { 150, 255, 150 }, "mint_shelf_h_wood_03a", "ella" },
}
-- Lo que hace cada uno mientras transmite: animaciones del propio juego, que van cambiando.
V.rutina = {
    LunaBytes = { "stand_dance_techno_med", "stand_flirty", "stand_dance_latin_sexy_low", "stand_mirror_selfie", "stand_dance_techno_handsinair_high" },
    GatorDan = { "stand_drink_gangvibe", "stand_dance_rock_low", "stand_smoke_gangvibe", "stand_cheer" },
    DropKingTY = { "stand_dance_hiphop_med", "stand_armscrossed_gangvibe", "stand_dance_hiphop_high", "stand_mirror_selfie" },
    SkateNico = { "stand_dance_hiphop_high", "stand_cheer", "stand_dance_techno_cringe_high", "stand_mirror_selfie" },
    DonaMarta = { "sit_chair_read_magazine", "sit_chair_drink", "sit_chair_leanforward", "sit_chair_cellphone", "sit_chair_read_book" },
    MC_Calle8 = { "stand_dance_hiphop_high", "stand_generic_gangvibe", "stand_dance_hiphop_med", "stand_drink_gangvibe" },
    ArteViejo = { "stand_tablet", "stand_dance_rock_med", "stand_smoke_gangvibe", "stand_stretch_arms" },
    CubanitoFM = { "stand_dance_latin_high", "stand_dance_latin_drink_med", "stand_dance_latin_sexy_high", "stand_dance_latin_med" },
    TurnoDeNoche = { "stand_stretch", "stand_dance_techno_low", "stand_cellphone_gangvibe" },
    ProTurista = { "stand_camera_takephoto", "stand_checkmap", "stand_dance_drunk_med", "stand_cheer" },
    ReyDelPodcast = { "stand_generic_gangvibe", "stand_dance_latin_low", "stand_drink_gangvibe" },
    HippieSol = { "sit_ground_yoga", "stand_stretch_arms", "sit_ground_meditate", "stand_dance_latin_low" },
}
V.actos, V.malos, V.turno = {}, {}, {}
local VOCES = { hola = { 0x9C023ECA, 0x891C6839, 0x9123729A }, gracias = { 0x6BAB3DDF, 0x697B520F, 0x3844C3A7 },
    charla = { 0x0E4F9AFF, 0xE5698E4E, 0x9ABD92CE, 0xD8A99553 }, adios = { 0x18628258, 0x9AE2B3FC } }
local FRASES = {
    hola = { "Hola, hola! Bienvenido al directo", "Mira quien llego! Ponte comodo", "Que bueno verte por aqui" },
    gracias = { "Que?! Muchisimas gracias, de verdad", "Eres un crack, gracias por el apoyo", "Con esto pago la renta, gracias!" },
    adios = { "Gracias por pasar, nos vemos", "Cuidate mucho, vuelve pronto" },
    saludo = { "Un saludo para ti, colega streamer!", "Te sigo hace rato, me encanta tu contenido" },
    charla = { "Hoy el trafico en Vice City estaba imposible", "El chat no me deja en paz, los quiero", "Alguien sabe por que hay un caiman en mi piscina?",
        "Si llegamos a la meta me rapo la cabeza", "Mi vecino volvio a robar el internet", "Ayer vi cinco persecuciones desde mi ventana",
        "No, no voy a decir donde vivo", "Leo un mensaje mas y me voy a comer", "Dejen de donar para que cante, no voy a cantar",
        "Se me enfrio el cafe otra vez", "Este es el mejor chat de toda Leonida", "Ese clip de ayer ya lo vio hasta mi mama",
        "Si se corta es por la tormenta, no por la renta", "Prometo que manana empiezo temprano" },
}

function V.en_linea(i) return A.reloj > (V.fuera[i] or 0) and (i + math.floor(A.reloj / 420)) % 5 ~= 0 end
function V.viendo(i)
    local k = CANALES[i]
    return math.floor(k[6] * (1 + 0.18 * math.sin(A.reloj / 47 + i * 2.1) + 0.05 * math.sin(A.reloj / 9 + i)))
end

function V.tipo(i)
    local d = V.donde[CANALES[i][1]]
    if d then return d[1], V.lugares[d[2]], d[3] end
    return "cuarto"
end

-- Busca un punto de acera (o de calle, para autos) cerca de un lugar.
function V.punto(x, y, z, auto)
    local b, r = buffer.create(16), buffer.create(16)
    for vuelta = 0, 16 do -- primero ahi mismo, despues en circulos
        local g, d = vuelta * PI / 4, vuelta == 0 and 0 or (vuelta <= 8 and 35 or 90)
        local px, py = x + math.cos(g) * d, y + math.sin(g) * d
        if auto then
            if N("PATH::GET_CLOSEST_VEHICLE_NODE_WITH_HEADING", "v3,buf,buf,i32->b", px, py, z, b, r, 1) == true then
                return buffer.readf32(b, 0), buffer.readf32(b, 4), buffer.readf32(b, 8), buffer.readf32(r, 0)
            end
        else
            for _, filtro in ipairs({ 13, 12 }) do -- acera; o cualquier suelo que no sea interior ni agua
                if N("PATH::GET_SAFE_COORD_FOR_PED", "v3,b,buf,i32->b", px, py, z, true, b, filtro) == true then
                    local qx, qy, qz = buffer.readf32(b, 0), buffer.readf32(b, 4), buffer.readf32(b, 8)
                    if N("PATH::IS_POINT_ON_ROAD", "v3->b", qx, qy, qz) ~= true then return qx, qy, qz, 0 end
                end
            end
        end
    end
    return nil
end

-- Animaciones: se pide, se espera a que cargue, se pone y se comprueba. Si una falla, sigue la proxima.
function V.soltar_acto(quien)
    local a = V.actos[quien]
    V.actos[quien] = nil
    if a and a.recurso then N("STREAMING::_REMOVE_SCENARIO_ASSET", "u32->b", a.recurso) end
end
function V.actuar(quien, h, escena, rumbo, segundos)
    V.soltar_acto(quien)
    local a = { h = h, escena = escena, hash = vise.joaat(escena), rumbo = rumbo, paso = "cargar", hasta = A.reloj + 2.5, cambia = A.reloj + segundos }
    local id = N("STREAMING::_REQUEST_SCENARIO_TYPE_FOR_PED", "h,u32,i32,i32->i32", h, a.hash, 15, 0)
    if type(id) == "number" and id ~= 0 then a.recurso = id end
    V.actos[quien] = a
end
function V.otro_acto(quien, h, i, rumbo)
    local lista = V.rutina[CANALES[i][1]]
    local escena
    for _ = 1, #lista do
        V.turno[i] = (V.turno[i] or 0) % #lista + 1
        escena = lista[V.turno[i]]
        if not V.malos[escena] then break end
    end
    if V.malos[escena] then escena = "stand_cellphone" end
    V.actuar(quien, h, escena, rumbo, 13 + math.random() * 8)
end
function V.atender_acto(quien, i)
    local a = V.actos[quien]
    if not a then return end
    if not existe(a.h) then V.soltar_acto(quien); return end
    if a.paso == "cargar" then
        if a.recurso and A.reloj < a.hasta and N("STREAMING::_HAS_SCENARIO_TYPE_LOADED", "u32->b", a.recurso) ~= true then return end
        N("TASK::TASK_START_SCENARIO_IN_PLACE_HASH", "h,u32,i32,b,u32,f32,b->", a.h, a.hash, -1, true, 0, a.rumbo, false)
        N("PED::SET_PED_KEEP_TASK", "h,b->", a.h, true)
        a.paso, a.hasta = "ver", A.reloj + 3.5
    elseif a.paso == "ver" and A.reloj > a.hasta then
        a.paso = "listo"
        if N("PED::IS_PED_USING_ANY_SCENARIO", "h,b->b", a.h, false) == false and N("TASK::IS_PED_ACTIVE_IN_SCENARIO", "h,b->b", a.h, false) == false then
            registrar("no sirvio la animacion " .. a.escena)
            V.malos[a.escena] = true
            if a.escena ~= "stand_cellphone" then V.otro_acto(quien, a.h, i, a.rumbo) end
        end
    elseif a.paso == "listo" and A.reloj > a.cambia then
        V.otro_acto(quien, a.h, i, a.rumbo)
    end
end

function V.sentar_en_auto(ped, auto, prisa)
    N("PED::SET_PED_INTO_VEHICLE", "h,h,i32->", ped, auto, -1)
    N("VEHICLE::SET_VEHICLE_ENGINE_ON", "h,b,b,b->", auto, true, true, false)
    N("TASK::TASK_VEHICLE_DRIVE_WANDER", "h,h,f32,i32,b->", ped, auto, prisa, 1065091, false)
end

-- Mirar un lugar lejano: el juego carga esa zona y tu personaje queda quieto,
-- porque el suelo de tu casa puede descargarse mientras tanto.
function V.ir_a_zona(x, y, z)
    V.lejos = true
    if V.quieto ~= A.ped then
        V.quieto = A.ped
        N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", A.ped, true)
    end
    V.volver = nil
    N("STREAMING::SET_FOCUS_POS_AND_VEL", "v3,v3->", x, y, z, 0.0, 0.0, 0.0)
    N("STREAMING::LOAD_SCENE_STOP", "->")
    N("STREAMING::LOAD_SCENE_START_SPHERE", "v3,f32,i32->b", x, y, z, 60.0, 0)
end
function V.dejar_zona()
    if not V.lejos then return end
    V.lejos = nil
    N("STREAMING::LOAD_SCENE_STOP", "->")
    N("STREAMING::CLEAR_FOCUS", "->")
    V.volver = A.reloj
end
-- Suelta a tu personaje cuando el suelo de tu casa ya volvio.
function V.soltar(ya)
    if not V.quieto or (V.lejos and not ya) then return end
    local paso = A.reloj - (V.volver or A.reloj)
    if not ya and paso < 10 then
        if A.x then N("STREAMING::REQUEST_COLLISION_AT_COORD", "v3->", A.x, A.y, A.z) end
        if paso < 0.5 or N("ENTITY::HAS_COLLISION_LOADED_AROUND_POSITION", "v3->b", A.x, A.y, A.z) ~= true then return end
    end
    if existe(V.quieto) then N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", V.quieto, false) end
    V.quieto, V.volver = nil, nil
end

function V.cerrar()
    if not V.canal then return end
    V.dejar_zona()
    V.soltar_acto("npc")
    V.viaje, V.foco, V.visible = nil, nil, nil
    for _, nombre in ipairs({ "npc", "npc_auto", "npc_silla", "npc_fondo1", "npc_fondo2", "npc_fondo3", "npc_fondo4", "npc_fondo5", "npc_letrero" }) do quitar_temporal(nombre) end
    V.canal, V.sitio, V.actuando, V.fondos, V.frase = nil, nil, nil, nil, nil
end

function V.abrir(i)
    V.cerrar()
    if not G.lugar then return end
    if V.vecino and V.vecino.i == i then V.despedir() end
    V.sentada = false
    V.canal, V.desde, V.chat, V.siguiente, V.habla_en = i, A.reloj, {}, 0, A.reloj + 5
    local tipo, lugar = V.tipo(i)
    if tipo == "cuarto" then V.armar_cuarto(); return end
    V.viaje = { tipo = tipo, desde = A.reloj, x = lugar[2], y = lugar[3], z = lugar[4] }
    V.ir_a_zona(lugar[2], lugar[3], lugar[4])
end

function V.armar_cuarto()
    local k = CANALES[V.canal]
    V.dejar_zona()
    V.soltar_acto("npc")
    V.viaje, V.actuando, V.foco, V.visible, V.subidas = nil, nil, nil, nil, nil
    -- Alto sobre tu casa: nadie lo ve y no estorba a nada.
    V.sitio = { x = G.lugar.x, y = G.lugar.y, z = G.lugar.z + 45, h = 0 }
    local s = V.sitio
    crear_temporal("npc", k[2], s.x, s.y, s.z + 1, s.h, true)
    crear_temporal("npc_fondo1", k[8], s.x, s.y - 1.1, s.z, s.h + math.pi)
    crear_temporal("npc_letrero", "prop_am_sign_neon_dreich_01a", s.x + 0.65, s.y - 0.8, s.z + 1.5, s.h + math.pi)
    V.sentada = V.rutina[k[1]][1]:sub(1, 9) == "sit_chair"
    if V.sentada then crear_temporal("npc_silla", "prop_am_chair_office_05a", s.x, s.y - 0.05, s.z, s.h + math.pi) end
end

-- Directo desde la calle o un auto. Si la zona no carga, el streamer transmite desde su cuarto.
function V.viajar()
    local v, k = V.viaje, CANALES[V.canal]
    if not v.listo then
        if not cada("zona", 0.2) then return end
        N("STREAMING::REQUEST_COLLISION_AT_COORD", "v3->", v.x, v.y, v.z)
        local paso = A.reloj - v.desde
        if paso > 11 then
            registrar("no cargo la zona de " .. k[1] .. ", va a su cuarto")
            for _, nombre in ipairs({ "npc", "npc_auto" }) do quitar_temporal(nombre) end
            V.armar_cuarto()
            return
        end
        if paso < 1.5 or N("ENTITY::HAS_COLLISION_LOADED_AROUND_POSITION", "v3->b", v.x, v.y, v.z) ~= true then return end
        if paso < 6 and N("STREAMING::IS_LOAD_SCENE_LOADED", "->b") ~= true then return end
        local x, y, z, h = V.punto(v.x, v.y, v.z, v.tipo == "auto")
        if not x then return end -- se intenta otra vez hasta que se acabe el tiempo
        v.listo = true
        local _, _, extra = V.tipo(V.canal)
        V.sitio = { x = x, y = y, z = z, h = h }
        crear_temporal("npc", k[2], x, y, z + 1, h, true)
        if v.tipo == "auto" then crear_temporal("npc_auto", extra, x, y, z + 0.6, h, "auto") end
        return
    end
    local p, a = temporales.npc, temporales.npc_auto
    if (p and p.fallo) or (a and a.fallo) then
        for _, nombre in ipairs({ "npc", "npc_auto" }) do quitar_temporal(nombre) end
        V.armar_cuarto()
        return
    end
    if not p or not p.h or not existe(p.h) or (a and (not a.h or not existe(a.h))) then return end
    if not V.actuando then
        N("ENTITY::SET_ENTITY_INVINCIBLE", "h,b->", p.h, true)
        if a then
            N("ENTITY::SET_ENTITY_INVINCIBLE", "h,b->", a.h, true)
            V.sentar_en_auto(p.h, a.h, 11.0)
        else
            N("ENTITY::PLACE_ENTITY_ON_GROUND_PROPERLY", "h,b->b", p.h, false)
            N("ENTITY::SET_ENTITY_HEADING", "h,f32->", p.h, V.sitio.h)
            V.otro_acto("npc", p.h, V.canal, V.sitio.h)
        end
        V.actuando = A.reloj
        V.habla_en = A.reloj + 2
    end
    if a and cada("sube", 1) and N("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", p.h, false, false, false) == false then
        -- El auto llego antes que la persona: se vuelve a sentar. Si no se puede, va a su cuarto.
        V.subidas = (V.subidas or 0) + 1
        if V.subidas > 5 then
            registrar("no pudo subir al auto " .. k[1])
            for _, nombre in ipairs({ "npc", "npc_auto" }) do quitar_temporal(nombre) end
            V.armar_cuarto()
            return
        end
        V.sentar_en_auto(p.h, a.h, 11.0)
    elseif not a and cada("cae", 1) then
        local x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", p.h, true)
        if x and (z < V.sitio.z - 3 or metros(x, y, 0, V.sitio.x, V.sitio.y, 0) > 6) then
            N("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", p.h, V.sitio.x, V.sitio.y, V.sitio.z + 1, false, false, false, 0.0)
            V.otro_acto("npc", p.h, V.canal, V.sitio.h)
        end
    end
    -- El auto se mueve: la zona cargada va con el.
    if a and cada("zona", 0.4) then
        local x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", a.h, true)
        if x then N("STREAMING::SET_FOCUS_POS_AND_VEL", "v3,v3->", x, y, z, 0.0, 0.0, 0.0) end
    end
end

function V.decir(tipo, quien)
    local h = quien or (V.canal and temporales.npc and temporales.npc.h)
    if not h or not existe(h) then return end
    V.frase = azar(FRASES[tipo] or FRASES.charla)
    V.frase_hasta = A.reloj + 2.5 + #V.frase * 0.05
    V.habla_en = V.frase_hasta + 3 + math.random() * 6
    -- Misma forma en que los scripts del juego piden una voz.
    local voces = VOCES[tipo] or (tipo == "saludo" and VOCES.hola) or VOCES.charla
    local b = buffer.create(0x80)
    buffer.writeu32(b, 0x10, voces[math.random(1, #voces)])
    buffer.writeu32(b, 0x18, 0xFFFFFFFF)
    buffer.writeu32(b, 0x1C, 0xA7D938A5)
    buffer.writeu32(b, 0x24, 4)
    buffer.writeu32(b, 0x28, 2)
    buffer.writeu32(b, 0x3C, 2)
    buffer.writeu32(b, 0x40, 2)
    buffer.writeu8(b, 0x44, 1)
    buffer.writeu8(b, 0x45, 1)
    buffer.writeu8(b, 0x46, 1)
    N("AUDIO::PLAY_PED_AMBIENT_SPEECH_NATIVE", "h,sbuf->b", h, b)
end

function V.comentar(texto, propio)
    table.insert(V.chat, { usuario = propio and "Tu" or USUARIOS[math.random(1, #USUARIOS)], texto = texto, color = math.random(1, 6) })
    while #V.chat > 12 do table.remove(V.chat, 1) end
end

function V.lista() -- "ok", "cargando" o "fallo"
    local t = temporales.npc
    if V.viaje and (not t or t.fallo) then return "cargando" end
    if not t or t.fallo then return "fallo" end
    if t.h and not existe(t.h) then return "fallo" end
    return t.h and V.actuando and A.reloj > V.actuando + 1.2 and (V.visible or A.reloj > V.actuando + 3.5) and "ok" or "cargando"
end

-- La cabeza se mueve mucho al bailar: la camara la sigue con suavidad.
function V.seguir(x, y, z)
    local f = V.foco
    if not f or metros(x, y, z, f.x, f.y, f.z) > 1.5 then f = { x = x, y = y, z = z, t = A.reloj }; V.foco = f end
    local p = limitar((A.reloj - f.t) * 2.5, 0, 1)
    f.x, f.y, f.z, f.t = f.x + (x - f.x) * p, f.y + (y - f.y) * p, f.z + (z - f.z) * p, A.reloj
    return f.x, f.y, f.z
end

function V.atender(hueco)
    local viaje = V.viaje
    if viaje then V.viajar() end
    local k, s, t = CANALES[V.canal], V.sitio, temporales.npc
    if not V.viaje and t and t.h and not V.actuando and existe(t.h) then
        N("ENTITY::SET_ENTITY_INVINCIBLE", "h,b->", t.h, true)
        N("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", t.h, true)
        V.otro_acto("npc", t.h, V.canal, s.h)
        V.actuando = A.reloj
        V.habla_en = A.reloj + 2
    end
    if V.actuando and not V.visible and t and t.h and N("PED::IS_PED_READY_TO_RENDER", "h->b", t.h) == true then V.visible = true end
    V.atender_acto("npc", V.canal)
    -- El fondo se repite a los lados hasta llenar la imagen.
    if not V.viaje and not V.fondos and temporales.npc_fondo1 and temporales.npc_fondo1.h then
        local m = medir(k[8])
        local ancho = m and limitar(m.x2 - m.x1, 0.4, 3) or 1
        crear_temporal("npc_fondo2", k[8], s.x - ancho, s.y - 1.1, s.z, s.h + math.pi)
        crear_temporal("npc_fondo3", k[8], s.x + ancho, s.y - 1.1, s.z, s.h + math.pi)
        crear_temporal("npc_fondo4", k[8], s.x - ancho * 2, s.y - 1.1, s.z, s.h + math.pi)
        crear_temporal("npc_fondo5", k[8], s.x + ancho * 2, s.y - 1.1, s.z, s.h + math.pi)
        V.fondos = true
    end
    if V.viaje and t and t.h and V.actuando and existe(t.h) then
        -- En la calle y en el auto la camara va delante de la cara, como un celular o una camara de tablero.
        local auto = temporales.npc_auto
        local ex, ey, ez = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", t.h, true)
        local rumbo = auto and numero(N("ENTITY::GET_ENTITY_HEADING", "h->f32", auto.h), 0) or s.h -- si baila, la camara no gira con el
        local x, y, z = N("PED::GET_PED_BONE_COORDS", "h,i32,v3->v3", t.h, 0x34C53E77, 0, 0, 0)
        if ex and (not x or metros(x, y, z, ex, ey, ez) > 3) then x, y, z = ex, ey, ez + 0.6 end
        if x then
            if not auto then x, y, z = V.seguir(x, y, z) end
            local lejos, lado = auto and 0.68 or 2.0, auto and 0.10 or 0.4 + math.sin(A.reloj * 0.4) * 0.12
            local fx, fy = -math.sin(rumbo), math.cos(rumbo)
            CAM.mirar(x + fx * lejos + fy * lado, y + fy * lejos - fx * lado, z + 0.06, x, y, z - (auto and 0.05 or 0.32), auto and 52 or 44, hueco)
            if not auto then -- aro de luz, para verlo bien de noche
                N("GRAPHICS::DRAW_LIGHT_WITH_RANGE", "v3,i32,i32,i32,f32,f32->", x + fx * 1.6, y + fy * 1.6, z + 0.5, 255, 240, 222, 4.0, AJUSTES.fuerza_luz * 0.5)
            end
        end
    elseif not V.viaje and t and t.h and existe(t.h) then
        local x, y, z = N("PED::GET_PED_BONE_COORDS", "h,i32,v3->v3", t.h, 0x34C53E77, 0, 0, 0)
        if not x or metros(x, y, z, s.x, s.y, s.z + 1) > 3 then x, y, z = s.x, s.y, s.z + 1.3 end
        x, y, z = V.seguir(x, y, z)
        local vaiven = math.sin(A.reloj * 0.4) * 0.01
        if V.sentada then CAM.mirar(x + 0.12 + vaiven, y + 1.15, z + 0.04, x, y, z - 0.12, 38, hueco)
        else CAM.mirar(s.x + 0.2 + vaiven * 6, s.y + 1.75, z + 0.02, x, y, z - 0.30, 40, hueco) end
        N("GRAPHICS::DRAW_LIGHT_WITH_RANGE", "v3,i32,i32,i32,f32,f32->", x + 0.5, y + 1.1, z + 0.5, 255, 236, 214, 3.5, AJUSTES.fuerza_luz * 0.8)
        N("GRAPHICS::DRAW_LIGHT_WITH_RANGE", "v3,i32,i32,i32,f32,f32->", x - 0.7, y - 0.4, z + 0.5, k[7][1], k[7][2], k[7][3], 3.5, AJUSTES.fuerza_luz * 1.6)
    end
    if V.lista() == "ok" and A.reloj > V.habla_en then
        V.decir(V.saludo and "charla" or "hola")
        V.saludo = true
    end
    if A.reloj > V.siguiente and V.lista() == "ok" then
        V.siguiente = A.reloj + limitar(900 / k[6], 0.5, 3) * (0.6 + math.random())
        V.comentar(azar(CHAT[math.random() < 0.5 and "mesa" or "calle"]))
    end
end

-- ENCUENTROS: un streamer de calle o de auto cerca de ti, uno a la vez.
function V.despedir()
    V.soltar_acto("vecino")
    quitar_temporal("vecino")
    quitar_temporal("vecino_auto")
    V.vecino, V.placa = nil, nil
end

function V.traer(i, x, y, z, h, en_casa)
    local k, tipo, _, extra = CANALES[i], V.tipo(i)
    V.vecino = { i = i, tipo = tipo, en_casa = en_casa }
    crear_temporal("vecino", k[2], x, y, z + 1, h, true)
    if tipo == "auto" then crear_temporal("vecino_auto", extra, x, y, z + 0.6, h, "auto") end
end

function V.buscar_vecino()
    -- 1. Su lugar de siempre, si pasas por ahi.
    for i = 1, #CANALES do
        local tipo, lugar = V.tipo(i)
        if lugar and V.en_linea(i) and A.reloj > (V.visto[i] or 0) then
            local d = metros(lugar[2], lugar[3], 0, A.x, A.y, 0)
            if d < 150 and d > 20 then
                local x, y, z, h = V.punto(lugar[2], lugar[3], lugar[4], tipo == "auto")
                if x then V.traer(i, x, y, z, h, true); return end
            end
        end
    end
    -- 2. Cada pocos minutos, uno anda por donde tu estas.
    if A.reloj < V.proximo then return end
    V.proximo = A.reloj + 8
    if N("INTERIOR::GET_INTERIOR_FROM_ENTITY", "h->i32", A.ped) ~= 0 then return end -- solo al aire libre
    if numero(N("PLAYER::GET_PLAYER_WANTED_LEVEL", "i32->i32", 0), 0) > 0 then return end
    local libres = {}
    for i = 1, #CANALES do
        if V.tipo(i) ~= "cuarto" and V.en_linea(i) and A.reloj > (V.visto[i] or 0) then table.insert(libres, i) end
    end
    if #libres == 0 then return end
    local i = azar(libres)
    local _, _, rumbo = N("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2)
    local g = numero(rumbo, 0) + (math.random() - 0.5) * 2
    local d = A.en_auto_ahora and 130 or 70
    local x, y, z, h = V.punto(A.x - math.sin(g) * d, A.y + math.cos(g) * d, A.z, V.tipo(i) == "auto")
    if not x or math.abs(z - A.z) > 12 then return end
    local lejos = metros(x, y, 0, A.x, A.y, 0)
    if lejos < 30 or lejos > 200 then return end -- que no aparezca de golpe en tu cara
    V.traer(i, x, y, z, h, false)
end

function V.saludar_en_persona()
    local e, k = V.vecino, CANALES[V.vecino.i]
    local h = temporales.vecino.h
    V.decir("saludo", h)
    if e.tipo == "calle" then
        N("TASK::TASK_TURN_PED_TO_FACE_ENTITY", "h,h,i32,f32,f32,f32->", h, A.ped, -1, -1.0, -1.0, -1.0)
        V.soltar_acto("vecino")
        e.vuelve = A.reloj + 2.5
        e.celebra = true
    end
    if e.saludado then return end
    e.saludado = true
    OS.guia.saludo = true
    local n = 5 + math.floor(k[6] * 0.01)
    if en_vivo then
        n = n * 2
        A.exacto = A.exacto + k[6] * 0.02
        reaccion("saludo", 6, 0.35)
    end
    G.seguidores, A.nuevos, A.sucio = G.seguidores + n, (A.nuevos or 0) + n, true
    avisar("Saliste en el directo de " .. k[1] .. ": +" .. n .. " seguidores")
end

function V.pasear()
    V.soltar(false)
    local e = V.vecino
    V.placa = nil
    if G.sin_calle == 1 then if e then V.despedir() end return end
    if not e then
        if not OS.abierto and not OS.pendiente and not modo and not A.muerto_ahora and cada("vecino", 2) then V.buscar_vecino() end
        return
    end
    local t, a = temporales.vecino, temporales.vecino_auto
    if not t or t.fallo or (a and a.fallo) or (t.h and not existe(t.h)) or (a and a.h and not existe(a.h)) then
        V.visto[e.i], V.proximo = A.reloj + 120, A.reloj + 60
        V.despedir()
        return
    end
    if not t.h or (a and not a.h) then return end
    if not e.listo then
        e.listo = true
        N("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS", "h,b->", t.h, false) -- se asusta y reacciona como cualquiera
        if a then V.sentar_en_auto(t.h, a.h, 9.0); e.sube = A.reloj + 2 else e.vuelve = 0 end
        if not e.en_casa then avisar(CANALES[e.i][1] .. " esta en vivo cerca de ti") end
    end
    if a and e.sube and A.reloj > e.sube then
        e.sube, e.veces = A.reloj + 2, (e.veces or 0) + 1
        if N("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", t.h, false, false, false) ~= false or e.veces > 4 then e.sube = nil
        else V.sentar_en_auto(t.h, a.h, 9.0) end
    end
    local x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", t.h, true)
    if not x then return end
    local d = metros(x, y, z, A.x, A.y, A.z)
    if d > 230 or (not V.en_linea(e.i) and d > 40) or (e.muerto and d > 90) then
        V.visto[e.i] = A.reloj + (e.saludado and 600 or 240)
        V.proximo = A.reloj + 180 + math.random() * 180
        V.despedir()
        return
    end
    if e.muerto then return end
    if N("ENTITY::IS_ENTITY_DEAD", "h->b", t.h) == true then
        e.muerto = true
        V.fuera[e.i] = A.reloj + 900
        avisar("Se corto el directo de " .. CANALES[e.i][1])
        return
    end
    if e.vuelve and A.reloj > e.vuelve then
        e.vuelve = nil
        local rumbo = numero(N("ENTITY::GET_ENTITY_HEADING", "h->f32", t.h), 0)
        if e.celebra then V.actuar("vecino", t.h, "stand_cheer", rumbo, 6) else V.otro_acto("vecino", t.h, e.i, rumbo) end
        e.celebra = nil
    end
    if not a then V.atender_acto("vecino", e.i) end
    if OS.abierto or OS.pendiente or menu.abierto or modo then return end
    if d < (a and 55 or 30) then
        local px, py = a_pantalla(x, y, z + (a and 1.5 or 1.05))
        if px then V.placa = { nombre = CANALES[e.i][1], viendo = V.viendo(e.i), x = px, y = py } end
    end
    if d < 14 and cada("vecino_habla", 11) then V.decir("charla", t.h) end
    if d < (a and 7 or 2.8) and not INTER.texto and not INTER.trabajo and not (A.en_auto_ahora and not a) then
        INTER.texto, INTER.px = "Saludar a " .. CANALES[e.i][1], nil
        if pide_accion() then V.saludar_en_persona() end
    end
end

-- 8e. JOYSYSTEM --------------------------------------------------------------
-- Juegos 3D gratis de otras personas. Se abren en su pagina oficial, dentro del monitor:
-- aqui no se copia ninguno. Para agregar otro hay que ponerlo tambien en en_vivo_web.cpp.
local JUEGOS = {
    { id = "zombie", nombre = "Zombie Town", genero = "Disparos", autor = "Aditya Bawankule" },
    { id = "hexgl", nombre = "HexGL", genero = "Carreras", autor = "BKcore" },
    { id = "slow", nombre = "Slow Roads", genero = "Conducir", autor = "Topograph" },
    { id = "poly", nombre = "PolyTrack", genero = "Carreras", autor = "Kodub" },
    { id = "bruno", nombre = "Bruno's World", genero = "Explorar en auto", autor = "Bruno Simon" },
    { id = "q1k3", nombre = "Q1K3", genero = "Disparos", autor = "PhobosLab" },
    { id = "krunker", nombre = "Krunker", genero = "Disparos en linea", autor = "Yendis" },
}

-- 8f. SISTEMA DE LA PC -------------------------------------------------------
-- OS.armar prepara una lista de cosas para dibujar y botones; la pantalla solo la pinta.
local FONDOS = { "Bahia de noche", "Dunas", "Oceano profundo", "Grafito" }
local FILTROS = { { "Sin filtro" }, { "Calido", 1, 0.6, 0.2, 0.10 }, { "Frio", 0.2, 0.5, 1, 0.10 }, { "Noche", 0.05, 0.1, 0.3, 0.28 }, { "Cine", 0, 0, 0, 0 } }
local TITULOS = { "Primer directo, no se rian", "Probando el setup nuevo", "Hoy se rompe el record", "Charlando con el chat", "Camino a ser socio de TUICH", "Noche tranquila en Vice City" }
local APPS = {
    { "web:google", "Internet", "web" }, { "web:youtube", "YouTube", "youtube" }, { "web:spotify", "Spotify", "spotify" },
    { "tuich", "TUICH", "tuich" }, { "camara", "Camara", "camara" }, { "juegos", "JoySystem", "juegos" },
    { "sahara", "Sahara", "sahara" }, { "mipc", "Informacion del sistema", "mipc" }, { "ajustes", "Configuracion", "ajustes" } }
local APP = {}
for _, a in ipairs(APPS) do APP[a[1]] = a end
for _, g in ipairs(JUEGOS) do APP["web:" .. g.id] = { "web:" .. g.id, g.nombre, "juegos", true } end
local function es_juego(app) return APP[app] ~= nil and APP[app][4] == true end
local AZUL, GRIS = { 0.0, 0.42, 0.80 }, { 0.20, 0.20, 0.21 }

local function c(x, y, w, h, r, g, b, a, redondo) table.insert(OS.lista, { 1, x, y, w, h, r, g, b, a or 1, redondo or 0 }) end
local function t(x, y, texto, tam, r, g, b, a, grosor, lado) table.insert(OS.lista, { 2, x, y, texto, tam, r or 1, g or 1, b or 1, a or 1, grosor or 0, lado or 0 }) end
local function img(nombre, x, y, w, h) table.insert(OS.lista, { 3, "en_vivo_img/" .. nombre .. ".png", x, y, w, h }) end
local function boton(x, y, w, h, texto, accion, color, tam)
    table.insert(OS.botones, { x = x, y = y, w = w, h = h, accion = accion })
    if texto then
        local k = color or GRIS
        c(x, y, w, h, k[1], k[2], k[3], 1, 5)
        t(x + w / 2, y + h / 2 - (tam or 16) * 0.62, texto, tam or 16, 1, 1, 1, 1, 1, 1)
    end
end
function OS.icono(x, y, w, h, nombre, pista, accion, color)
    if color then c(x, y, w, h, color[1], color[2], color[3], 1, 6) end
    local l = math.min(w, h) - 18
    img("u_" .. nombre, x + (w - l) / 2, y + (h - l) / 2, l, l)
    table.insert(OS.botones, { x = x, y = y, w = w, h = h, accion = accion, pista = pista })
end
function OS.volver()
    if OS.app == "escritorio" then OS.apagar(true)
    else OS.ir(OS.app == "canal" and "explorar" or es_juego(OS.app) and "juegos" or "escritorio") end
end
local function decir_nota(texto) OS.nota, OS.nota_hasta = texto, A.reloj + 4 end

function OS.ir(app)
    if OS.app:sub(1, 4) == "web:" then OS.mandar({ cmd = "ocultar" }) end
    if OS.app == "canal" then V.cerrar() end
    OS.inicio = false
    if app == "apagar" then OS.apagar(true); return end
    OS.app, OS.rehacer, OS.web_error, OS.hueco = app, true, nil, nil
    if app:sub(1, 4) == "web:" and OS.web_listo then
        OS.web_pide = A.reloj
        OS.musica = not es_juego(app)
        OS.enviado = nil
        -- En directo, a la derecha del juego van tu camara y el chat.
        OS.lado = es_juego(app) and en_vivo and 400 or 0
        OS.mandar({ cmd = "hola" }) -- trae la fecha de hoy
        OS.mandar({ cmd = "abrir", app = app:sub(5), x = 0, y = 40 / 1080, w = 1 - OS.lado / OS.W, h = 986 / 1080 })
    end
end

function OS.encender()
    if OS.abierto or OS.pendiente or not G.lugar then return end
    if distancia_setup() > AJUSTES.distancia_uso + 0.5 then avisar("Acercate a tu setup"); return end
    menu.abierto = false
    OS.pendiente = A.reloj + 9 -- si no logra sentarse, enciende igual
    if not A.sentado then sentarse() end
end

function OS.apagar(levantar)
    if not OS.abierto and not OS.pendiente then return end
    OS.pendiente, OS.acercando = nil, nil
    if OS.abierto then
        OS.mandar({ cmd = "ocultar" })
        OS.mandar({ cmd = "os", v = 0 })
    end
    V.cerrar()
    OS.abierto, OS.app, OS.lista, OS.botones, OS.hueco, OS.inicio = false, "escritorio", {}, {}, nil, false
    CAM.quitar(levantar and not CAM.lejos and 400 or 0)
    CAM.lejos = false
    if levantar then levantarse() end
    A.no_accion = A.reloj + 0.3
end

-- Ventana maximizada. Si hay hueco, por ahi se ve el juego (la camara).
function OS.marco(titulo, icono, hueco)
    local W = OS.W
    OS.hueco = hueco
    if hueco then
        local x, y, w, h = hueco.x, hueco.y, hueco.w, hueco.h
        c(0, 0, W, y, 0.11, 0.11, 0.115)
        c(0, y + h, W, 1080 - y - h, 0.11, 0.11, 0.115)
        c(0, y, x, h, 0.11, 0.11, 0.115)
        c(x + w, y, W - x - w, h, 0.11, 0.11, 0.115)
    else
        c(0, 0, W, 1080, 0.11, 0.11, 0.115)
    end
    c(0, 0, W, 40, 0.15, 0.15, 0.16)
    OS.icono(4, 0, 44, 40, "atras", "Volver", OS.volver)
    img("ic_" .. icono, 58, 10, 20, 20)
    t(88, 11, titulo, 15, 0.92, 0.92, 0.93)
    local web = OS.app:sub(1, 4) == "web:"
    t(W - 160, 12, es_juego(OS.app) and web and "Inicio, o mantener Circulo: salir del juego" or (web and "Inicio o Circulo: volver al escritorio" or "Borrar o Circulo: volver"),
        13, 0.62, 0.62, 0.66, 1, 0, 2)
    OS.icono(W - 144, 0, 48, 40, "min", "Ir al escritorio", function() OS.ir("escritorio") end)
    OS.icono(W - 96, 0, 48, 40, "max", nil, function() end)
    OS.icono(W - 48, 0, 48, 40, "cerrar", "Cerrar", function() OS.ir(es_juego(OS.app) and "juegos" or "escritorio") end, { 0.77, 0.17, 0.11 })
end

function OS.barra()
    local W, y = OS.W, 1026
    c(0, y, W, 54, 0.085, 0.09, 0.105)
    c(0, y, W, 1, 0.2, 0.2, 0.22)
    local fijos = { "web:google", "web:youtube", "web:spotify", "tuich", "camara", "juegos", "sahara", "ajustes" }
    local x = W / 2 - (#fijos + 1) * 26
    if OS.inicio then c(x, y + 5, 46, 44, 0.2, 0.21, 0.23, 1, 5) end
    img("ic_inicio", x + 9, y + 13, 28, 28)
    boton(x, y + 5, 46, 44, nil, function() OS.inicio = not OS.inicio end)
    for i, id in ipairs(fijos) do
        local xx = x + i * 52
        local si = OS.app == id or (id == "juegos" and es_juego(OS.app)) or (id == "tuich" and (OS.app == "canal" or OS.app == "explorar"))
        if si then
            c(xx, y + 5, 46, 44, 0.2, 0.21, 0.23, 1, 5)
            c(xx + 14, y + 47, 18, 3, 0.35, 0.68, 1, 1, 1)
        elseif id == "web:spotify" and OS.musica then c(xx + 20, y + 47, 6, 3, 0.55, 0.55, 0.58, 1, 1) end
        img("ic_" .. APP[id][3], xx + 9, y + 13, 28, 28)
        boton(xx, y + 5, 46, 44, nil, function() OS.ir(si and OS.app == id and "escritorio" or id) end)
    end
    -- Derecha: hora, volumen, idioma y directo
    t(W - 20, y + 8, OS.hora or "", 14, 0.95, 0.95, 0.96, 1, 0, 2)
    t(W - 20, y + 29, OS.fecha or "", 14, 0.95, 0.95, 0.96, 1, 0, 2)
    t(W - 130, y + 18, OS.silencio and "Sin sonido" or string.format("Vol. %d%%", math.floor(OS.web_volumen * 100 + 0.5)), 14, 0.85, 0.85, 0.87, 1, 0, 2)
    boton(W - 215, y + 5, 90, 44, nil, function() OS.silencio = not OS.silencio end)
    t(W - 236, y + 18, G.idioma == 2 and "ESP" or "ENG", 14, 0.85, 0.85, 0.87, 1, 0, 2)
    boton(W - 278, y + 5, 52, 44, nil, OS.cambiar_idioma)
    OS.icono(W - 334, y + 5, 44, 44, "apagar", "Apagar y levantarte", function() OS.ir("apagar") end)
    OS.guia.barra(y)
    if en_vivo then
        c(W - 474, y + 21, 10, 10, 0.92, 0.2, 0.22, 1, 5)
        t(W - 456, y + 18, "EN VIVO  " .. espectadores, 14, 1, 1, 1, 1, 1)
        boton(W - 484, y + 5, 140, 44, nil, function() OS.ir("tuich") end)
    end
    if OS.inicio then
        local ix, iy = W / 2 - 330, 430
        table.insert(OS.botones, { x = 0, y = 0, w = W, h = y, accion = function() OS.inicio = false end })
        c(ix, iy, 660, 582, 0.14, 0.14, 0.155, 1, 10)
        t(ix + 34, iy + 26, "Aplicaciones", 17, 1, 1, 1, 1, 2)
        table.insert(OS.botones, { x = ix, y = iy, w = 660, h = 582, accion = function() end })
        for i, a in ipairs(APPS) do
            local xx, yy = ix + 34 + ((i - 1) % 4) * 150, iy + 72 + math.floor((i - 1) / 4) * 134
            img("ic_" .. a[3], xx + 46, yy + 16, 50, 50)
            t(xx + 71, yy + 80, a[3] == "mipc" and "Mi PC" or a[2], 14, 0.94, 0.94, 0.95, 1, 0, 1)
            boton(xx, yy, 142, 122, nil, function() OS.ir(a[1]) end)
        end
        c(ix, iy + 508, 660, 74, 0.115, 0.115, 0.13, 1, 10)
        c(ix + 34, iy + 526, 38, 38, 0.3, 0.45, 0.65, 1, 19)
        t(ix + 53, iy + 535, "S", 16, 1, 1, 1, 1, 2, 1)
        t(ix + 86, iy + 536, "Streamer", 15)
        OS.icono(ix + 484, iy + 526, 38, 38, "apagar", nil, function() OS.ir("apagar") end, { 0.77, 0.17, 0.11 })
        boton(ix + 528, iy + 526, 102, 38, "Apagar", function() OS.ir("apagar") end)
    end
end

function OS.cambiar_idioma()
    G.idioma = G.idioma == 2 and 1 or 2
    A.sucio = true
end

local P = {} -- una funcion por aplicacion

function P.escritorio()
    OS.hueco = nil
    table.insert(OS.lista, { 3, "en_vivo_img/fondo" .. limitar(numero(G.fondo, 1), 1, #FONDOS) .. ".png", 0, 0, OS.W, 1080 })
    for i, a in ipairs(APPS) do
        local x, y = 16 + math.floor((i - 1) / 7) * 108, 18 + ((i - 1) % 7) * 118
        img("ic_" .. a[3], x + 26, y + 10, 48, 48)
        t(x + 51, y + 67, a[3] == "mipc" and "Mi PC" or a[2], 14, 0, 0, 0, 0.6, 0, 1)
        t(x + 50, y + 66, a[3] == "mipc" and "Mi PC" or a[2], 14, 1, 1, 1, 1, 0, 1)
        boton(x, y, 100, 104, nil, function() OS.ir(a[1]) end)
    end
    -- Salida siempre a la vista
    local x, y = 16 + 108, 18 + 3 * 118
    c(x + 26, y + 10, 48, 48, 0.77, 0.17, 0.11, 1, 11)
    img("u_salir", x + 36, y + 20, 28, 28)
    t(x + 51, y + 67, "Salir de la PC", 14, 0, 0, 0, 0.6, 0, 1)
    t(x + 50, y + 66, "Salir de la PC", 14, 1, 1, 1, 1, 0, 1)
    boton(x, y, 100, 104, nil, function() OS.apagar(true) end)
end

function P.web()
    local W, a = OS.W, APP[OS.app]
    local lado = es_juego(OS.app) and OS.lado or 0
    local hueco = lado > 0 and en_vivo and { x = W - lado + 10, y = 50, w = lado - 20, h = 240 } or nil
    OS.marco(a[2], a[3], hueco)
    if hueco then
        t(W - lado + 22, 60, "Tu", 13, 1, 1, 1, 0.8, 1)
        OS.chat(W - lado + 10, 300, lado - 20, 716, mensajes)
    end
    W = W - lado
    if not OS.web_listo then
        t(W / 2, 430, "Falta el complemento en-vivo-web.asi", 26, 1, 1, 1, 1, 1, 1)
        t(W / 2, 480, "Cierra el juego y vuelve a entrar para que se cargue", 17, 0.75, 0.75, 0.77, 1, 0, 1)
        return
    end
    img("ic_" .. a[3], W / 2 - 40, 380, 80, 80)
    t(W / 2, 490, OS.web_error or "Abriendo...", 20, 0.9, 0.9, 0.92, 1, 0, 1)
    if OS.web_error then boton(W / 2 - 100, 540, 200, 44, "Reintentar", function() OS.ir(OS.app) end, AZUL) end
end

function OS.nuevo_titulo()
    G.titulo = numero(G.titulo, 1) % #TITULOS + 1
    A.sucio = true
    if en_vivo and cada("titulo", 60) then A.hype = limitar(A.hype + 0.1, 0, 1) end
end

function OS.video(h)
    local f = FILTROS[OS.filtro]
    if f[2] and f[5] > 0 then c(h.x, h.y, h.w, h.h, f[2], f[3], f[4], f[5]) end
    if f[1] == "Cine" then c(h.x, h.y, h.w, h.h * 0.11, 0, 0, 0); c(h.x, h.y + h.h * 0.89, h.w, h.h * 0.11, 0, 0, 0) end
    if G.niveles.camara == 0 then for i = 0, 26 do c(h.x, h.y + i * h.h / 27, h.w, 2, 0, 0, 0, 0.12) end end
    if en_vivo then
        c(h.x + 14, h.y + 14, 84, 26, 0.88, 0.1, 0.16, 1, 4)
        t(h.x + 56, h.y + 18, "EN VIVO", 14, 1, 1, 1, 1, 2, 1)
        if A.lag > 0 then
            c(h.x, h.y, h.w, h.h, 0, 0, 0, 0.6)
            t(h.x + h.w / 2, h.y + h.h / 2 - 16, "Cargando... (lag)", 24, 1, 1, 1, 1, 1, 1)
        end
    end
    t(h.x + h.w - 14, h.y + 16, resolucion(calidad_setup()), 14, 1, 1, 1, 0.9, 1, 2)
end

function OS.chat(x, y, w, alto, lista)
    c(x, y, w, alto, 0.095, 0.095, 0.105)
    c(x, y, w, 42, 0.14, 0.14, 0.155)
    t(x + w / 2, y + 12, "CHAT DEL DIRECTO", 14, 0.85, 0.85, 0.88, 1, 1, 1)
    local cy = y + 54
    if lista == mensajes then
        if alerta then
            c(x + 10, cy, w - 20, 58, 0.33, 0.16, 0.55, 1, 5)
            t(x + 22, cy + 8, alerta.texto, 15, 1, 1, 1, 1, 2)
            t(x + 22, cy + 32, alerta.frase, 14, 0.9, 0.88, 0.95)
            cy = cy + 68
        end
        if reto then
            c(x + 10, cy, w - 20, 52, 0.2, 0.2, 0.23, 1, 5)
            t(x + 22, cy + 6, "RETO: " .. reto.texto, 14, 1, 1, 1, 1, 1)
            t(x + 22, cy + 28, dinero_texto(reto.premio) .. "     quedan " .. math.max(0, math.floor(reto.fin - A.reloj)) .. " s", 13, 0.95, 0.8, 0.4)
            cy = cy + 62
        end
        if not en_vivo then t(x + w / 2, y + alto / 2, "El chat aparece cuando estes en vivo", 15, 0.6, 0.6, 0.64, 1, 0, 1); return end
    end
    for _, m in ipairs(lista) do
        if cy > y + alto - 50 then break end
        table.insert(OS.lista, { 5, x + 16, cy, m.usuario, m.texto, 15, m.color % 6 + 1 })
        cy = cy + 46
    end
end

local MORADO = { 0.45, 0.22, 0.85 }
function OS.pestanas_tuich(activa)
    c(0, 40, OS.W, 52, 0.13, 0.13, 0.145)
    for i, p in ipairs({ { "explorar", "Explorar" }, { "tuich", "Mi canal" } }) do
        local x = 24 + (i - 1) * 140
        t(x + 65, 55, p[2], 17, 1, 1, 1, activa == p[1] and 1 or 0.65, activa == p[1] and 2 or 0, 1)
        if activa == p[1] then c(x + 15, 88, 100, 3, 0.6, 0.35, 1) end
        boton(x, 42, 130, 48, nil, function() OS.ir(p[1]) end)
    end
end

function P.tuich()
    local W = OS.W
    local w = math.min(W - 460, 1290)
    local v = { x = 24, y = 104, w = w, h = math.min(730, math.floor(w * 9 / 16)) }
    OS.marco("TUICH", "tuich", v)
    OS.pestanas_tuich("tuich")
    OS.video(v)
    local y = v.y + v.h + 12
    t(v.x, y, TITULOS[limitar(numero(G.titulo, 1), 1, #TITULOS)], 20, 1, 1, 1, 1, 2)
    local s = math.floor(A.sesion)
    local datos = en_vivo and string.format("%d viendo    %d:%02d    %s ganados    +%d seguidores", espectadores, math.floor(s / 60), s % 60, dinero_texto(A.ganado), A.nuevos)
        or string.format("Desconectado    %d seguidores    record %d viendo", G.seguidores, G.record)
    t(v.x, y + 29, datos, 15, 0.72, 0.72, 0.76)
    local by, bw = y + 60, (w - 5 * 10) / 6
    local function b(i, texto, f, k) boton(v.x + (i - 1) * (bw + 10), by, bw, 44, texto, f, k, 15) end
    b(1, en_vivo and "Terminar" or "Empezar directo", function() if en_vivo then terminar_directo("sigue sentado") else empezar_directo() end end, en_vivo and { 0.72, 0.15, 0.18 } or MORADO)
    b(2, "Cambiar titulo", OS.nuevo_titulo)
    b(3, "Jugar en directo", function() if not en_vivo then empezar_directo() end; OS.ir("juegos") end)
    b(4, "Saludar", function()
        if not en_vivo then decir_nota("Primero empieza el directo") elseif cada("saludo", 25) then reaccion("saludo", 5, 0.12); decir_nota("Saludaste al chat") else decir_nota("Acabas de saludar, espera un poco") end
    end)
    b(5, "Sorteo $200", function()
        if not en_vivo then decir_nota("Primero empieza el directo"); return end
        if A.reloj < (OS.sorteo_en or 0) then decir_nota("Espera un poco para otro sorteo"); return end
        if not cobrar(200) then decir_nota("No te alcanza"); return end
        OS.sorteo_en = A.reloj + 90
        local n = 4 + math.floor(espectadores * 0.25)
        G.seguidores, A.nuevos, A.sucio = G.seguidores + n, A.nuevos + n, true
        reaccion("sorteo", 7, 0.4)
        decir_nota("Gano " .. azar(USUARIOS) .. "!   +" .. n .. " seguidores")
    end)
    b(6, "Poner anuncio", function()
        if not en_vivo then decir_nota("Primero empieza el directo"); return end
        if A.reloj < (OS.anuncio_en or 0) then decir_nota("Aun no puedes poner otro anuncio"); return end
        if espectadores < 5 then decir_nota("Necesitas al menos 5 espectadores"); return end
        OS.anuncio_en = A.reloj + 120
        local n = math.max(5, math.floor(espectadores * 0.8))
        ganar(n)
        A.exacto = A.exacto * 0.85
        reaccion("anuncio", 4, -0.05)
        decir_nota("Anuncio: +" .. dinero_texto(n) .. ", pero se fue gente")
    end)
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(v.x + w, y + 2, OS.nota, 16, 0.98, 0.82, 0.4, 1, 1, 2) end
    OS.chat(v.x + w + 20, 104, W - w - 68, 910, mensajes)
end

function P.explorar()
    local W = OS.W
    OS.marco("TUICH", "tuich")
    OS.pestanas_tuich("explorar")
    t(30, 108, "Canales en vivo", 22, 1, 1, 1, 1, 2)
    local w = (W - 60 - 3 * 20) / 4
    for i, k in ipairs(CANALES) do
        local x, y = 30 + ((i - 1) % 4) * (w + 20), 150 + math.floor((i - 1) / 4) * 288
        local alto, vivo = 186, V.en_linea(i)
        local r, g, b = k[7][1] / 255, k[7][2] / 255, k[7][3] / 255
        img("c" .. i, x, y, w, alto)
        if vivo then
            c(x + 10, y + 10, 72, 22, 0.88, 0.1, 0.16, 1, 4)
            t(x + 46, y + 13, "EN VIVO", 12, 1, 1, 1, 1, 2, 1)
            c(x + 10, y + alto - 32, 104, 22, 0, 0, 0, 0.65, 4)
            t(x + 62, y + alto - 29, V.viendo(i) .. " viendo", 12, 1, 1, 1, 1, 0, 1)
        else
            c(x, y, w, alto, 0, 0, 0, 0.6)
            t(x + w / 2, y + alto - 40, "Desconectado", 15, 0.8, 0.8, 0.82, 1, 0, 1)
        end
        local tipo, lugar = V.tipo(i)
        local sitio = tipo == "cuarto" and "En su cuarto" or (tipo == "auto" and "En auto" or lugar[1])
        c(x + w - 132, y + 10, 122, 22, 0, 0, 0, 0.6, 4)
        t(x + w - 71, y + 13, sitio, 12, 1, 1, 1, 0.95, 1, 1)
        t(x, y + alto + 10, k[5], 16, 1, 1, 1, vivo and 1 or 0.55, 1)
        c(x, y + alto, w, 3, r, g, b)
        t(x, y + alto + 34, k[1] .. (V.seguidos[i] and "   (sigues)" or ""), 14, 0.72, 0.72, 0.76)
        t(x + w, y + alto + 34, k[4], 14, 0.72, 0.6, 1, 1, 0, 2)
        boton(x, y, w, alto + 58, nil, function()
            if not V.en_linea(i) then decir_nota("Ese canal no esta en vivo ahora"); return end
            OS.ir("canal")
            V.saludo = false
            V.abrir(i)
        end)
    end
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(W - 30, 110, OS.nota, 16, 0.98, 0.82, 0.4, 1, 1, 2) end
end

function P.canal()
    local W, i = OS.W, V.canal
    if not i then OS.ir("explorar"); P.explorar(); return end
    local k = CANALES[i]
    local w = math.min(W - 460, 1290)
    local v = { x = 24, y = 104, w = w, h = math.min(730, math.floor(w * 9 / 16)) }
    local estado = V.lista()
    OS.marco("TUICH", "tuich", v)
    OS.pestanas_tuich("canal")
    if estado ~= "ok" then
        img("c" .. i, v.x, v.y, v.w, v.h)
        c(v.x, v.y, v.w, v.h, 0.03, 0.03, 0.04, 0.78)
        t(v.x + v.w / 2, v.y + v.h / 2 - 14, estado == "fallo" and "El canal se desconecto" or "Conectando al directo...", 22, 0.85, 0.85, 0.88, 1, 0, 1)
    else
        c(v.x + 14, v.y + 14, 84, 26, 0.88, 0.1, 0.16, 1, 4)
        t(v.x + 56, v.y + 18, "EN VIVO", 14, 1, 1, 1, 1, 2, 1)
        c(v.x + 106, v.y + 14, 116, 26, 0, 0, 0, 0.6, 4)
        t(v.x + 164, v.y + 18, V.viendo(i) .. " viendo", 14, 1, 1, 1, 1, 0, 1)
        if V.frase and A.reloj < V.frase_hasta then
            c(v.x + v.w / 2 - 420, v.y + v.h - 74, 840, 44, 0, 0, 0, 0.65, 5)
            t(v.x + v.w / 2, v.y + v.h - 64, V.frase, 20, 1, 1, 1, 1, 0, 1)
        end
    end
    local y = v.y + v.h + 12
    t(v.x, y, k[5], 20, 1, 1, 1, 1, 2)
    t(v.x, y + 29, k[1], 15, 0.75, 0.6, 1, 1, 1)
    t(v.x + 170, y + 29, k[4], 15, 0.72, 0.72, 0.76)
    local tipo, lugar = V.tipo(i)
    if lugar then
        t(v.x + 330, y + 29, (tipo == "auto" and "En auto por " or "En ") .. lugar[1], 15, 0.98, 0.72, 0.4, 1, 1)
        boton(v.x + w - 190, y + 24, 190, 28, "Marcar en el mapa", function()
            N("HUD::_SET_NEW_WAYPOINT_AT_COORD", "f32,f32,f32,i32->", lugar[2], lugar[3], lugar[4], 0)
            decir_nota("Listo: sigue la ruta para conocerlo en persona")
        end, nil, 13)
    end
    local by, bw = y + 60, (w - 4 * 10) / 5
    local function b(n, texto, f, color) boton(v.x + (n - 1) * (bw + 10), by, bw, 44, texto, f, color, 15) end
    b(1, V.seguidos[i] and "Dejar de seguir" or "Seguir", function() V.seguidos[i] = not V.seguidos[i] end, not V.seguidos[i] and MORADO or nil)
    b(2, "Saludar", function()
        if estado == "ok" and cada("saludo_npc", 6) then V.comentar("Hola! Saludos desde mi setup", true); V.decir("saludo") end
    end)
    b(3, "Donar $50", function()
        if estado ~= "ok" then return end
        if not cobrar(50) then decir_nota("No te alcanza"); return end
        V.comentar("Dono $50", true)
        V.decir("gracias")
        -- Celebra tu donacion.
        if V.sitio and not V.sentada and not temporales.npc_auto and temporales.npc and temporales.npc.h then
            V.actuar("npc", temporales.npc.h, "stand_cheer", V.sitio.h, 6)
        end
        V.dinero[i] = (V.dinero[i] or 0) + 50
    end)
    b(4, "Colaborar", function()
        if estado ~= "ok" then return end
        if not en_vivo then decir_nota("Primero empieza el directo"); return end
        if (V.dinero[i] or 0) < 50 and not V.seguidos[i] then decir_nota("Siguelo o donale antes de pedirselo"); return end
        if A.reloj < (V.colabora_en or 0) then decir_nota("Espera un poco para otra colaboracion"); return end
        V.colabora_en = A.reloj + 300
        local n = 5 + math.floor(k[6] * 0.01)
        G.seguidores, A.nuevos, A.sucio = G.seguidores + n, A.nuevos + n, true
        A.exacto = A.exacto + k[6] * 0.02
        reaccion("saludo", 6, 0.35)
        V.decir("saludo")
        decir_nota("Colaboracion con " .. k[1] .. ": +" .. n .. " seguidores")
    end)
    b(5, "Siguiente canal", function()
        for n = 1, #CANALES do
            local s = (i + n - 1) % #CANALES + 1
            if V.en_linea(s) then V.saludo = false; V.abrir(s); return end
        end
    end)
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(v.x + w, y + 2, OS.nota, 16, 0.98, 0.82, 0.4, 1, 1, 2) end
    OS.chat(v.x + w + 20, 104, W - w - 68, 910, V.chat)
end

function P.camara()
    local W = OS.W
    local v = { x = 24, y = 60, w = W - 394, h = 946 }
    OS.marco("Camara", "camara", v)
    OS.video(v)
    local x, w, y = W - 346, 322, 60
    t(x, y, (CATALOGO.por_id.camara.niveles[G.niveles.camara] or { "Webcam integrada" })[1], 18, 1, 1, 1, 1, 2)
    y = y + 40
    local function b(texto, f, k) boton(x, y, w, 48, texto, f, k); y = y + 58 end
    local function par(t1, f1, t2, f2) boton(x, y, w / 2 - 5, 48, t1, f1); boton(x + w / 2 + 5, y, w / 2 - 5, 48, t2, f2); y = y + 58 end
    b("Vista: " .. VISTAS[OS.vista], function() OS.vista = OS.vista % #VISTAS + 1; OS.giro, OS.alto = 0, 0 end)
    b("Filtro: " .. FILTROS[OS.filtro][1], function() OS.filtro = OS.filtro % #FILTROS + 1 end)
    local tope = 1 + G.niveles.camara
    par("Acercar", function() if OS.zoom < tope then OS.zoom = OS.zoom + 1 else decir_nota("Una camara mejor acerca mas") end end,
        "Alejar", function() OS.zoom = math.max(-2, OS.zoom - 1) end)
    par("Izquierda", function() OS.giro = math.max(-3, OS.giro - 1) end, "Derecha", function() OS.giro = math.min(3, OS.giro + 1) end)
    par("Subir", function() OS.alto = math.min(4, OS.alto + 1) end, "Bajar", function() OS.alto = math.max(-3, OS.alto - 1) end)
    b("Centrar", function() OS.zoom, OS.giro, OS.alto = 0, 0, 0 end)
    b("Luz: " .. (G.niveles.luces > 0 and LUCES[INTER.luces][1] or "compra luces"), function() if G.niveles.luces > 0 then INTER.luces = INTER.luces % #LUCES + 1 else OS.ir("sahara"); OS.pagina = "luces" end end)
    b(en_vivo and "Ir a tu directo" or "Transmitir con esta camara", function() if not en_vivo then empezar_directo() end; OS.ir("tuich") end, AZUL)
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(x + w / 2, y + 10, OS.nota, 15, 0.98, 0.82, 0.4, 1, 0, 1) end
end

function P.juegos()
    local W = OS.W
    OS.marco("JoySystem", "juegos")
    t(60, 66, "Tus juegos", 28, 1, 1, 1, 1, 2)
    t(W - 60, 76, "Para salir de un juego: Inicio, o mantener Circulo", 15, 0.7, 0.7, 0.74, 1, 0, 2)
    local w = (W - 120 - 3 * 24) / 4
    local alto = w * 0.8
    for i, g in ipairs(JUEGOS) do
        local x, y = 60 + ((i - 1) % 4) * (w + 24), 122 + math.floor((i - 1) / 4) * (alto + 92)
        img("juego_" .. g.id, x, y, w, alto)
        t(x, y + alto + 10, g.nombre, 19, 1, 1, 1, 1, 2)
        t(x, y + alto + 38, g.genero, 14, 0.7, 0.7, 0.74)
        t(x + w, y + alto + 38, g.autor, 14, 0.7, 0.7, 0.74, 1, 0, 2)
        boton(x, y, w, alto + 64, nil, function() OS.ir("web:" .. g.id) end)
    end
end

OS.ventaja = { mesa = "Mas espacio para todo tu equipo", silla = "Comodidad para directos largos", monitor = "Mira el juego y el chat a la vez",
    perifericos = "Control preciso al jugar", camara = "Imagen mas nitida y mas zoom", microfono = "Que el chat te escuche claro",
    luces = "Mejor luz y color para tu cuarto", altavoces = "La musica suena mas fuerte y mas lejos" }
local NARANJA = { 0.86, 0.48, 0.08 }

-- Tarjeta de un producto: foto grande, nombre, una linea y el boton.
function OS.producto(x, y, w, foto, imagen, nombre, linea, texto, accion, estado)
    c(x, y, w, foto + 136, 0.15, 0.15, 0.16, 1, 8)
    if imagen:sub(1, 2) ~= "p_" then c(x, y, w, foto, 0.075, 0.08, 0.11, 1, 8)
    elseif imagen == "p_luces3" then table.insert(OS.lista, { 4, x, y, w, foto, 0.227, 0.196, 0.329, 0.094, 0.078, 0.149 })
    else table.insert(OS.lista, { 4, x, y, w, foto, 0.98, 0.98, 0.988, 0.839, 0.851, 0.878 }) end
    local iw = foto * (imagen:sub(1, 2) == "p_" and 480 / 360 or 360 / 220)
    if iw > w then iw = w end
    img(imagen, x + (w - iw) / 2, y, iw, imagen:sub(1, 2) == "p_" and iw * 0.75 or iw * 220 / 360)
    if estado then
        local bien = estado == "Comprado" or estado == "Instalado"
        c(x + 10, y + 10, 104, 24, bien and 0.13 or 0.86, bien and 0.5 or 0.48, bien and 0.28 or 0.08, 1, 4)
        t(x + 62, y + 14, estado, 12, 1, 1, 1, 1, 2, 1)
    end
    t(x + 16, y + foto + 12, nombre, 17, 1, 1, 1, 1, 2)
    t(x + 16, y + foto + 40, linea, 13, 0.72, 0.72, 0.76)
    boton(x + 14, y + foto + 78, w - 28, 44, texto, accion, texto:sub(1, 5) == "Pedir" and NARANJA or nil)
end

-- Lo proximo que puedes comprar de cada cosa, de lo mas barato a lo mas caro.
function OS.recomendados()
    local l = {}
    for _, e in ipairs(CATALOGO) do
        local n = G.niveles[e.id] + 1
        if e.niveles[n] then
            table.insert(l, { "p_" .. e.id .. n, e.niveles[n][1], OS.ventaja[e.id], e.niveles[n][2], pedido_en_camino(e.id), function() comprar_mueble(e) end })
        end
    end
    for _, e in ipairs(COMPONENTES) do
        for _, m in ipairs(e.modelos) do
            if m[3] == G.pc[e.id] + 1 then
                table.insert(l, { m[1], m[2], "Menos lag en tus directos", m[4], pedido_en_camino(e.id), function() comprar_componente(e, m) end })
                break
            end
        end
    end
    table.sort(l, function(a, b) return a[4] < b[4] end)
    return l
end

function P.sahara()
    local W = OS.W
    OS.marco("Sahara", "sahara")
    c(0, 40, W, 60, 0.075, 0.1, 0.135)
    c(0, 98, W, 2, 1, 0.8, 0.04)
    img("sahara_logo", 26, 48, 44 * 334 / 96, 44)
    t(200, 62, "Todo llega a tu puerta", 15, 0.75, 0.78, 0.82)
    t(W - 30, 60, A.saldo and dinero_texto(A.saldo) or "", 19, 0.5, 0.95, 0.6, 1, 2, 2)
    if #G.pedidos > 0 then
        c(W - 380, 54, 200, 32, NARANJA[1], NARANJA[2], NARANJA[3], 1, 16)
        t(W - 280, 61, "En camino: " .. #G.pedidos, 14, 1, 1, 1, 1, 2, 1)
    end
    local y = 112
    local function pestana(id, nombre, foto)
        local si = OS.pagina == id
        if si then c(20, y, 280, 46, 0.2, 0.2, 0.215, 1, 5); c(20, y + 12, 3, 22, NARANJA[1], NARANJA[2], NARANJA[3], 1, 1) end
        if foto then img(foto, 32, y + 6, 46, 34) end
        t(90, y + 13, nombre, 16, 1, 1, 1, si and 1 or 0.78, si and 1 or 0)
        boton(20, y, 280, 46, nil, function() OS.pagina = id end)
        y = y + 52
    end
    pestana("inicio", "Destacados", "ic_sahara")
    for _, e in ipairs(CATALOGO) do pestana(e.id, e.nombre, "p_" .. e.id .. math.max(1, G.niveles[e.id])) end
    y = y + 14
    for _, e in ipairs(COMPONENTES) do pestana(e.id, e.nombre, G.modelos[e.id]) end
    local x0 = 330
    local ancho = W - x0 - 30
    if OS.pagina == "inicio" then
        table.insert(OS.lista, { 4, x0, 112, ancho, 176, 0.10, 0.14, 0.20, 0.32, 0.17, 0.05 })
        t(x0 + 36, 136, "Mejora tu setup", 32, 1, 1, 1, 1, 2)
        t(x0 + 36, 186, "Pides aqui, llega una caja a tu casa, la abres y lo instalas", 17, 0.9, 0.9, 0.93)
        t(x0 + 36, 220, "Calidad del setup  " .. math.floor(calidad_setup()) .. "/100", 15, 1, 0.8, 0.3, 1, 2)
        c(x0 + 36, 250, 420, 8, 0.05, 0.06, 0.09, 1, 4)
        c(x0 + 36, 250, math.max(8, 4.2 * calidad_setup()), 8, 1, 0.8, 0.04, 1, 4)
        img("sahara_caja", W - 290, 120, 174, 160)
        t(x0, 304, "Recomendado para ti", 20, 1, 1, 1, 1, 2)
        local l = OS.recomendados()
        if #l == 0 then t(x0, 360, "Ya tienes lo mejor de todo", 20, 0.8, 0.8, 0.84) end
        local w = (ancho - 60) / 4
        for i = 1, math.min(8, #l) do
            local p = l[i]
            OS.producto(x0 + ((i - 1) % 4) * (w + 20), 340 + math.floor((i - 1) / 4) * 344, w, 196, p[1], p[2], p[3],
                p[5] and "En camino" or "Pedir  " .. dinero_texto(p[4]), p[6], p[5] and "En camino" or nil)
        end
        return
    end
    local mueble = CATALOGO.por_id[OS.pagina]
    if mueble then
        t(x0, 112, mueble.nombre, 26, 1, 1, 1, 1, 2)
        t(x0, 150, OS.ventaja[mueble.id], 16, 0.75, 0.75, 0.8)
        local w = (ancho - 60) / 4
        local viene, tiene = pedido_en_camino(mueble.id), G.niveles[mueble.id]
        for i, n in ipairs(mueble.niveles) do
            local pide = tiene < i and viene and viene.nivel == i
            local texto, linea = "Pedir  " .. dinero_texto(n[2]), "Entrega de Sahara incluida"
            if tiene == i then texto, linea = "Lo estas usando", "Ya es tuyo"
            elseif tiene > i then texto, linea = "Comprado", "Ya tienes uno mejor"
            elseif pide then texto, linea = "En camino", "Espera cerca de tu setup"
            elseif tiene + 1 < i then texto, linea = dinero_texto(n[2]), "Compra antes el nivel anterior" end
            local px = x0 + (i - 1) * (w + 20)
            OS.producto(px, 190, w, math.floor(w * 0.75), "p_" .. mueble.id .. i, n[1], linea, texto,
                function() if G.niveles[mueble.id] + 1 == i then comprar_mueble(mueble) end end,
                tiene >= i and "Comprado" or (pide and "En camino") or nil)
            if tiene + 1 < i then c(px, 190, w, math.floor(w * 0.75), 0.08, 0.08, 0.09, 0.55) end
        end
        local yy = 190 + math.floor(w * 0.75) + 160
        c(x0, yy, ancho, 92, 0.15, 0.15, 0.16, 1, 8)
        img("sahara_caja", x0 + 20, yy + 8, 82, 76)
        t(x0 + 122, yy + 20, "Como funciona", 17, 1, 1, 1, 1, 2)
        t(x0 + 122, yy + 50, "Pides aqui, llega una caja a tu casa, la abres y lo instalas", 15, 0.75, 0.75, 0.8)
        return
    end
    local cw = (ancho - 40) / 3
    for _, e in ipairs(COMPONENTES) do
        if e.id == OS.pagina then
            for i, m in ipairs(e.modelos) do
                local x, yy = x0 + ((i - 1) % 3) * (cw + 20), 112 + math.floor((i - 1) / 3) * 304
                local puesto, viene = G.modelos[e.id] == m[1], pedido_en_camino(e.id)
                local pide = viene and viene.modelo == m[1]
                local texto = puesto and "Lo estas usando" or (pide and "En camino") or (m[3] < G.pc[e.id] and "El tuyo es mejor") or ("Pedir  " .. dinero_texto(m[4]))
                OS.producto(x, yy, cw, 160, m[1], m[2], "Rendimiento", texto, function() comprar_componente(e, m) end, puesto and "Instalado" or (pide and "En camino") or nil)
                for k = 1, NIVEL_MAX_PC do
                    local si = k <= m[3]
                    c(x + 130 + (k - 1) * 44, yy + 206, 40, 6, si and NARANJA[1] or 0.27, si and NARANJA[2] or 0.27, si and NARANJA[3] or 0.28, 1, 2)
                end
            end
        end
    end
end

function P.mipc()
    local W = OS.W
    OS.marco("Informacion del sistema", "mipc")
    local x, y = W / 2 - 620, 80
    t(x, y, "Informacion del sistema", 26, 1, 1, 1, 1, 2)
    y = y + 56
    for i, e in ipairs(COMPONENTES) do
        local puesto = e.modelos[1]
        for _, m in ipairs(e.modelos) do if m[1] == G.modelos[e.id] then puesto = m end end
        local yy = y + (i - 1) * 104
        c(x, yy, 1240, 96, 0.15, 0.15, 0.16, 1, 6)
        img(puesto[1], x + 14, yy + 9, 128, 78)
        t(x + 170, yy + 22, e.nombre, 14, 0.7, 0.7, 0.74)
        t(x + 170, yy + 46, puesto[2], 19, 1, 1, 1, 1, 1)
        boton(x + 1080, yy + 27, 140, 42, "Mejorar", function() OS.pagina = e.id; OS.ir("sahara") end)
    end
    y = y + 436
    local q = math.floor(calidad_setup())
    c(x, y, 1240, 230, 0.15, 0.15, 0.16, 1, 6)
    t(x + 26, y + 20, "Calidad del setup  " .. q .. "/100   (" .. resolucion(q) .. ")", 19, 1, 1, 1, 1, 1)
    c(x + 26, y + 58, 1188, 6, 0.27, 0.27, 0.28, 1, 3)
    c(x + 26, y + 58, math.max(6, 11.88 * q), 6, 0.35, 0.68, 1, 1, 3)
    t(x + 26, y + 86, string.format("Seguidores %d      Directos %d      Record %d viendo      Retos %d      Ganado %s", G.seguidores, G.directos, G.record, G.retos, dinero_texto(G.ganado)), 16, 0.85, 0.85, 0.88)
    t(x + 26, y + 130, (A.pc_limpia or 0) > A.reloj and "PC limpia: menos lag" or "La PC tiene polvo: levantate y limpia la torre", 15, 0.7, 0.7, 0.74)
    t(x + 26, y + 162, (A.mesa_limpia or 0) > A.reloj and "Mesa ordenada: mejor imagen" or "La mesa esta desordenada: puedes ordenarla", 15, 0.7, 0.7, 0.74)
end

function P.ajustes()
    local W = OS.W
    OS.marco("Configuracion", "ajustes")
    local x, y = W / 2 - 450, 80
    t(x, y, "Configuracion", 26, 1, 1, 1, 1, 2)
    y = y + 56
    local function fila(nombre, valor, b1, f1, b2, f2)
        c(x, y, 900, 82, 0.15, 0.15, 0.16, 1, 6)
        t(x + 26, y + 16, nombre, 17, 1, 1, 1, 1, 1)
        t(x + 26, y + 45, valor, 14, 0.7, 0.7, 0.74)
        boton(x + 560, y + 20, 150, 42, b1, f1)
        if b2 then boton(x + 724, y + 20, 150, 42, b2, f2) end
        y = y + 90
    end
    local n = limitar(numero(G.fondo, 1), 1, #FONDOS)
    fila("Idioma", G.idioma == 2 and "Espanol" or "English", "Cambiar", OS.cambiar_idioma)
    fila("Fondo de pantalla", FONDOS[n], "Cambiar", function() G.fondo = n % #FONDOS + 1; A.sucio = true end)
    fila("Volumen", math.floor(OS.web_volumen * 100 + 0.5) .. "%", "Bajar", function() OS.web_volumen = limitar(OS.web_volumen - 0.1, 0, 1) end,
        "Subir", function() OS.web_volumen = limitar(OS.web_volumen + 0.1, 0, 1) end)
    fila("Altavoces", OS.silencio and "En silencio" or ((CATALOGO.por_id.altavoces.niveles[G.niveles.altavoces] or { "Los del monitor" })[1]), OS.silencio and "Activar" or "Silenciar",
        function() OS.silencio = not OS.silencio end)
    fila("Navegador", OS.web_listo and "Tus cuentas quedan guardadas en esta computadora" or "Falta el complemento", "Cerrar todo", function() OS.mandar({ cmd = "cerrar" }); OS.musica = false end)
    fila("Apagar la PC", "Te levantas de la silla", "Apagar", function() OS.apagar(true) end)
end

-- 8g. GUIA -------------------------------------------------------------------
-- Misiones cortas para el primer directo. Salen abajo en la pantalla y en la barra de la PC.
OS.guia = { premio = 50, final = 500 }
function OS.guia.mejoras()
    local n = 0
    for _, e in ipairs(CATALOGO) do n = n + G.niveles[e.id] - (e.incluido and 1 or 0) end
    for _, e in ipairs(COMPONENTES) do n = n + G.pc[e.id] - 1 end
    return n
end
-- { titulo, que hacer, cuando esta hecho, aplicacion que ayuda }
OS.guia.pasos = {
    { "Compra y coloca tu setup", "Abre el menu con Inicio, o L1 + cruceta abajo, dentro de una casa", function() return G.lugar ~= nil end },
    { "Enciende tu PC", "Mira tu monitor de cerca y pulsa G o Cuadrado", function() return OS.abierto end },
    { "Empieza tu primer directo", "En la PC abre TUICH y pulsa Empezar directo", function() return en_vivo end, "tuich" },
    { "Aguanta 1 minuto en vivo", "Saluda al chat, juega o cambia el titulo para que llegue gente", function() return en_vivo and A.sesion >= 60 end, "tuich" },
    { "Mira a otro streamer", "En TUICH entra a Explorar y elige un canal", function() return V.canal ~= nil and V.lista() == "ok" end, "explorar" },
    { "Pide tu primera mejora", "Abre Sahara en la PC y elige un producto", function() return #G.pedidos > 0 or #OS.recomendados() == 0 end, "sahara" },
    { "Recibe e instala tu pedido", "Levantate y espera la caja: abrela e instala con G o Cuadrado", function() return #G.pedidos == 0 end },
    { "Saluda a un streamer en persona", "Sal a la calle, busca su cartel EN VIVO y pulsa G o Cuadrado", function() return OS.guia.saludo == true end },
}
function OS.guia.atender()
    local g = OS.guia
    g.ver = nil
    if G.sin_guia == 1 then return end
    local n = math.max(1, math.floor(numero(G.guia, 1)))
    if g.hecho and A.reloj < g.hecho.hasta then g.ver = g.hecho; return end
    local p = g.pasos[n]
    if not p then return end
    if g.n ~= n then g.n, g.desde = n, A.reloj end
    if n == 8 and A.reloj - g.desde < 0.5 then g.saludo = nil end
    if cada("guia", 0.25) and p[3]() then
        G.guia, A.sucio = n + 1, true
        -- Lo que ya estaba hecho se salta sin premio.
        if A.reloj - g.desde > 1.5 then
            local premio = g.pasos[n + 1] and g.premio or g.final
            ganar(premio)
            A.saldo = mover_dinero(0)
            g.hecho = { hecho = true, titulo = g.pasos[n + 1] and p[1] or "Ya eres streamer!", detalle = "Completado  +" .. dinero_texto(premio), hasta = A.reloj + 4 }
        end
        OS.rehacer = true
        return
    end
    g.ver = { n = n, titulo = p[1], detalle = p[2], app = p[4], avance = n == 4 and en_vivo and limitar(A.sesion / 60, 0, 1) or nil }
end
-- En la PC la guia va a la izquierda de la barra de tareas.
function OS.guia.barra(y)
    local v = OS.guia.ver
    if not v then return end
    local w = OS.W / 2 - 9 * 26 - 40
    if w < 420 then return end
    c(8, y + 5, w, 44, v.hecho and 0.10 or 0.20, v.hecho and 0.36 or 0.12, v.hecho and 0.2 or 0.32, 1, 6)
    c(8, y + 5, 4, 44, v.hecho and 0.3 or 1, v.hecho and 0.9 or 0.35, v.hecho and 0.5 or 0.58, 1, 2)
    img(v.hecho and "u_listo" or "u_mision", 20, y + 13, 28, 28)
    t(58, y + 9, (v.n and v.n .. "/" .. #OS.guia.pasos .. "   " or "") .. v.titulo, 14, 1, 1, 1, 1, 2)
    t(58, y + 29, v.detalle, 13, 0.86, 0.84, 0.92)
    if v.avance then c(8, y + 47, w * v.avance, 3, 1, 0.35, 0.58, 1, 1) end
    if v.app then boton(8, y + 5, w, 44, nil, function() OS.ir(v.app) end) end
end

function OS.armar()
    OS.lista, OS.botones = {}, {}
    -- Hora y fecha de Vice City
    local h, m = N("CLOCK::GET_CLOCK_HOURS", "->i32"), N("CLOCK::GET_CLOCK_MINUTES", "->i32")
    if type(h) == "number" and type(m) == "number" then OS.hora = string.format("%02d:%02d", h, m) end
    local d, mes, a = N("CLOCK::GET_CLOCK_DAY_OF_MONTH", "->i32"), N("CLOCK::GET_CLOCK_MONTH", "->i32"), N("CLOCK::GET_CLOCK_YEAR", "->i32")
    mes = numero(mes, 0) + 1
    -- El reloj del juego a veces dice 1970: entonces se usa la fecha real de tu computadora.
    if OS.hoy then a, mes, d = OS.hoy:match("^(%d+)-(%d+)-(%d+)")
    elseif numero(a, 0) < 2000 then
        local ok, texto = pcall(function() return os.date("%Y-%m-%d") end)
        a, mes, d = nil, nil, nil
        if ok and type(texto) == "string" then a, mes, d = texto:match("^(%d+)-(%d+)-(%d+)") end
    end
    d, mes, a = tonumber(d), tonumber(mes), tonumber(a)
    OS.fecha = ""
    if d and mes and a then
        OS.fecha = G.idioma == 2 and string.format("%d/%d/%d", d, mes, a) or string.format("%d/%d/%d", mes, d, a)
    end
    P[OS.app:sub(1, 4) == "web:" and "web" or OS.app]()
    OS.barra()
    OS.rehacer, OS.proximo = false, A.reloj + 0.15
end

-- Salta al boton mas cercano en la direccion de la cruceta.
function OS.saltar(dx, dy)
    local mejor, nota = nil, 1e9
    for _, b in ipairs(OS.botones) do
        local x, y = b.x + b.w / 2 - OS.cx, b.y + b.h / 2 - OS.cy
        local avance, lado = x * dx + y * dy, math.abs(x * dy) + math.abs(y * dx)
        if avance > 12 and avance + lado * 2.2 < nota then mejor, nota = b, avance + lado * 2.2 end
    end
    if mejor then OS.cx, OS.cy = mejor.x + mejor.w / 2, mejor.y + mejor.h / 2 end
end

function OS.bajo_cursor()
    for i = #OS.botones, 1, -1 do
        local b = OS.botones[i]
        if OS.cx >= b.x and OS.cx <= b.x + b.w and OS.cy >= b.y and OS.cy <= b.y + b.h then return b end
    end
    return nil
end

local QUIETO = {}
for _, nombre in ipairs({ "INPUT_MOVE_LR", "INPUT_MOVE_UD", "INPUT_MOVE_UP_ONLY", "INPUT_MOVE_DOWN_ONLY", "INPUT_MOVE_LEFT_ONLY", "INPUT_MOVE_RIGHT_ONLY",
    "INPUT_LOOK_LR", "INPUT_LOOK_UD", "INPUT_NEXT_CAMERA", "INPUT_ATTACK2", "INPUT_CHARACTER_WHEEL", "INPUT_MAP" }) do
    table.insert(QUIETO, vise.joaat(nombre))
end

-- Se llama en cada momento mientras la PC esta encendida o encendiendose.
function OS.atender(dt)
    if OS.pendiente then
        if menu.abierto or modo or A.muerto_ahora or distancia_setup() > 5 then OS.pendiente, OS.acercando = nil, nil; CAM.quitar(0); return end
        bloquear_botones()
        if A.sentado or not asiento or A.reloj > OS.pendiente then
            if A.sentado and A.reloj < (A.sentado_desde or 0) + 2.6 and A.reloj < OS.pendiente then return end
            if not OS.acercando then
                OS.acercando = A.reloj + 1.3
                A.saldo = mover_dinero(0)
            end
            -- La vista se acerca al monitor antes de encender.
            local y, z = CAM.monitor()
            local x0, y0, z0 = CAM.del_setup(0, y - 0.55, z)
            local tx, ty, tz = CAM.del_setup(0, y, z)
            CAM.mirar(x0, y0, z0, tx, ty, tz, 45, nil, 900)
            if A.reloj > OS.acercando then
                OS.pendiente, OS.acercando = nil, nil
                OS.abierto, OS.nace, OS.cx, OS.cy = true, A.reloj, OS.W / 2, 540
                OS.ir("escritorio")
                OS.mandar({ cmd = "os", v = 1 })
                OS.mandar({ cmd = "hola" })
            end
        end
        return
    end
    if not OS.abierto then return end
    if A.muerto_ahora or A.en_auto_ahora or not G.lugar or distancia_setup() > 5 then OS.apagar(false); return end
    bloquear_botones()
    for _, k in ipairs(QUIETO) do N("PAD::DISABLE_CONTROL_ACTION", "i32,u32,b->", 0, k, true) end
    if A.reloj < OS.nace + 2.6 then OS.raton = nil; return end -- pantalla de arranque
    if vise.input.just_pressed(AJUSTES.tecla_menu) then
        if OS.app ~= "escritorio" then OS.ir(es_juego(OS.app) and "juegos" or "escritorio") else OS.apagar(true); return end
    end
    local web = OS.app:sub(1, 4) == "web:" and OS.web_visible
    local ex, ey = vise.input.pad_axis("LX"), vise.input.pad_axis("LY")
    if web and es_juego(OS.app) then
        -- El juego lee el mando por su cuenta. Con L1 apretado, el mando mueve el raton para tocar sus menus.
        if vise.input.pad_is_down("L1") then
            if math.abs(ex) + math.abs(ey) > 0.08 then OS.mandar({ cmd = "mover", x = ex * math.abs(ex) * 1300 * dt, y = -ey * math.abs(ey) * 1300 * dt }) end
            if vise.input.pad_just_pressed("CROSS") then OS.mandar({ cmd = "clic" }) end
        end
        OS.salir = vise.input.pad_is_down("CIRCLE") and (OS.salir or 0) + dt or 0
        if OS.salir > 1.2 then OS.salir = 0; OS.ir("juegos") end
        if en_vivo and cada("jugada_web", 14) then reaccion(math.random() < 0.7 and "jugada" or "fallo", 3, 0.12) end
    elseif web then
        -- El mando mueve el raton real sobre la pagina.
        if math.abs(ex) + math.abs(ey) > 0.08 then OS.mandar({ cmd = "mover", x = ex * math.abs(ex) * 1300 * dt, y = -ey * math.abs(ey) * 1300 * dt }) end
        local ry = vise.input.pad_axis("RY")
        if math.abs(ry) > 0.15 and cada("rueda", 0.05) then OS.mandar({ cmd = "rueda", v = ry * 90 }) end
        if vise.input.pad_just_pressed("CROSS") then OS.mandar({ cmd = "clic" }) end
        if vise.input.pad_just_pressed("CIRCLE") then OS.ir("escritorio") end
    else
        local clic = false
        if OS.raton then
            OS.cx, OS.cy = OS.cx + OS.raton.dx, OS.cy + OS.raton.dy
            clic = OS.raton.clic > 0
            OS.raton = nil
        end
        if math.abs(ex) + math.abs(ey) > 0.08 then OS.cx, OS.cy = OS.cx + ex * math.abs(ex) * 1500 * dt, OS.cy - ey * math.abs(ey) * 1500 * dt end
        clic = clic or pulsa("ENTER", "CROSS") or vise.input.just_pressed("SPACE")
        if pulsa("UP", "DPAD_UP") then OS.saltar(0, -1) end
        if pulsa("DOWN", "DPAD_DOWN") then OS.saltar(0, 1) end
        if pulsa("LEFT", "DPAD_LEFT") then OS.saltar(-1, 0) end
        if pulsa("RIGHT", "DPAD_RIGHT") then OS.saltar(1, 0) end
        OS.cx, OS.cy = limitar(OS.cx, 0, OS.W), limitar(OS.cy, 0, 1080)
        if clic then
            local b = OS.bajo_cursor()
            if b then b.accion(); OS.rehacer = true; A.saldo = mover_dinero(0) end
            if not OS.abierto then return end
        elseif pulsa("BACKSPACE", "CIRCLE") then
            if OS.inicio then OS.inicio, OS.rehacer = false, true
            else
                OS.volver()
                if not OS.abierto then return end
            end
        end
    end
    if OS.rehacer or A.reloj > (OS.proximo or 0) then OS.armar() end
    if OS.app == "canal" and V.canal then
        CAM.lejos = true
        V.atender(OS.hueco)
    elseif OS.hueco then
        CAM.lejos = false
        CAM.directo(OS.hueco, es_juego(OS.app))
    end
    if OS.musica and en_vivo and not OS.silencio and cada("musica", 45) then reaccion("musica", 2, 0.05) end
end

if vise.events then
    vise.events.on("en_vivo.raton", function(m)
        if type(m) ~= "table" or not OS.abierto then return end
        local r = OS.raton or { dx = 0, dy = 0, clic = 0 }
        local e = 1080 / math.max(600, OS.H or 1080)
        r.dx, r.dy, r.clic = r.dx + numero(m.dx, 0) * e, r.dy + numero(m.dy, 0) * e, r.clic + numero(m.clic, 0)
        OS.raton = r
    end)
    vise.events.on("en_vivo.web.estado", function(m)
        if type(m) ~= "table" then return end
        if m.listo then OS.web_listo = true end
        if type(m.fecha) == "string" then OS.hoy = m.fecha end
        if type(m.error) == "string" then OS.web_error = m.error end
        if m.visible ~= nil then
            local antes = OS.web_visible
            OS.web_visible = m.visible == true
            -- Se cerro desde el navegador (Inicio, clic fuera o la X): vuelve al escritorio.
            if antes and not OS.web_visible and not OS.web_error and OS.app:sub(1, 4) == "web:" and A.reloj > (OS.web_pide or 0) + 0.5 then
                OS.app, OS.rehacer = es_juego(OS.app) and "juegos" or "escritorio", true
            end
        end
        OS.rehacer = true
    end)
end

-- 9. BUCLE -------------------------------------------------------------------
cargar()
do -- "pagado" se guarda aparte del resto de numeros
    local ok, d = pcall(vise.storage.get, "progreso")
    if ok and type(d) == "table" and (d.pagado == true or G.lugar) then G.pagado = true end
end

vise.on_tick(function(dt)
    dt = limitar(numero(dt, 0), 0, 0.1)
    A.reloj = A.reloj + dt
    if not vise.native.available() then return end
    local ped = N("PLAYER::PLAYER_PED_ID", "->h")
    if not existe(ped) then A.ped = nil; return end
    if A.ped and A.ped ~= ped then A.sentado, asiento = false, nil; cancelar_entrega(); INTER.trabajo = nil; choque_silla(true); OS.apagar(false); V.soltar(true); V.despedir() end -- cambiaste de personaje
    A.ped = ped
    local x, y, z = N("ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
    if not x then return end
    A.x, A.y, A.z = x, y, z

    if modo and N("ENTITY::IS_ENTITY_DEAD", "h->b", ped) == true then
        if modo.tipo == "colocar" and not G.lugar then quitar_todo() end
        if modo.tipo == "ajustar" then G.movidas = modo.copia end
        cerrar_modo()
    end

    if OS.abierto or OS.pendiente then
        OS.atender(dt)
    elseif modo then
        bloquear_botones()
        if modo.tipo == "colocar" then atender_colocar(dt) else atender_ajustar(dt) end
    else
        local combo = vise.input.pad_is_down("L1") and vise.input.pad_just_pressed("DPAD_DOWN")
        if vise.input.just_pressed(AJUSTES.tecla_menu) or combo then
            menu.abierto = not menu.abierto
            if menu.abierto then
                ir_a("principal")
                A.saldo = mover_dinero(0)
                armar_menu()
            end
        elseif menu.abierto then
            bloquear_botones()
            if cada("menu", 0.5) then armar_menu() end
            atender_menu()
        elseif vise.input.just_pressed(AJUSTES.tecla_directo) then
            if en_vivo then terminar_directo() else empezar_directo() end
        end
    end

    -- Los muebles solo existen cuando estas cerca.
    if G.lugar and not modo then
        local d = distancia_setup()
        if d < AJUSTES.distancia_crear and next(piezas) == nil then actualizar_piezas()
        elseif d > AJUSTES.distancia_quitar and next(piezas) ~= nil then quitar_todo() end
    end
    atender_piezas()
    if G.lugar then atender_asiento() end
    if not modo then atender_entrega(); INTER.atender(dt) end
    V.pasear()
    OS.guia.atender()
    INTER.alumbrar()
    OS.sonido()
    if not OS.web_listo and A.reloj < 60 and cada("hola", 3) then OS.mandar({ cmd = "hola" }) end

    if en_vivo then
        mirar_juego(dt)
        atender_directo(dt)
    end
    if A.sucio and A.reloj > A.guardar_en then guardar() end
end)

vise.on_unload(function(motivo)
    guardar()
    if motivo == "shutdown" then return end
    OS.apagar(false)
    CAM.quitar(0)
    V.cerrar()
    V.soltar(true)
    V.despedir()
    if A.ped then levantarse() end
    cancelar_entrega()
    quitar_todo()
    for _, o in ipairs(huerfanos) do
        local estado, h = estado_pedido(o.pedido)
        if estado == 2 and h then
            if o.persona then borrar_entidad(h) else borrar_objeto(h) end
        end
        soltar_pedido(o.pedido)
    end
end)

-- 9b. IDIOMA ------------------------------------------------------------------
-- El archivo esta escrito en espanol y al dibujar se cambia al idioma elegido.
-- Para corregir una frase, cambia lo que va despues del "=".
-- English is the default language: every line is  spanish=english
local INGLES = {}
for linea in string.gmatch([[
Mesa=Desk
Mesa barata=Cheap desk
Mesa negra=Black desk
Mesa de oficina=Office desk
Mesa premium=Premium desk
Silla=Chair
Silla usada=Used chair
Silla comoda=Comfy chair
Silla ejecutiva=Executive chair
Silla gamer=Gaming chair
Monitores=Monitors
Monitor de tubo=CRT monitor
Monitor LCD=LCD monitor
Dos monitores=Two monitors
Tres monitores=Three monitors
Teclado y mouse=Keyboard & mouse
Teclado y mouse basicos=Basic keyboard & mouse
Mouse gamer=Gaming mouse
Mouse gamer y auriculares=Gaming mouse & headset
Camara=Camera
Camara de accion=Action camera
Camara digital=Digital camera
Camara profesional=Pro camera
Microfono=Microphone
Auriculares con microfono=Headset with mic
Microfono de mesa=Desk microphone
Microfono de estudio=Studio microphone
Luces=Lights
Lampara de escritorio=Desk lamp
Lampara de pie=Floor lamp
Luces y neon=Lights & neon
Altavoces=Speakers
Altavoz Sahara=Sahara speaker
Altavoces de estudio=Studio speakers
Equipo de fiesta=Party sound system
Procesador=Processor
Tarjeta grafica=Graphics card
Grafica usada=Used graphics card
Memoria RAM=Memory (RAM)
Internet=Internet
Wifi del vecino=Neighbor's Wi-Fi
Cable 300 Mbps=Cable 300 Mbps
Fibra 1 Gbps=Fiber 1 Gbps
Fibra 10 Gbps=Fiber 10 Gbps
buenas buenas=hey hey
primera vez que te veo, me quedo=first time here, I'm staying
que bien se ve la ciudad=the city looks great
saludos desde Quito=greetings from Quito
saludos desde Buenos Aires=greetings from Buenos Aires
haz algo loco=do something crazy
donde es eso?=where is that?
alguien mas lo ve en el trabajo?=anyone else watching at work?
te sigo hace meses=been following for months
ponte musica=put some music on
F por los que se fueron=F for those who left
esto es mejor que la tele=this beats TV
vamos a la playa=let's go to the beach
que hambre tengo=I'm so hungry
mod cuando=mod when
roba un auto lindo=steal a nice car
pide pizza=order a pizza
jajajaja=hahahaha
el mejor directo de Vice City=best stream in Vice City
sigue asi crack=keep it up, legend
que juego es?=what game is this?
buenas noches a todos=good night everyone
sube el volumen=turn the volume up
esa partida la ganas=you've got this match
enfocate!!=focus!!
que buen setup=what a nice setup
que PC tienes?=what PC do you have?
haz un tour del setup=do a setup tour
gg=gg
otra, otra!=again, again!
te la jugaste=risky move
que manco jaja=so bad haha
toma agua=drink some water
postura!!=posture!!
llevas horas ahi sentado=you've been sitting for hours
saluda al chat=say hi to chat
nivel profesional=pro level
clip de eso=clip that
yo lo hacia mejor=I'd do it better
esa silla se ve comoda=that chair looks comfy
PRIMERO=FIRST
llegue!!=I made it!!
por fin en vivo=finally live
buenas!!=hello!!
me salte la clase por esto=I skipped class for this
ya era hora=about time
FRENA=BRAKE
vas volando=you're flying
nos vamos a matar=we're gonna die
MAS RAPIDO=FASTER
ese velocimetro explota=that speedo is gonna blow
agarrense=hold on
JAJAJA el auto=HAHAHA the car
quien te dio la licencia=who gave you a license
ese auto era nuevo=that car was new
clip clip clip=clip clip clip
auch=ouch
el seguro no cubre eso=insurance won't cover that
manejas con los pies?=do you drive with your feet?
que haces??=what are you doing??
tranquilo vaquero=easy, cowboy
PUM PUM=BANG BANG
te van a bannear=you'll get banned
se armo=here we go
corran=run
la policia!!=the cops!!
corre corre corre=run run run
te estan buscando=they're after you
mi mama me dijo que no viera esto=mom told me not to watch this
ESTRELLAS=STARS
escondete en un callejon=hide in an alley
los perdiste, crack=you lost them, legend
maestro del escape=escape master
imposible jajaja=impossible hahaha
ni la vieron venir=they never saw it coming
F=F
F en el chat=F in the chat
jajaja no puede ser=hahaha no way
F F F=F F F
se murio en vivo=died on stream
RIP=RIP
descansa rey=rest easy king
VUELA=FLY
eso fue un salto olimpico=that was an olympic jump
aterriza como puedas=land it however you can
10 de 10=10 out of 10
cuidado los caimanes=watch out for gators
el telefono!!=the phone!!
nada nada nada=swim swim swim
QUE JUGADA=WHAT A PLAY
WOOOOO=WOOOOO
clip de eso YA=clip that NOW
eres un pro=you're a pro
imposible esa=no way you hit that
aim perfecto=perfect aim
jajaja que malo=hahaha so bad
eso dolio verlo=that hurt to watch
apaga y vamonos=pack it up
fue el lag seguro=must have been lag
mi abuela juega mejor=my grandma plays better
hola!!=hi!!
me saludo a mi=they said hi to me
saludos desde Guayaquil=greetings from Guayaquil
saludos desde Montevideo=greetings from Montevideo
aqui presente=present
holaaa crack=heyyy legend
YO YO YO=ME ME ME
nunca gano nada=I never win anything
que gane yo porfa=let me win please
SORTEO!!=GIVEAWAY!!
ya compre la vitrina=already bought the trophy case
arreglado jaja=rigged haha
anuncios no...=not ads...
voy por agua=getting some water
otro anuncio??=another ad??
bueno, hay que comer=well, gotta eat
me salio uno de Sahara=I got a Sahara one
temazo=what a tune
como se llama esa cancion?=what's that song?
que buena musica=great music
esa la bailo yo=I'd dance to that
pasa la playlist=share the playlist
te escuchamos=we hear you
ese ASMR=that ASMR
que voz de radio=radio voice
1 2 3 probando=1 2 3 testing
se oye clarito=crystal clear
UNBOXING!!=UNBOXING!!
que sera que sera=what is it, what is it
abre abre abre=open open open
me encanta esta parte=I love this part
directo a la caja=straight to the box
huele a nuevo=smells new
Sahara nunca falla=Sahara never fails
que envidia=so jealous
LAG=LAG
se ve pixelado=it's pixelated
se congelo?=did it freeze?
cambia esa PC por favor=upgrade that PC please
estoy viendo un powerpoint=I'm watching a slideshow
F5 F5 F5=F5 F5 F5
que nitido se ve=so sharp
esa calidad si=now that's quality
parece de cine=looks like a movie
se escucha increible=sounds amazing
ESA DONACION=THAT DONATION
que generoso=so generous
yo tengo 2 pesos nomas=I only have 2 bucks
gracias por apoyar=thanks for the support
HAZLO=DO IT
no te atreves=you won't
reto reto reto=dare dare dare
dale que puedes=come on, you can
LO LOGRO=THEY DID IT
increible=incredible
me debes una apuesta=you owe me a bet
leyenda=legend
buuu=booo
cobarde=coward
bueno, a la proxima=oh well, next time
yo si lo hacia=I would have done it
sigue asi=keep it up
para la PC nueva=for the new PC
comprate algo rico=buy something tasty
no se lo digas a mi esposa=don't tell my wife
saludame!=say hi to me!
por las risas=for the laughs
para la fianza=for bail
te lo ganaste=you earned it
No pude leer tu dinero, no te cobre nada=Couldn't read your cash, nothing charged
El juego no acepto el pago=The game rejected the payment
Torre de la PC=PC tower
No pude sentarte: haz el directo de pie=Couldn't sit you down: stream standing up
Llega a 160 km/h=Reach 160 km/h
Consigue 2 estrellas=Get 2 stars
Vuela 1 segundo en un vehiculo=Fly 1 second in a vehicle
Conduce 60 s sin chocar=Drive 60 s without crashing
Nada 10 segundos=Swim for 10 seconds
Pierde a la policia=Lose the police
Aguanta 2 minutos en el setup=Stay 2 minutes at your setup
directo empezado=stream started
Sahara: paquete entregado=Sahara: package delivered
Tu pedido te espera=Your order is waiting
Ve a tu setup para recibirlo=Go to your setup to receive it
Pedido en camino=Order on the way
Tu repartidor esta aqui=Your delivery is here
Quedate cerca para recibir la caja=Stay close to receive the box
Paquete entregado=Package delivered
Abriendo el paquete...=Opening the package...
Instala tu pedido=Install your order
Instalando...=Installing...
Acercate a tu setup=Get closer to your setup
Donde te sientas=Where you sit
Ya tienes lo mejor=You already have the best
Primero coloca tu setup=Place your setup first
Ya viene en camino=Already on the way
Ya lo tienes instalado=Already installed
El que tienes es mejor=Yours is better
nada=none
EN CAMINO=ON THE WAY
MAX=MAX
Terminar directo=End stream
Empezar directo=Start stream
Cerca del setup te sientas solo=Near the setup you sit down by yourself
Usar la PC=Use the PC
Internet, TUICH, camara, tienda y mas=Internet, TUICH, camera, store and more
Levantarme=Stand up
Sentarme=Sit down
Sentarte sin encender la PC=Sit without turning the PC on
Mover todo el setup=Move the whole setup
Comprar y colocar setup=Buy and place setup
Ponlo donde quieras, en cualquier casa=Put it anywhere, in any house
Mejorar equipo=Upgrade gear
Mesa, silla, monitores, camara, microfono, luces=Desk, chair, monitors, camera, mic, lights
Mejorar la PC=Upgrade the PC
Menos lag y mejor imagen=Less lag and better picture
Mover pieza por pieza=Move piece by piece
Ajusta cada objeto y tu asiento=Adjust each object and your seat
Guardar el setup=Store the setup
Lo quita de aqui. Conservas las mejoras=Removes it from here. You keep the upgrades
Setup guardado: colocalo gratis cuando quieras=Setup stored: place it for free anytime
Ver modelos=See models
INSTALADO=INSTALLED
Lo tienes puesto=Currently fitted
Pedir a Sahara=Order from Sahara
EN VIVO=LIVE
MEJORAR EQUIPO=UPGRADE GEAR
MEJORAR LA PC=UPGRADE THE PC
Setup colocado. Acercate y empieza tu directo=Setup placed. Get close and start your stream
Cambios guardados=Changes saved
Primero termina con tu pedido=Finish with your order first
Limpiar la PC por dentro=Clean the inside of the PC
Limpiando el polvo...=Cleaning the dust...
PC limpia: menos lag durante 10 minutos=PC cleaned: less lag for 10 minutes
Ordenar la mesa=Tidy the desk
Ordenando la mesa...=Tidying the desk...
Mesa ordenada: tu directo se ve mejor durante 10 minutos=Desk tidied: your stream looks better for 10 minutes
Terminar el directo=End the stream
Empezar un directo=Start a stream
Probar el microfono=Test the microphone
Probando, probando... se escucha perfecto=Testing, testing... sounds perfect
Cambiar la luz=Change the light
Luz rosa=Pink light
Luz azul=Blue light
Luz morada=Purple light
Luz calida=Warm light
Luz apagada=Light off
Luz: rosa=Light: pink
Luz: azul=Light: blue
Luz: morada=Light: purple
Luz: calida=Light: warm
Luz: apagada=Light: off
Luz: compra luces=Light: buy lights
Encender los altavoces=Turn the speakers on
Silenciar los altavoces=Mute the speakers
Altavoces en silencio=Speakers muted
Altavoces encendidos=Speakers on
Encender la PC=Turn on the PC
Borrar o Circulo para levantarte=Backspace or Circle to stand up
Solo charlando=Just chatting
Cafe, musica y chisme=Coffee, music and gossip
Vida en el pantano=Swamp life
Hoy les cuento lo del caiman=Today: the gator story
Moda=Fashion
Abriendo zapatillas carisimas=Unboxing overpriced sneakers
Deportes=Sports
Viendo sus trucos (y caidas)=Reviewing your tricks (and falls)
La abuela lee sus mensajes=Grandma reads your messages
Musica=Music
Freestyle con palabras del chat=Freestyle with chat's words
Arte=Art
Pintando un mural digital=Painting a digital mural
Salsa toda la noche=Salsa all night
No puedo dormir, hablemos=Can't sleep, let's talk
Viajes=Travel
Me perdi en Vice City=I got lost in Vice City
Podcast=Podcast
Como ganar tu primer millon=How to make your first million
Bienestar=Wellness
Respira conmigo 10 horas=Breathe with me for 10 hours
Hola, hola! Bienvenido al directo=Hey, hey! Welcome to the stream
Mira quien llego! Ponte comodo=Look who's here! Get comfy
Que bueno verte por aqui=Good to see you here
Que?! Muchisimas gracias, de verdad=What?! Thank you so much, really
Eres un crack, gracias por el apoyo=You're a legend, thanks for the support
Con esto pago la renta, gracias!=That pays my rent, thank you!
Gracias por pasar, nos vemos=Thanks for stopping by, see you
Cuidate mucho, vuelve pronto=Take care, come back soon
Un saludo para ti, colega streamer!=A shout-out to you, fellow streamer!
Te sigo hace rato, me encanta tu contenido=I've followed you for a while, love your content
Hoy el trafico en Vice City estaba imposible=Traffic in Vice City was impossible today
El chat no me deja en paz, los quiero=Chat won't leave me alone, love you all
Alguien sabe por que hay un caiman en mi piscina?=Does anyone know why there's a gator in my pool?
Si llegamos a la meta me rapo la cabeza=If we hit the goal I'll shave my head
Mi vecino volvio a robar el internet=My neighbor is stealing my internet again
Ayer vi cinco persecuciones desde mi ventana=I saw five car chases from my window yesterday
No, no voy a decir donde vivo=No, I'm not telling you where I live
Leo un mensaje mas y me voy a comer=One more message and I'm off to eat
Dejen de donar para que cante, no voy a cantar=Stop donating to make me sing, I won't sing
Se me enfrio el cafe otra vez=My coffee went cold again
Este es el mejor chat de toda Leonida=This is the best chat in all of Leonida
Ese clip de ayer ya lo vio hasta mi mama=Even my mom has seen yesterday's clip
Si se corta es por la tormenta, no por la renta=If it cuts out it's the storm, not the rent
Prometo que manana empiezo temprano=I promise I'll start early tomorrow
Hola! Saludos desde mi setup=Hi! Greetings from my setup
Dono $50=Donated $50
Tu=You
Disparos=Shooter
Bahia de noche=Bay at night
Dunas=Dunes
Oceano profundo=Deep ocean
Grafito=Graphite
Sin filtro=None
Filtro: Sin filtro=Filter: none
Filtro: Calido=Filter: warm
Filtro: Frio=Filter: cool
Filtro: Noche=Filter: night
Filtro: Cine=Filter: cinema
Vista: Webcam=View: webcam
Vista: Lateral=View: side
Vista: Desde atras=View: from behind
Primer directo, no se rian=First stream, don't laugh
Probando el setup nuevo=Testing the new setup
Hoy se rompe el record=Breaking the record today
Charlando con el chat=Chatting with chat
Camino a ser socio de TUICH=Road to TUICH partner
Noche tranquila en Vice City=Quiet night in Vice City
Informacion del sistema=System information
Configuracion=Settings
Mi PC=This PC
Aplicaciones=Apps
Streamer=Streamer
Apagar=Shut down
Sin sonido=Muted
Falta el complemento en-vivo-web.asi=The en-vivo-web.asi plugin is missing
Cierra el juego y vuelve a entrar para que se cargue=Close the game and start it again to load it
Abriendo...=Opening...
Reintentar=Retry
Cargando... (lag)=Buffering... (lag)
CHAT DEL DIRECTO=STREAM CHAT
El chat aparece cuando estes en vivo=Chat shows up when you're live
Explorar=Browse
Mi canal=My channel
Terminar=End stream
Cambiar titulo=Change title
Jugar en directo=Play on stream
Saludar=Say hi
Primero empieza el directo=Start the stream first
Saludaste al chat=You said hi to chat
Acabas de saludar, espera un poco=You just said hi, wait a bit
Sorteo $200=$200 giveaway
Espera un poco para otro sorteo=Wait a bit for another giveaway
No te alcanza=You can't afford it
Poner anuncio=Run an ad
Aun no puedes poner otro anuncio=You can't run another ad yet
Necesitas al menos 5 espectadores=You need at least 5 viewers
Canales en vivo=Live channels
Desconectado=Offline
Ese canal no esta en vivo ahora=That channel isn't live right now
El canal se desconecto=The channel went offline
Conectando al directo...=Connecting to the stream...
Dejar de seguir=Unfollow
Seguir=Follow
Donar $50=Donate $50
Colaborar=Collab
Siguelo o donale antes de pedirselo=Follow or donate before asking
Espera un poco para otra colaboracion=Wait a bit for another collab
Siguiente canal=Next channel
Webcam integrada=Built-in webcam
Acercar=Zoom in
Alejar=Zoom out
Una camara mejor acerca mas=A better camera zooms further
Izquierda=Left
Derecha=Right
Subir=Up
Bajar=Down
Centrar=Center
Ir a tu directo=Go to your stream
Transmitir con esta camara=Stream with this camera
Tus juegos=Your games
Todo llega a tu puerta=Everything to your door
Ya es tuyo=You own it
Entrega de Sahara incluida=Sahara delivery included
Compra antes el nivel anterior=Buy the previous level first
Comprado=Owned
En camino=On the way
Instalado=Installed
El tuyo es mejor=Yours is better
Mejorar=Upgrade
PC limpia: menos lag=PC clean: less lag
La PC tiene polvo: levantate y limpia la torre=The PC is dusty: get up and clean the tower
Mesa ordenada: mejor imagen=Desk tidy: better picture
La mesa esta desordenada: puedes ordenarla=The desk is messy: you can tidy it
Idioma=Language
Espanol=Spanish
English=English
Cambiar=Change
Fondo de pantalla=Wallpaper
Volumen=Volume
En silencio=Muted
Los del monitor=Monitor speakers
Activar=Unmute
Silenciar=Mute
Navegador=Browser
Listo=Ready
Falta el complemento=Plugin missing
Cerrar todo=Close all
Apagar la PC=Shut down the PC
Te levantas de la silla=You stand up from the chair
Bienvenido=Welcome
X / Enter elegir     O / Borrar volver=X / Enter select     O / Backspace back
Izq/Der girar    Arr/Aba distancia    L1 o Shift + Arr/Aba altura    X o Enter poner    O o Borrar cancelar=Left/Right rotate    Up/Down distance    L1 or Shift + Up/Down height    X or Enter place    O or Backspace cancel
R1 o Tab otra pieza    Cruceta o flechas mover    Cuadrado o Shift: girar y altura    Triangulo o Supr: original    X o Enter guardar=R1 or Tab next piece    D-pad or arrows move    Square or Shift: rotate and height    Triangle or Del: reset    X or Enter save
Rendimiento=Performance
Carreras=Racing
Conducir=Driving
Explorar en auto=Drive and explore
Disparos en linea=Online shooter
Para salir de un juego: Inicio, o mantener Circulo=To leave a game: Home, or hold Circle
En su cuarto=In their room
En auto=In a car
Marcar en el mapa=Mark on the map
Listo: sigue la ruta para conocerlo en persona=Done: follow the route to meet them in person
Los Keys=The Keys
Vice City Este=East Vice City
Costa sur=South coast
En auto por Vice City Este=Driving around East Vice City
En auto por Costa sur=Driving around the south coast
En auto por Port Gellhorn=Driving around Port Gellhorn
En Los Keys=In the Keys
En Vice Beach=At Vice Beach
En Vice City=In Vice City
En Grassrivers=In Grassrivers
En Mount Kalaga=At Mount Kalaga
DIRECTO=STREAM
TU SETUP=YOUR SETUP
MEJORAS=UPGRADES
OPCIONES=OPTIONS
SIN DIRECTO=NOT LIVE
SI=ON
NO=OFF
elegir=select
cerrar=close
volver=back
Enter / X=Enter / X
Borrar / O=Backspace / O
Menu principal=Main menu
Como se juega=How to play
Guia rapida en 6 pasos=Quick guide in 6 steps
Streamers por el mapa=Streamers around the map
Te cruzas con otros streamers en la calle y en auto=Run into other streamers on the street and in cars
Cierra el directo y guarda lo que ganaste=Ends the stream and keeps what you earned
Cerca del setup te sientas solo. Tambien sirve en la calle=Near your setup you sit down by yourself. Also works outside
Internet, TUICH, juegos, camara y tienda=Internet, TUICH, games, webcam and shop
Llevalo a otro lugar o a otra casa=Take it to another spot or house
Mesa, silla, monitor y PC. Ponlo en cualquier casa=Desk, chair, monitor and PC. Place it in any house
Acomoda cada objeto y tu asiento=Adjust each object and your seat
Procesador, grafica, RAM e internet: menos lag=Processor, graphics, RAM and internet: less lag
Primero compra tu setup y colocalo en una casa=First, buy your setup and place it in a house
Estas en vivo: haz algo emocionante o cumple un reto=You're live: do something exciting or beat a dare
Tienes un pedido en camino: espera cerca de tu setup=You have an order on the way: wait near your setup
Acercate a tu setup para sentarte y usar la PC=Go to your setup to sit down and use the PC
Todo listo: empieza un directo o enciende la PC=All set: start a stream or turn on the PC
1. Coloca tu setup=1. Place your setup
Compralo aqui y ponlo en una casa. Mira al suelo para apuntar=Buy it here and put it in a house. Look at the floor to aim
2. Empieza un directo=2. Start a stream
Acercate a la mesa y elige Empezar directo, o pulsa Re Pag=Go to the desk and choose Start stream, or press Page Up
3. Haz cosas emocionantes=3. Do exciting things
El chat reacciona a choques, policia y saltos. Los retos pagan=Chat reacts to crashes, police and jumps. Dares pay cash
4. Gana dinero y mejora=4. Earn cash and upgrade
Pide piezas mejores: llegan en caja y tu las instalas=Order better parts: they come in a box and you install them
5. Usa la PC=5. Use the PC
Mira la PC y pulsa G o Cuadrado: juegos, internet y TUICH=Look at the PC and press G or Square: games, internet and TUICH
6. Conoce a otros streamers=6. Meet other streamers
Andan por la calle y en auto. Acercate y saluda=They are out on the street and in cars. Walk up and say hi
El navegador se cerro al abrir. Intentalo otra vez=The browser closed while opening. Try again
No encontre Edge ni Chrome=Could not find Edge or Chrome
No pude abrir el navegador=Could not open the browser
El navegador tarda demasiado=The browser is taking too long
Volver=Back
Ir al escritorio=Go to desktop
Cerrar=Close
Apagar y levantarte=Shut down and stand up
Salir de la PC=Leave the PC
Inicio, o mantener Circulo: salir del juego=Home, or hold Circle: leave the game
Inicio o Circulo: volver al escritorio=Home or Circle: back to desktop
Borrar o Circulo: volver=Backspace or Circle: back
Borrar o Circulo: levantarte=Backspace or Circle: stand up
Tus cuentas quedan guardadas en esta computadora=Your logins stay saved on this computer
Sentandote...=Sitting down...
Encendiendo la PC...=Turning on the PC...
Mas espacio para todo tu equipo=More room for all your gear
Comodidad para directos largos=Comfort for long streams
Mira el juego y el chat a la vez=See the game and the chat at once
Control preciso al jugar=Precise control while playing
Imagen mas nitida y mas zoom=Sharper image and more zoom
Que el chat te escuche claro=Chat hears you clearly
Mejor luz y color para tu cuarto=Better light and color for your room
La musica suena mas fuerte y mas lejos=Music plays louder and farther
Menos lag en tus directos=Less lag on your streams
Destacados=Featured
Mejora tu setup=Upgrade your setup
Recomendado para ti=Recommended for you
Ya tienes lo mejor de todo=You already own the best of everything
Pides aqui, llega una caja a tu casa, la abres y lo instalas=Order here, a box arrives at your home, open it and install it
Como funciona=How it works
Lo estas usando=In use
Ya tienes uno mejor=You own a better one
Espera cerca de tu setup=Wait near your setup
Nivel=Level
Compra y coloca tu setup=Buy and place your setup
Abre el menu con Inicio, o L1 + cruceta abajo, dentro de una casa=Inside a house, open the menu with Home, or L1 + D-pad down
Enciende tu PC=Turn on your PC
Mira tu monitor de cerca y pulsa G o Cuadrado=Look at your monitor up close and press G or Square
Empieza tu primer directo=Start your first stream
En la PC abre TUICH y pulsa Empezar directo=On the PC, open TUICH and press Start stream
Aguanta 1 minuto en vivo=Stay live for 1 minute
Saluda al chat, juega o cambia el titulo para que llegue gente=Greet chat, play or change the title to bring viewers in
Mira a otro streamer=Watch another streamer
En TUICH entra a Explorar y elige un canal=On TUICH, go to Browse and pick a channel
Pide tu primera mejora=Order your first upgrade
Abre Sahara en la PC y elige un producto=Open Sahara on the PC and pick a product
Recibe e instala tu pedido=Receive and install your order
Levantate y espera la caja: abrela e instala con G o Cuadrado=Stand up and wait for the box: open it and install it with G or Square
Saluda a un streamer en persona=Say hi to a streamer in person
Sal a la calle, busca su cartel EN VIVO y pulsa G o Cuadrado=Go outside, find their LIVE sign and press G or Square
Ya eres streamer!=You are a streamer now!
Guia paso a paso=Step-by-step guide
Misiones cortas para tu primer directo=Short missions for your first stream
]], "[^\n]+") do
    local a, b = linea:match("^(.-)=(.*)$")
    if a then INGLES[a] = b end
end
-- Trozos de frases que llevan numeros o nombres. El orden importa.
local TROZOS = {
    { "RETO CUMPLIDO", "DARE COMPLETED" },
    { "RETO: ", "DARE: " },
    { "Directo terminado: ", "Stream ended: " },
    { "Desconectado", "Offline" },
    { "Pedir  ", "Order  " },
    { " dono ", " donated " },
    { " viendo", " watching" },
    { " seguidores", " followers" },
    { " ganados", " earned" },
    { "Seguidores ", "Followers " },
    { "Directos ", "Streams " },
    { "Record ", "Best " },
    { "record ", "best " },
    { "Retos ", "Dares " },
    { "Ganado ", "Earned " },
    { "Calidad del setup", "Setup quality" },
    { "Calidad ", "Quality " },
    { "quedan ", "time left " },
    { "Siguiente: ", "Next: " },
    { "Gano ", "Winner: " },
    { ", pero se fue gente", ", but some viewers left" },
    { "Anuncio: +", "Ad: +" },
    { "Colaboracion con ", "Collab with " },
    { "(sigues)", "(following)" },
    { "COLOCAR SETUP: camina y mira donde lo quieres", "PLACE SETUP: walk and look where you want it" },
    { "MOVIENDO: ", "MOVING: " },
    { "G / Cuadrado", "G / Square" },
    { "EN VIVO  ", "LIVE  " },
    { "Junto al setup: pulsa ", "Next to the setup: press " },
    { "Acercate a la caja. ", "Get closer to the box. " },
    { "Pulsa ", "Press " },
    { " o Cuadrado", " or Square" },
    { " o cuadrado", " or square" },
    { " para abrir", " to open" },
    { "Llega en ", "Arrives in " },
    { "Pedido a Sahara: ", "Ordered from Sahara: " },
    { "Te faltan ", "You are short by " },
    { " mejoras instaladas", " upgrades installed" },
    { " esta en vivo cerca de ti", " is live near you" },
    { "Saludar a ", "Say hi to " },
    { "Saliste en el directo de ", "You were on stream with " },
    { "Se corto el directo de ", "Stream cut off: " },
    { "En camino: ", "On the way: " },
    { "Completado  +", "Completed  +" },
}
local traducidas, cuantas = {}, 0

local function reemplazar(t, a, b)
    local i, f = t:find(a, 1, true)
    if not i then return t end
    return t:sub(1, i - 1) .. b .. t:sub(f + 1)
end

local function pieza_en_ingles(p)
    local r = INGLES[p]
    if r then return r end
    local a, b = p:match("^(.-): (.+)$")
    if a and INGLES[a] then return INGLES[a] .. ": " .. (INGLES[b] or b) end
    for _, k in ipairs(TROZOS) do p = reemplazar(p, k[1], k[2]) end
    a, b = p:match("^(.-): (.+)$")
    if a and INGLES[b] then p = a .. ": " .. INGLES[b] end
    return p
end

local function T(t)
    if G.idioma == 2 or type(t) ~= "string" or t == "" then return t end
    local r = traducidas[t]
    if r then return r end
    r = INGLES[t]
    if not r then
        -- Cada parte separada por espacios grandes se traduce sola.
        r = ""
        local desde = 1
        while true do
            local i, f = t:find("   +", desde)
            r = r .. pieza_en_ingles(t:sub(desde, (i or 0) - 1))
            if not i then break end
            r = r .. t:sub(i, f)
            desde = f + 1
        end
    end
    if cuantas > 800 then traducidas, cuantas = {}, 0 end
    traducidas[t], cuantas = r, cuantas + 1
    return r
end

-- 10. PANTALLA ---------------------------------------------------------------
-- Aqui solo se dibuja: las funciones del juego no se pueden usar en esta parte.
local COLORES = { { 1, 0.45, 0.65 }, { 0.4, 0.85, 1 }, { 1, 0.8, 0.35 }, { 0.55, 1, 0.6 }, { 0.8, 0.6, 1 }, { 1, 0.6, 0.4 } }
local E = 1 -- escala segun tu pantalla
local LOGO = 3.250 -- ancho / alto del logo

local function caja(x, y, w, h, r, g, b, a, redondo)
    vise.ui.draw_rect(x * E, y * E, w * E, h * E, r, g, b, a, (redondo or 8) * E)
end
local function letras(x, y, t, tam, r, g, b, a, grosor, lado)
    t = T(t)
    if vise.ui.draw_text_px(x * E, y * E, t, tam * E, r, g, b, a or 1, grosor or 0, lado or 0) == false then
        vise.ui.draw_text(x * E, y * E, t, r, g, b, a or 1)
    end
end
local function ancho_letras(t, tam, grosor)
    t = T(t)
    local w = vise.ui.measure_text_px(t, tam * E, grosor or 0)
    if not w or w <= 0 then return #t * tam * 0.55 end
    return w / E
end

local function dibujar_directo()
    caja(24, 24, 330, 62, 0.06, 0.06, 0.09, 0.8)
    caja(34, 34, 92, 26, 0.88, 0.1, 0.16, 1, 6)
    letras(80, 38, "EN VIVO", 16, 1, 1, 1, 1, 2, 1)
    letras(138, 37, espectadores .. " viendo", 17, 1, 1, 1, 1, 1)
    local s = math.floor(A.sesion)
    letras(344, 38, string.format("%d:%02d", math.floor(s / 60), s % 60), 15, 0.8, 0.8, 0.85, 1, 0, 2)
    local estado = A.lag > 0 and "LAG" or resolucion(calidad_directo())
    letras(36, 64, G.seguidores .. " seguidores", 14, 0.75, 0.75, 0.82)
    letras(344, 64, estado .. "   " .. dinero_texto(A.ganado), 14, A.lag > 0 and 1 or 0.55, A.lag > 0 and 0.4 or 0.9, 0.5, 1, 1, 2)
    local y = 98
    if reto then
        caja(24, y, 330, 50, 0.32, 0.12, 0.5, 0.88)
        letras(36, y + 6, "RETO: " .. reto.texto, 16, 1, 1, 1, 1, 1)
        local extra = reto.meta and string.format("  %d/%d s", math.floor(reto.avance), reto.meta) or ""
        letras(36, y + 28, dinero_texto(reto.premio) .. extra, 14, 1, 0.85, 0.4)
        letras(344, y + 28, math.max(0, math.floor(reto.fin - A.reloj)) .. " s", 14, 1, 1, 1, 0.8, 0, 2)
        y = y + 58
    end
    for _, m in ipairs(mensajes) do
        local a = limitar(1 - (A.reloj - m.nace - 14) / 3, 0, 1)
        if a > 0 then
            local c = COLORES[m.color % #COLORES + 1]
            local w = ancho_letras(m.usuario .. ": ", 15, 1)
            caja(24, y, w + ancho_letras(m.texto, 15, 0) + 22, 24, 0.05, 0.05, 0.08, 0.6 * a, 6)
            letras(34, y + 4, m.usuario .. ":", 15, c[1], c[2], c[3], a, 1)
            letras(34 + w, y + 4, m.texto, 15, 1, 1, 1, a)
            y = y + 27
        end
    end
end

local function tecla(x, y, texto, que) -- "[Enter] elegir"; devuelve donde sigue
    local w = ancho_letras(texto, 13, 2) + 18
    caja(x, y, w, 24, 0.24, 0.22, 0.32, 1, 5)
    letras(x + w / 2, y + 5, texto, 13, 1, 1, 1, 1, 2, 1)
    letras(x + w + 8, y + 4, que, 14, 0.75, 0.74, 0.82)
    return x + w + 8 + ancho_letras(que, 14, 0) + 22
end

local function dibujar_menu(ancho)
    local w, fila_h, cabeza = 600, 50, 176
    local x = ancho / 2 - w / 2
    local alto = cabeza + 48
    for _, it in ipairs(menu.items) do alto = alto + fila_h + (it.grupo and 28 or 0) end
    local y0 = math.max(24, 500 - alto / 2)
    caja(x, y0, w, alto, 0.055, 0.05, 0.085, 0.96, 16)
    vise.ui.draw_rect_gradient(x * E, (y0 + 14) * E, w * E, 4 * E, 1, 0.24, 0.5, 1, 0.48, 0.24, 1, 1)
    vise.ui.draw_image("en_vivo_img/logo.png", (x + 22) * E, (y0 + 28) * E, 58 * LOGO * E, 58 * E, 1, 1, 1, 1)
    -- Estado del directo y dinero
    local estado = en_vivo and "EN VIVO" or "SIN DIRECTO"
    local we = ancho_letras(estado, 13, 2) + 20
    caja(x + w - 22 - we, y0 + 30, we, 24, en_vivo and 0.88 or 0.24, en_vivo and 0.1 or 0.22, en_vivo and 0.2 or 0.32, 1, 12)
    letras(x + w - 22 - we / 2, y0 + 35, estado, 13, 1, 1, 1, 1, 2, 1)
    letras(x + w - 22, y0 + 60, menu.saldo or "", 20, 0.5, 0.95, 0.6, 1, 2, 2)
    -- Numeros importantes
    letras(x + 24, y0 + 98, menu.titulo or "", 18, 1, 1, 1, 1, 2)
    local cq = "Calidad " .. (menu.calidad or 0) .. "/100 (" .. (menu.imagen or "") .. ")"
    letras(x + w - 22, y0 + 100, (menu.seguidores or "0") .. " seguidores   " .. cq, 14, 0.78, 0.76, 0.86, 1, 0, 2)
    -- Consejo
    caja(x + 18, y0 + 128, w - 36, 34, 0.48, 0.24, 1, 0.22, 8)
    caja(x + 18, y0 + 128, 4, 34, 0.62, 0.4, 1, 1, 2)
    letras(x + 34, y0 + 136, menu.guia or "", 15, 0.93, 0.89, 1, 1, 1)
    local y = y0 + cabeza
    for i, it in ipairs(menu.items) do
        if it.grupo then
            letras(x + 24, y + 6, it.grupo, 12, 0.98, 0.42, 0.62, 1, 2)
            y = y + 28
        end
        local si = i == menu.fila
        if si then
            caja(x + 12, y, w - 24, fila_h - 4, 0.8, 0.18, 0.46, 0.95, 10)
        end
        local tx = x + 26
        if it.icono then
            vise.ui.draw_image("en_vivo_img/m_" .. it.icono .. ".png", (x + 26) * E, (y + 10) * E, 26 * E, 26 * E, 1, 1, 1, si and 1 or 0.72)
            tx = x + 66
        end
        letras(tx, y + 4, it.texto, 17, 1, 1, 1, 1, si and 2 or 1)
        letras(tx, y + 26, it.nota or "", 13, si and 1 or 0.66, si and 0.92 or 0.65, si and 0.96 or 0.74)
        letras(x + w - 26, y + 13, it.derecha or "", 16, 1, 0.88, 0.55, 1, 2, 2)
        y = y + fila_h
    end
    local tx = tecla(x + 22, y + 10, "Enter / X", "elegir")
    tx = tecla(tx, y + 10, "Borrar / O", menu.pagina == "principal" and "cerrar" or "volver")
    letras(x + w - 22, y + 15, menu.fila .. "/" .. #menu.items, 13, 0.55, 0.54, 0.62, 1, 0, 2)
    -- Foto y rendimiento de la pieza elegida
    local it = menu.items[menu.fila]
    if it and it.imagen then
        local fx = x + w + 14
        caja(fx, y0, 384, 296, 0.055, 0.05, 0.085, 0.96, 16)
        vise.ui.draw_image("en_vivo_img/" .. it.imagen .. ".png", (fx + (it.mueble and 45 or 12)) * E, (y0 + 12) * E, (it.mueble and 293 or 360) * E, 220 * E, 1, 1, 1, 1)
        letras(fx + 16, y0 + 242, it.mueble and "Nivel" or "Rendimiento", 15, 0.8, 0.8, 0.86)
        for i = 1, NIVEL_MAX_PC do
            local lleno = i <= it.nivel
            caja(fx + 16 + (i - 1) * 89, y0 + 266, 82, 12, lleno and 0.95 or 0.22, lleno and 0.3 or 0.22, lleno and 0.5 or 0.27, 1, 4)
        end
    end
end

-- Cartel sobre un streamer que esta cerca, y lo que dice.
local function dibujar_vecino(ancho)
    local p = V.placa
    if not p then return end
    if p.x > 0.03 and p.x < 0.97 and p.y > 0.05 and p.y < 0.95 then
        local x, y = p.x * ancho, p.y * 1080
        local w1, w2 = ancho_letras("EN VIVO", 12, 2) + 14, ancho_letras(p.nombre, 15, 2) + 20
        local w3 = ancho_letras(p.viendo .. " viendo", 12, 0) + 12
        local w = w1 + w2 + w3
        caja(x - w / 2, y - 16, w, 30, 0.055, 0.05, 0.085, 0.86, 9)
        caja(x - w / 2 + 4, y - 11, w1 - 4, 20, 0.88, 0.1, 0.2, 1, 5)
        letras(x - w / 2 + 2 + w1 / 2, y - 8, "EN VIVO", 12, 1, 1, 1, 1, 2, 1)
        letras(x - w / 2 + w1 + 8, y - 10, p.nombre, 15, 1, 1, 1, 1, 2)
        letras(x + w / 2 - 10, y - 8, p.viendo .. " viendo", 12, 0.8, 0.78, 0.88, 1, 0, 2)
    end
    if V.frase and A.reloj < (V.frase_hasta or 0) then
        local w = ancho_letras(V.frase, 18, 0) + ancho_letras(p.nombre .. ":", 18, 2) + 44
        caja(ancho / 2 - w / 2, 826, w, 38, 0.055, 0.05, 0.085, 0.82, 9)
        letras(ancho / 2 - w / 2 + 16, 834, p.nombre .. ":", 18, 1, 0.5, 0.7, 1, 2)
        letras(ancho / 2 + w / 2 - 16, 834, V.frase, 18, 1, 1, 1, 1, 0, 2)
    end
end

local function dibujar_ayuda(ancho, alto)
    local t1, t2
    if modo.tipo == "colocar" then
        t1 = "COLOCAR SETUP: camina y mira donde lo quieres"
        t2 = "Izq/Der girar    Arr/Aba distancia    L1 o Shift + Arr/Aba altura    X o Enter poner    O o Borrar cancelar"
    else
        t1 = "MOVIENDO: " .. modo.lista[modo.n].nombre
        t2 = "R1 o Tab otra pieza    Cruceta o flechas mover    Cuadrado o Shift: girar y altura    Triangulo o Supr: original    X o Enter guardar"
    end
    caja(ancho / 2 - 520, alto - 130, 1040, 64, 0.05, 0.05, 0.08, 0.9)
    letras(ancho / 2, alto - 122, t1, 19, 1, 0.45, 0.62, 1, 2, 1)
    letras(ancho / 2, alto - 94, t2, 15, 1, 1, 1, 1, 0, 1)
end

local function dibujar_entrega(ancho)
    local e = entrega
    if e and e.paso == "mostrar" and e.carta then
        local p = e.lista[e.carta]
        caja(ancho / 2 - 210, 560, 420, 330, 0.05, 0.05, 0.08, 0.95, 14)
        letras(ancho / 2, 574, "UNBOXING", 22, 1, 0.62, 0.15, 1, 2, 1)
        local fw = p.modelo and 360 or 293
        vise.ui.draw_image("en_vivo_img/" .. (p.modelo or "p_" .. p.id .. p.nivel) .. ".png", (ancho / 2 - fw / 2) * E, 606 * E, fw * E, 220 * E, 1, 1, 1, 1)
        letras(ancho / 2, 842, p.nombre, 22, 1, 1, 1, 1, 2, 1)
        return
    end
    local titulo, detalle = texto_entrega()
    if not titulo then return end
    local x = ancho - 384
    caja(x, 210, 360, 78, 0.05, 0.05, 0.08, 0.88, 10)
    caja(x, 210, 6, 78, 1, 0.62, 0.15, 1, 3)
    vise.ui.draw_image("en_vivo_img/sahara_logo.png", (x + 20) * E, 215 * E, 62 * E, 18 * E, 1, 1, 1, 1)
    letras(x + 20, 235, titulo, 18, 1, 1, 1, 1, 1)
    if e and e.progreso then
        caja(x + 20, 266, 320, 10, 0.2, 0.2, 0.25, 1, 4)
        caja(x + 20, 266, math.max(4, 320 * e.progreso), 10, 1, 0.62, 0.15, 1, 4)
    else
        letras(x + 20, 261, detalle, 14, 0.8, 0.8, 0.86)
    end
end

local function dibujar_os()
    local W = OS.W
    local edad = A.reloj - (OS.nace or 0)
    if edad < 2.6 then -- arranque y bienvenida
        if edad < 1.6 then
            caja(0, 0, W, 1080, 0, 0, 0, limitar(edad * 5, 0, 1), 0)
            vise.ui.draw_image("en_vivo_img/ic_inicio.png", (W / 2 - 60) * E, 390 * E, 120 * E, 120 * E, 1, 1, 1, limitar(edad * 3 - 0.3, 0, 1))
            for i = 0, 4 do -- puntos que giran
                local g = edad * 5.5 - i * 0.42
                if edad > 0.35 then caja(W / 2 + math.sin(g) * 24 - 3, 690 - math.cos(g) * 24 - 3, 6, 6, 1, 1, 1, 0.95 - i * 0.13, 3) end
            end
        else
            vise.ui.draw_image("en_vivo_img/fondo" .. limitar(numero(G.fondo, 1), 1, 4) .. ".png", 0, 0, W * E, 1080 * E, 1, 1, 1, 1)
            caja(0, 0, W, 1080, 0, 0, 0, 0.45, 0)
            caja(W / 2 - 80, 360, 160, 160, 0.3, 0.45, 0.65, 1, 80)
            letras(W / 2, 392, "S", 72, 1, 1, 1, 1, 1, 1)
            letras(W / 2, 550, "Streamer", 30, 1, 1, 1, 1, 1, 1)
            letras(W / 2, 604, "Bienvenido", 20, 1, 1, 1, 0.9, 0, 1)
        end
        return
    end
    for _, d in ipairs(OS.lista) do
        local k = d[1]
        if k == 1 then caja(d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9], d[10])
        elseif k == 2 then letras(d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9], d[10], d[11])
        elseif k == 3 then vise.ui.draw_image(d[2], d[3] * E, d[4] * E, d[5] * E, d[6] * E, 1, 1, 1, 1)
        elseif k == 4 then
            if vise.ui.draw_rect_gradient(d[2] * E, d[3] * E, d[4] * E, d[5] * E, d[6], d[7], d[8], 1, d[9], d[10], d[11], 1, 1) == false then
                caja(d[2], d[3], d[4], d[5], d[9], d[10], d[11], 1, 0)
            end
        elseif k == 5 then
            local col = COLORES[d[7]]
            letras(d[2], d[3], d[4], 14, col[1], col[2], col[3], 1, 1)
            letras(d[2], d[3] + 19, d[5], d[6], 0.93, 0.93, 0.95)
        end
    end
    if OS.app:sub(1, 4) == "web:" and OS.web_visible then return end
    local b = OS.bajo_cursor()
    if b and b.w < W * 0.7 then
        caja(b.x, b.y, b.w, b.h, 1, 1, 1, 0.07, 5)
        vise.ui.draw_rect_outline(b.x * E, b.y * E, b.w * E, b.h * E, 1, 1, 1, 0.22, 5 * E, 1.5 * E)
    end
    if b and b.pista then -- para que sirve el icono
        local lw = ancho_letras(b.pista, 14, 1) + 24
        local px, py = limitar(b.x + b.w / 2 - lw / 2, 6, W - lw - 6), b.y > 540 and b.y - 40 or b.y + b.h + 8
        caja(px, py, lw, 30, 0.05, 0.05, 0.07, 0.96, 6)
        letras(px + lw / 2, py + 7, b.pista, 14, 1, 1, 1, 1, 1, 1)
    end
    vise.ui.draw_image("en_vivo_img/cursor.png", OS.cx * E, OS.cy * E, 22 * E, 32 * E, 1, 1, 1, 1)
end

local function dibujar_interaccion(ancho)
    local tr = INTER.trabajo
    if tr then
        caja(ancho / 2 - 200, 880, 400, 62, 0.05, 0.05, 0.08, 0.9, 10)
        letras(ancho / 2, 890, tr.texto, 18, 1, 1, 1, 1, 1, 1)
        caja(ancho / 2 - 180, 922, 360, 8, 0.22, 0.22, 0.27, 1, 4)
        caja(ancho / 2 - 180, 922, math.max(4, 360 * limitar(1 - (tr.hasta - A.reloj) / tr.total, 0, 1)), 8, 1, 0.45, 0.65, 1, 4)
        return
    end
    if OS.pendiente then
        local x = ancho / 2
        caja(x - 130, 836, 260, 40, 0.05, 0.05, 0.08, 0.88, 10)
        vise.ui.draw_image("en_vivo_img/ic_mipc.png", (x - 112) * E, 844 * E, 24 * E, 24 * E, 1, 1, 1, 1)
        letras(x + 12, 846, A.sentado and "Encendiendo la PC..." or "Sentandote...", 16, 1, 1, 1, 1, 1, 1)
        return
    end
    local texto = INTER.texto
    if not texto then return end
    local x, y = ancho / 2, 930
    if INTER.px and INTER.py and INTER.px > 0.05 and INTER.px < 0.95 and INTER.py > 0.08 and INTER.py < 0.9 then x, y = INTER.px * ancho, INTER.py * 1080 end
    local boton_txt = "G / Cuadrado"
    local w1, w2 = ancho_letras(boton_txt, 14, 2) + 20, ancho_letras(texto, 17, 1) + 24
    caja(x - (w1 + w2) / 2, y - 18, w1 + w2, 36, 0.05, 0.05, 0.08, 0.88, 9)
    caja(x - (w1 + w2) / 2 + 4, y - 14, w1 - 4, 28, 1, 0.35, 0.58, 1, 7)
    letras(x - (w1 + w2) / 2 + 2 + w1 / 2, y - 9, boton_txt, 14, 1, 1, 1, 1, 2, 1)
    letras(x - (w1 + w2) / 2 + w1 + 10, y - 11, texto, 17, 1, 1, 1, 1, 1)
    if A.sentado then
        local s = "Borrar o Circulo: levantarte"
        local w = ancho_letras(s, 15, 1) + 56
        caja(ancho / 2 - w / 2, 954, w, 32, 0.77, 0.17, 0.11, 0.9, 9)
        vise.ui.draw_image("en_vivo_img/u_levantar.png", (ancho / 2 - w / 2 + 10) * E, 958 * E, 24 * E, 24 * E, 1, 1, 1, 1)
        letras(ancho / 2 - w / 2 + 42, 961, s, 15, 1, 1, 1, 1, 1)
    end
end

-- Mision actual, abajo al centro.
function OS.guia.dibujar(ancho)
    local v = OS.guia.ver
    if not v then return end
    local num = v.n and v.n .. "/" .. #OS.guia.pasos or ""
    local w = math.max(ancho_letras(v.titulo, 19, 2) + ancho_letras(num, 14, 2) + 30, ancho_letras(v.detalle, 15, 0)) + 96
    local x, y = ancho / 2 - w / 2, 994
    caja(x, y, w, 64, 0.055, 0.05, 0.085, 0.88, 12)
    caja(x, y, 5, 64, v.hecho and 0.3 or 1, v.hecho and 0.9 or 0.35, v.hecho and 0.5 or 0.58, 1, 2)
    vise.ui.draw_image("en_vivo_img/" .. (v.hecho and "u_listo" or "u_mision") .. ".png", (x + 20) * E, (y + 14) * E, 36 * E, 36 * E, 1, 1, 1, 1)
    letras(x + 72, y + 10, v.titulo, 19, 1, 1, 1, 1, 2)
    letras(x + w - 20, y + 13, num, 14, 1, 0.5, 0.7, 1, 2, 2)
    letras(x + 72, y + 37, v.detalle, 15, v.hecho and 0.5 or 0.86, v.hecho and 0.95 or 0.84, v.hecho and 0.6 or 0.92)
    if v.avance then caja(x + 12, y + 60, (w - 24) * v.avance, 3, 1, 0.35, 0.58, 1, 1) end
end

vise.ui.on_hud(function()
    local w, h = vise.ui.viewport_size()
    if not w or w <= 0 or h <= 0 then w, h = 1920, 1080 end
    E = h / 1080
    local ancho, alto = w / E, 1080
    OS.W, OS.H = ancho, h
    if OS.abierto then
        dibujar_os()
        if A.aviso and A.reloj < A.aviso_hasta then
            local lw = ancho_letras(A.aviso, 17, 1) + 40
            caja(ancho - lw - 24, 100, lw, 42, 0.95, 0.4, 0.15, 0.96, 9)
            letras(ancho - lw / 2 - 24, 111, A.aviso, 17, 1, 1, 1, 1, 1, 1)
        end
        return
    end
    if en_vivo then dibujar_directo() end
    if alerta then
        caja(ancho / 2 - 220, 70, 440, 60, 0.45, 0.15, 0.65, 0.92, 12)
        letras(ancho / 2, 78, alerta.texto, 21, 1, 0.9, 0.45, 1, 2, 1)
        letras(ancho / 2, 104, alerta.frase, 15, 1, 1, 1, 1, 0, 1)
    end
    if not menu.abierto and not modo then dibujar_entrega(ancho) end
    if not menu.abierto and not modo then dibujar_vecino(ancho); dibujar_interaccion(ancho) end
    if not menu.abierto and not modo then OS.guia.dibujar(ancho) end
    if menu.abierto then dibujar_menu(ancho) end
    if modo then dibujar_ayuda(ancho, alto) end
    if A.aviso and A.reloj < A.aviso_hasta then
        local lw = ancho_letras(A.aviso, 17, 1) + 40
        local ya = menu.abierto and alto - 112 or alto - 190 -- debajo del menu
        caja(ancho / 2 - lw / 2, ya, lw, 38, 0.05, 0.05, 0.08, 0.9)
        letras(ancho / 2, ya + 9, A.aviso, 17, 1, 1, 1, 1, 1, 1)
    end
end)
