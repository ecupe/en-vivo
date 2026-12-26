-- ============================================================================
--  EN VIVO  -  mod de streamer para GTA VI (VISE)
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
--   8d. SISTEMA     ViceOS: escritorio y aplicaciones
--    9. BUCLE       lo que se repite en cada momento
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
        { "Silla comoda", 450, { { "prop_am_chair_office_06a", "suelo", 0, -0.75, PI } } },
        { "Silla ejecutiva", 1200, { { "prop_am_chair_office_sn42_01b", "suelo", 0, -0.75, PI } } },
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
local G = { seguidores = 0, ganado = 0, directos = 0, record = 0, retos = 0,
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
    repeat s, con = string.gsub(s, "^(%d+)(%d%d%d)", "%1.%2") until con == 0
    return "$" .. s
end

local function guardar()
    A.sucio = false
    A.guardar_en = A.reloj + 10
    local ok, bien = pcall(vise.storage.set, "progreso", G)
    if not ok or bien == false then registrar("no se pudo guardar el progreso") end
end

local function numero(v, defecto)
    if type(v) == "number" and v == v and v > -1e12 and v < 1e12 then return v end
    return defecto
end

local function cargar()
    local ok, d = pcall(vise.storage.get, "progreso")
    if ok and type(d) == "table" then
        for _, k in ipairs({ "seguidores", "ganado", "directos", "record", "retos", "fondo", "titulo", "record_juego" }) do G[k] = numero(d[k], 0) end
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

local function pedir_escena(n)
    soltar_escena()
    asiento = { n = n, hash = vise.joaat(ESCENAS[n]), paso = "cargar", hasta = A.reloj + 6 }
    local id = N("STREAMING::_REQUEST_SCENARIO_TYPE_FOR_PED", "h,u32,i32,i32->i32", A.ped, asiento.hash, 15, 0)
    if type(id) == "number" and id ~= 0 then asiento.recurso = id end
end

local function levantarse()
    if not A.sentado and not asiento then return end
    soltar_escena()
    asiento, A.sentado = nil, false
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
            N("TASK::TASK_START_SCENARIO_AT_POSITION", "h,u32,v3,f32,i32,b,b,u32,f32,b->", A.ped, asiento.hash,
                G.lugar.x + wx, G.lugar.y + wy, G.lugar.z + sz, G.lugar.h + sr, -1, false, false, 0, -1.0, false)
            asiento.paso, asiento.hasta = "comprobar", A.reloj + 6
        end
    elseif asiento then
        if usando_escena() then
            A.sentado, A.sentado_desde = true, A.reloj
            registrar("sentado con " .. ESCENAS[asiento.n])
            asiento.paso = "listo"
            local recurso = asiento.recurso
            asiento = nil
            if recurso then N("STREAMING::_REMOVE_SCENARIO_ASSET", "u32->b", recurso) end
        elseif A.reloj > asiento.hasta then
            if asiento.n < #ESCENAS then
                pedir_escena(asiento.n + 1)
            else
                soltar_escena()
                asiento = nil
                avisar("No pude sentarte: haz el directo de pie")
            end
        end
    elseif A.sentado and A.reloj > (A.revisar_asiento or 0) then
        A.revisar_asiento = A.reloj + 1
        if not usando_escena() then A.sentado = false end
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
    if persona then pedido = N("VISE::_CREATE_PED_TRACKED", "u64,v3,f32->u32", hash, x, y, z, rumbo)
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
                t.pedido, t.h = nil, h
                N("ENTITY::SET_ENTITY_AS_MISSION_ENTITY", "h,b,b->", h, true, true)
                if t.persona then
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
        accion = function() comprar(c) end })
end

local function armar_menu()
    local it = {}
    if menu.pagina == "principal" then
        table.insert(it, { texto = en_vivo and "Terminar directo" or "Empezar directo", nota = "Cerca del setup te sientas solo",
            accion = function() menu.abierto = false; if en_vivo then terminar_directo() else empezar_directo() end end })
        if G.lugar and distancia_setup() < AJUSTES.distancia_uso then
            table.insert(it, { texto = "Usar la PC", derecha = ">", nota = "Internet, TUICH, camara, tienda y mas", accion = function() OS.encender() end })
            table.insert(it, { texto = (A.sentado or asiento) and "Levantarme" or "Sentarme", nota = "Sentarte sin encender la PC",
                accion = function() menu.abierto = false; if A.sentado or asiento then levantarse() else sentarse() end end })
        end
        table.insert(it, { texto = G.lugar and "Mover todo el setup" or "Comprar y colocar setup",
            derecha = (not G.lugar and not G.pagado) and dinero_texto(AJUSTES.precio_setup) or "",
            nota = "Ponlo donde quieras, en cualquier casa", accion = empezar_colocar })
        if G.lugar then
            table.insert(it, { texto = "Mejorar equipo", derecha = ">", nota = "Mesa, silla, monitores, camara, microfono, luces",
                accion = function() ir_a("equipo") end })
            table.insert(it, { texto = "Mejorar la PC", derecha = ">", nota = "Menos lag y mejor imagen", accion = function() ir_a("pc") end })
            table.insert(it, { texto = "Mover pieza por pieza", nota = "Ajusta cada objeto y tu asiento", accion = empezar_ajustar })
            table.insert(it, { texto = "Guardar el setup", nota = "Lo quita de aqui. Conservas las mejoras",
                accion = function()
                    menu.abierto = false
                    levantarse()
                    quitar_todo()
                    G.lugar = nil
                    guardar()
                    avisar("Setup guardado: colocalo gratis cuando quieras")
                end })
        end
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
    menu.titulo = menu.pagina == "principal" and "EN VIVO" or (menu.pagina == "equipo" and "MEJORAR EQUIPO" or "MEJORAR LA PC")
    local q = math.floor(calidad_setup())
    menu.info = string.format("%d seguidores   Calidad %d/100 (%s)", G.seguidores, q, resolucion(q))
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
            ir_a((menu.pagina == "equipo" or menu.pagina == "pc") and "principal" or "pc")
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
    pagina = "monitor", escena = "camara", vista = 1, zoom = 0, giro = 0, alto = 0, filtro = 1, web_volumen = 1, silencio = false }
local INTER = { objetivo = nil, trabajo = nil, luces = 1 }
local J = { activo = false, y = 0, vy = 0, x = {}, puntos = 0, record = 0 } -- minijuego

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

local function del_setup(x, y, z)
    local wx, wy = girar(x, y, G.lugar.h)
    return G.lugar.x + wx, G.lugar.y + wy, G.lugar.z + z
end

local VISTAS = { "Webcam", "Lateral", "Desde atras" }
function CAM.directo(hueco)
    local y, _, arriba = CAM.monitor()
    local tx, ty, tz = CAM.cabeza()
    local angulo = 40 - OS.zoom * 6
    if OS.vista == 1 then
        local x0, y0, z0 = del_setup(OS.giro * 0.12, y - 0.06, arriba + 0.06 + OS.alto * 0.06)
        CAM.mirar(x0, y0, z0, tx, ty, tz - 0.06, angulo, hueco)
    elseif OS.vista == 2 then
        local x0, y0, z0 = del_setup(1.5 + OS.giro * 0.1, -0.9, 1.45 + OS.alto * 0.12)
        CAM.mirar(x0, y0, z0, tx, ty, tz - 0.15, angulo + 8, hueco)
    else
        local x0, y0, z0 = del_setup(0.65 + OS.giro * 0.15, -1.9, 1.75 + OS.alto * 0.12)
        local mx, my, mz = del_setup(0, 0.1, 0.95)
        CAM.mirar(x0, y0, z0, mx, my, mz, angulo + 14, hueco)
    end
end

-- 8d. SISTEMA DE LA PC -------------------------------------------------------
-- OS.armar prepara una lista de cosas para dibujar y botones; la pantalla solo la pinta.
local FONDOS = { { "Atardecer", 0.95, 0.35, 0.45, 0.25, 0.1, 0.4 }, { "Oceano", 0.1, 0.55, 0.75, 0.03, 0.1, 0.25 },
    { "Neon", 0.55, 0.1, 0.75, 0.04, 0.03, 0.12 }, { "Palmera", 0.2, 0.6, 0.4, 0.02, 0.12, 0.12 } }
local FILTROS = { { "Sin filtro" }, { "Calido", 1, 0.6, 0.2, 0.12 }, { "Frio", 0.2, 0.5, 1, 0.12 }, { "Neon", 1, 0.1, 0.7, 0.14 }, { "Cine", 0, 0, 0, 0 } }
local TITULOS = { "Primer directo, no se rian", "Probando el setup nuevo", "Hoy se rompe el record", "Charlando con el chat", "Road to socio de TUICH", "Noche tranquila en Vice City" }
local APPS = {
    { "web:google", "Internet", "G", 0.26, 0.52, 0.96 }, { "web:youtube", "YouTube", "YT", 0.9, 0.13, 0.13 },
    { "web:spotify", "Spotify", "SP", 0.11, 0.73, 0.33 }, { "tuich", "TUICH", "TU", 0.57, 0.27, 1 },
    { "camara", "Camara", "CAM", 0.95, 0.45, 0.25 }, { "juego", "Flamingo Run", "FR", 0.98, 0.4, 0.62 },
    { "sahara", "Sahara", "SH", 1, 0.62, 0.15 }, { "mipc", "Mi PC", "PC", 0.35, 0.42, 0.55 },
    { "ajustes", "Ajustes", "AJ", 0.45, 0.45, 0.5 }, { "apagar", "Apagar", "OFF", 0.75, 0.2, 0.25 } }
local NOMBRE_APP = {}
for _, a in ipairs(APPS) do NOMBRE_APP[a[1]] = a[2] end

local function c(x, y, w, h, r, g, b, a, redondo) table.insert(OS.lista, { 1, x, y, w, h, r, g, b, a or 1, redondo or 0 }) end
local function t(x, y, texto, tam, r, g, b, a, grosor, lado) table.insert(OS.lista, { 2, x, y, texto, tam, r or 1, g or 1, b or 1, a or 1, grosor or 0, lado or 0 }) end
local function img(nombre, x, y, w, h) table.insert(OS.lista, { 3, "en_vivo_img/" .. nombre .. ".png", x, y, w, h }) end
local function boton(x, y, w, h, texto, accion, r, g, b, tam)
    table.insert(OS.botones, { x = x, y = y, w = w, h = h, accion = accion })
    if texto then
        c(x, y, w, h, r or 0.2, g or 0.2, b or 0.27, 1, 8)
        t(x + w / 2, y + h / 2 - (tam or 17) * 0.62, texto, tam or 17, 1, 1, 1, 1, 1, 1)
    end
end

function OS.ir(app)
    if OS.app:sub(1, 4) == "web:" then OS.mandar({ cmd = "ocultar" }) end
    J.activo = false
    if app == "apagar" then OS.apagar(true); return end
    OS.app, OS.rehacer, OS.web_error = app, true, nil
    if app:sub(1, 4) == "web:" then
        if OS.web_listo then
            OS.web_pide = A.reloj
            OS.musica = true
            OS.enviado = nil
            OS.mandar({ cmd = "abrir", app = app:sub(5), x = 30 / OS.W, y = 100 / 1080, w = (OS.W - 60) / OS.W, h = 890 / 1080 })
        end
    end
end

function OS.encender()
    if OS.abierto or OS.pendiente or not G.lugar then return end
    if distancia_setup() > AJUSTES.distancia_uso + 0.5 then avisar("Acercate a tu setup"); return end
    menu.abierto = false
    OS.pendiente = A.reloj + 30
    if not A.sentado then sentarse() end
end

function OS.apagar(levantar)
    if not OS.abierto and not OS.pendiente then return end
    OS.pendiente = nil
    if OS.abierto then
        OS.mandar({ cmd = "ocultar" })
        OS.mandar({ cmd = "os", v = 0 })
    end
    OS.abierto, OS.app, J.activo, OS.lista, OS.botones, OS.hueco = false, "escritorio", false, {}, {}, nil
    CAM.quitar(levantar and 400 or 0)
    if levantar then levantarse() end
    A.no_accion = A.reloj + 0.3
end

-- Fondo de una aplicacion. Si hay hueco, por ahi se ve el juego (la camara).
function OS.marco(titulo, hueco)
    local W = OS.W
    OS.hueco = hueco
    if hueco then
        local x, y, w, h = hueco.x, hueco.y, hueco.w, hueco.h
        c(0, 0, W, y, 0.08, 0.08, 0.11)
        c(0, y + h, W, 1080 - y - h, 0.08, 0.08, 0.11)
        c(0, y, x, h, 0.08, 0.08, 0.11)
        c(x + w, y, W - x - w, h, 0.08, 0.08, 0.11)
    else
        c(0, 0, W, 1080, 0.08, 0.08, 0.11)
    end
    c(0, 40, W, 52, 0.13, 0.13, 0.18)
    t(30, 54, titulo, 21, 1, 1, 1, 1, 2)
    boton(W - 76, 47, 52, 38, "X", function() OS.ir("escritorio") end, 0.75, 0.2, 0.25)
end

function OS.barra()
    local W = OS.W
    c(0, 0, W, 40, 0.04, 0.04, 0.07)
    t(24, 9, "ViceOS", 18, 1, 0.5, 0.7, 1, 2)
    if en_vivo then
        c(W / 2 - 110, 6, 220, 28, 0.85, 0.12, 0.2, 1, 6)
        t(W / 2, 10, "EN VIVO   " .. espectadores .. " viendo", 16, 1, 1, 1, 1, 1, 1)
    end
    local red = ({ "Wifi del vecino", "300 Mbps", "1 Gbps", "10 Gbps" })[G.pc.internet] or ""
    t(W - 24, 10, red .. (OS.silencio and "    SILENCIO" or string.format("    Vol %d%%", math.floor(OS.web_volumen * 100 + 0.5))), 15, 0.8, 0.8, 0.86, 1, 0, 2)
end

local P = {} -- una funcion por aplicacion

function P.escritorio()
    local W = OS.W
    OS.hueco = nil
    local f = FONDOS[numero(G.fondo, 1)] or FONDOS[1]
    table.insert(OS.lista, { 4, 0, 0, W, 1080, f[2], f[3], f[4], f[5], f[6], f[7] })
    t(W - 60, 80, "Hola, creador", 34, 1, 1, 1, 0.95, 2, 2)
    t(W - 60, 126, G.seguidores .. " seguidores     " .. (A.saldo and dinero_texto(A.saldo) or ""), 19, 1, 1, 1, 0.85, 1, 2)
    local x0 = W / 2 - 5 * 105 * 1.5
    for i, a in ipairs(APPS) do
        local x, y = x0 + ((i - 1) % 5) * 315, 300 + math.floor((i - 1) / 5) * 290
        c(x + 62, y, 150, 150, a[4], a[5], a[6], 1, 32)
        t(x + 137, y + 48, a[3], 44, 1, 1, 1, 1, 2, 1)
        t(x + 137, y + 166, a[2], 21, 1, 1, 1, 1, 1, 1)
        boton(x + 32, y - 20, 210, 224, nil, function() OS.ir(a[1]) end)
    end
    t(W / 2, 1030, "Raton, flechas o stick para moverte     Clic, Enter o X para abrir     Borrar o Circulo para volver     Inicio para apagar", 16, 1, 1, 1, 0.75, 0, 1)
end

function P.web()
    local id = OS.app:sub(5)
    OS.marco(NOMBRE_APP[OS.app] or "Internet")
    local W = OS.W
    if not OS.web_listo then
        t(W / 2, 430, "Falta el complemento en-vivo-web.asi", 28, 1, 1, 1, 1, 2, 1)
        t(W / 2, 480, "Cierra el juego y vuelve a entrar para que se cargue", 19, 0.8, 0.8, 0.86, 1, 0, 1)
        return
    end
    c(30, 100, W - 60, 890, 0.12, 0.12, 0.16)
    t(W / 2, 480, OS.web_error or ("Abriendo " .. (NOMBRE_APP[OS.app] or id) .. "..."), 26, 1, 1, 1, 1, 1, 1)
    if OS.web_error then boton(W / 2 - 130, 540, 260, 54, "Reintentar", function() OS.ir(OS.app) end, 0.26, 0.5, 0.95) end
    boton(W / 2 - 230, 1006, 460, 48, "Volver al escritorio  (Inicio)", function() OS.ir("escritorio") end, 0.26, 0.4, 0.75)
    t(30, 1020, "Usa tu teclado y tu raton. La musica sigue sonando al volver.", 15, 0.75, 0.75, 0.82)
end

function OS.nuevo_titulo()
    G.titulo = numero(G.titulo, 1) % #TITULOS + 1
    A.sucio = true
    if en_vivo and cada("titulo", 60) then A.hype = limitar(A.hype + 0.1, 0, 1) end
end

function OS.video(h)
    local q = calidad_setup()
    if OS.escena == "camara" or OS.app == "camara" then
        local f = FILTROS[OS.filtro]
        if f[2] and f[5] > 0 then c(h.x, h.y, h.w, h.h, f[2], f[3], f[4], f[5]) end
        if f[1] == "Cine" then c(h.x, h.y, h.w, h.h * 0.11, 0, 0, 0); c(h.x, h.y + h.h * 0.89, h.w, h.h * 0.11, 0, 0, 0) end
        if G.niveles.camara == 0 then for i = 0, 26 do c(h.x, h.y + i * h.h / 27, h.w, 3, 0, 0, 0, 0.16) end end
    end
    if en_vivo then
        c(h.x + 16, h.y + 14, 104, 30, 0.88, 0.1, 0.16, 1, 6)
        t(h.x + 68, h.y + 19, "EN VIVO", 17, 1, 1, 1, 1, 2, 1)
        if A.lag > 0 then
            c(h.x, h.y, h.w, h.h, 0, 0, 0, 0.6)
            t(h.x + h.w / 2, h.y + h.h / 2 - 16, "Cargando...  LAG", 28, 1, 0.5, 0.4, 1, 2, 1)
        end
    end
    t(h.x + h.w - 16, h.y + 16, resolucion(q), 18, 1, 1, 1, 0.9, 2, 2)
end

function P.tuich()
    local W = OS.W
    local w = math.min(W - 520, 1290)
    local v = { x = 30, y = 108, w = w, h = math.floor(w * 9 / 16) }
    if v.h > 720 then v.h = 720 end
    local juego = OS.escena == "juego"
    local mini = { x = 30 + w - 380, y = 108 + v.h - 290, w = 370, h = 280 }
    OS.marco("TUICH", juego and mini or v)
    if juego then
        -- El hueco pequeno es la camara; alrededor va el juego.
        J.zona = { x = v.x, y = v.y, w = w - 390, h = v.h }
        c(v.x + w - 390, v.y, 390, v.h - 290, 0.16, 0.1, 0.25)
        t(v.x + w - 195, v.y + 40, "Flamingo Run", 26, 1, 0.6, 0.8, 1, 2, 1)
        t(v.x + w - 195, v.y + 84, "Record " .. numero(G.record_juego, 0), 19, 1, 1, 1, 1, 0, 1)
        boton(v.x, v.y, w - 390, v.h, nil, J.saltar)
    else
        J.zona, J.activo = nil, false
    end
    if not juego then OS.video(v) end
    -- Datos
    local y = v.y + v.h + 12
    t(v.x, y, TITULOS[numero(G.titulo, 1)] or TITULOS[1], 22, 1, 1, 1, 1, 2)
    local s = math.floor(A.sesion)
    local datos = en_vivo and string.format("%d viendo    %d:%02d    %s ganados    +%d seguidores", espectadores, math.floor(s / 60), s % 60, dinero_texto(A.ganado), A.nuevos)
        or string.format("Desconectado    %d seguidores    record %d viendo", G.seguidores, G.record)
    t(v.x, y + 30, datos, 17, 0.75, 0.75, 0.84)
    local bx, by, bw = v.x, y + 62, (w - 5 * 10) / 6
    local function b(i, texto, f, r, g, az) boton(bx + (i - 1) * (bw + 10), by, bw, 50, texto, f, r, g, az, 16) end
    b(1, en_vivo and "Terminar" or "Empezar directo", function() if en_vivo then terminar_directo("sigue sentado") else empezar_directo() end end, en_vivo and 0.75 or 0.57, en_vivo and 0.15 or 0.27, en_vivo and 0.2 or 0.95)
    b(2, "Cambiar titulo", OS.nuevo_titulo)
    b(3, juego and "Ver camara" or "Jugar", function() OS.escena = juego and "camara" or "juego" end)
    b(4, "Saludar", function()
        if not en_vivo then OS.nota = "Primero empieza el directo" elseif cada("saludo", 25) then reaccion("saludo", 5, 0.12); OS.nota = "Saludaste al chat" else OS.nota = "Acabas de saludar, espera un poco" end
        OS.nota_hasta = A.reloj + 4
    end)
    b(5, "Sorteo $200", function()
        OS.nota_hasta = A.reloj + 4
        if not en_vivo then OS.nota = "Primero empieza el directo"; return end
        if A.reloj < (OS.sorteo_en or 0) then OS.nota = "Espera un poco para otro sorteo"; return end
        if not cobrar(200) then OS.nota = "No te alcanza"; return end
        OS.sorteo_en = A.reloj + 90
        local n = 4 + math.floor(espectadores * 0.25)
        G.seguidores, A.nuevos, A.sucio = G.seguidores + n, A.nuevos + n, true
        reaccion("sorteo", 7, 0.4)
        OS.nota = "Gano " .. azar(USUARIOS) .. "!   +" .. n .. " seguidores"
    end)
    b(6, "Poner anuncio", function()
        OS.nota_hasta = A.reloj + 4
        if not en_vivo then OS.nota = "Primero empieza el directo"; return end
        if A.reloj < (OS.anuncio_en or 0) then OS.nota = "Aun no puedes poner otro anuncio"; return end
        if espectadores < 5 then OS.nota = "Necesitas al menos 5 espectadores"; return end
        OS.anuncio_en = A.reloj + 120
        local n = math.max(5, math.floor(espectadores * 0.8))
        ganar(n)
        A.exacto = A.exacto * 0.85
        reaccion("anuncio", 4, -0.05)
        OS.nota = "Anuncio: +" .. dinero_texto(n) .. ", pero se fue gente"
    end)
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(v.x + w, y + 2, OS.nota, 18, 1, 0.85, 0.4, 1, 1, 2) end
    -- Chat
    local x, cw = v.x + w + 20, W - w - 80
    c(x, 108, cw, 860, 0.11, 0.11, 0.15, 1, 10)
    t(x + cw / 2, 120, "CHAT DEL DIRECTO", 16, 0.8, 0.8, 0.88, 1, 2, 1)
    local cy = 156
    if alerta then
        c(x + 10, cy, cw - 20, 62, 0.45, 0.15, 0.65, 1, 8)
        t(x + 24, cy + 8, alerta.texto, 17, 1, 0.9, 0.45, 1, 2)
        t(x + 24, cy + 34, alerta.frase, 15)
    end
    cy = cy + 74
    if reto then
        c(x + 10, cy, cw - 20, 56, 0.3, 0.12, 0.48, 1, 8)
        t(x + 24, cy + 6, "RETO: " .. reto.texto, 16, 1, 1, 1, 1, 1)
        t(x + 24, cy + 30, dinero_texto(reto.premio) .. "     quedan " .. math.max(0, math.floor(reto.fin - A.reloj)) .. " s", 14, 1, 0.85, 0.4)
    end
    cy = cy + 68
    if not en_vivo then t(x + cw / 2, 520, "El chat aparece cuando estes en vivo", 17, 0.6, 0.6, 0.68, 1, 0, 1) end
    for _, m in ipairs(mensajes) do
        if en_vivo then
            local k = m.color % 6 + 1
            table.insert(OS.lista, { 5, x + 18, cy, m.usuario .. ":", m.texto, 17, k })
            cy = cy + 52
        end
    end
end

function P.camara()
    local W = OS.W
    local v = { x = 30, y = 108, w = W - 400, h = 860 }
    OS.marco("Camara  -  " .. ((CATALOGO.por_id.camara.niveles[G.niveles.camara] or { "Webcam integrada" })[1]), v)
    OS.video(v)
    if A.reloj % 1.4 < 0.8 then c(v.x + v.w / 2 - 44, v.y + 18, 14, 14, 1, 0.15, 0.15, 1, 7) end
    t(v.x + v.w / 2 - 22, v.y + 15, "CAM", 17, 1, 1, 1, 0.9, 2)
    local x, w, y = W - 350, 320, 108
    local function b(texto, f, r, g, az) boton(x, y, w, 58, texto, f, r, g, az); y = y + 68 end
    local function par(t1, f1, t2, f2) boton(x, y, w / 2 - 5, 58, t1, f1); boton(x + w / 2 + 5, y, w / 2 - 5, 58, t2, f2); y = y + 68 end
    b("Vista: " .. VISTAS[OS.vista], function() OS.vista = OS.vista % #VISTAS + 1; OS.giro, OS.alto = 0, 0 end, 0.57, 0.27, 0.95)
    b("Filtro: " .. FILTROS[OS.filtro][1], function() OS.filtro = OS.filtro % #FILTROS + 1 end)
    local tope = 1 + G.niveles.camara
    par("Acercar", function()
        if OS.zoom < tope then OS.zoom = OS.zoom + 1 else OS.nota, OS.nota_hasta = "Una camara mejor acerca mas", A.reloj + 4 end
    end, "Alejar", function() OS.zoom = math.max(-2, OS.zoom - 1) end)
    par("Izquierda", function() OS.giro = math.max(-3, OS.giro - 1) end, "Derecha", function() OS.giro = math.min(3, OS.giro + 1) end)
    par("Subir", function() OS.alto = math.min(4, OS.alto + 1) end, "Bajar", function() OS.alto = math.max(-3, OS.alto - 1) end)
    b("Centrar", function() OS.zoom, OS.giro, OS.alto = 0, 0, 0 end)
    b("Luz: " .. (G.niveles.luces > 0 and LUCES[INTER.luces][1] or "compra luces"), function() if G.niveles.luces > 0 then INTER.luces = INTER.luces % #LUCES + 1 else OS.ir("sahara"); OS.pagina = "luces" end end)
    b(en_vivo and "Ir a tu directo" or "Transmitir con esta camara", function() if not en_vivo then empezar_directo() end; OS.escena = "camara"; OS.ir("tuich") end, 0.8, 0.15, 0.25)
    if OS.nota and A.reloj < (OS.nota_hasta or 0) then t(x + w / 2, y + 10, OS.nota, 16, 1, 0.85, 0.4, 1, 1, 1) end
end

function P.sahara()
    local W = OS.W
    OS.marco("Sahara  -  todo llega a tu puerta")
    t(W - 110, 56, A.saldo and dinero_texto(A.saldo) or "", 20, 0.5, 0.95, 0.55, 1, 2, 2)
    local y = 112
    local function pestana(e)
        local si = OS.pagina == e.id
        boton(30, y, 280, 58, e.nombre, function() OS.pagina = e.id end, si and 0.95 or 0.18, si and 0.5 or 0.18, si and 0.1 or 0.24)
        y = y + 66
    end
    for _, e in ipairs(CATALOGO) do pestana(e) end
    for _, e in ipairs(COMPONENTES) do pestana(e) end
    local x0, cw = 340, (W - 340 - 30 - 40) / 3
    local mueble = CATALOGO.por_id[OS.pagina]
    if mueble then
        for i, n in ipairs(mueble.niveles) do
            local yy = 112 + (i - 1) * 150
            local tengo, sig = G.niveles[mueble.id] >= i, G.niveles[mueble.id] + 1 == i
            local viene = pedido_en_camino(mueble.id)
            c(x0, yy, W - x0 - 30, 136, 0.13, 0.13, 0.18, 1, 12)
            t(x0 + 28, yy + 28, n[1], 26, 1, 1, 1, 1, 2)
            t(x0 + 28, yy + 74, tengo and "Ya es tuyo" or (sig and "Entrega de Sahara incluida" or "Compra antes el nivel anterior"), 17, 0.75, 0.75, 0.82)
            if tengo then t(W - 60, yy + 52, "TUYO", 22, 0.5, 0.95, 0.55, 1, 2, 2)
            elseif sig then
                boton(W - 330, yy + 38, 270, 60, viene and "En camino" or ("Pedir  " .. dinero_texto(n[2])), function() comprar_mueble(mueble) end, viene and 0.3 or 0.95, viene and 0.3 or 0.5, viene and 0.35 or 0.1, 20)
            else t(W - 60, yy + 52, dinero_texto(n[2]), 22, 0.5, 0.5, 0.56, 1, 1, 2) end
        end
    end
    for _, e in ipairs(COMPONENTES) do
        if e.id == OS.pagina then
            for i, m in ipairs(e.modelos) do
                local x, yy = x0 + ((i - 1) % 3) * (cw + 20), 108 + math.floor((i - 1) / 3) * 316
                local puesto, viene = G.modelos[e.id] == m[1], pedido_en_camino(e.id)
                c(x, yy, cw, 304, 0.13, 0.13, 0.18, 1, 12)
                local iw = math.min(cw - 24, 290)
                img(m[1], x + (cw - iw) / 2, yy + 10, iw, iw * 220 / 360)
                t(x + 16, yy + 194, m[2], 18, 1, 1, 1, 1, 2)
                for k = 1, NIVEL_MAX_PC do c(x + 16 + (k - 1) * 46, yy + 224, 40, 8, k <= m[3] and 0.95 or 0.25, k <= m[3] and 0.5 or 0.25, k <= m[3] and 0.1 or 0.3, 1, 3) end
                local texto = puesto and "Instalado" or (viene and viene.modelo == m[1] and "En camino") or (m[3] < G.pc[e.id] and "El tuyo es mejor") or ("Pedir  " .. dinero_texto(m[4]))
                local venta = texto:sub(1, 5) == "Pedir"
                boton(x + 16, yy + 244, cw - 32, 46, texto, function() comprar_componente(e, m) end, venta and 0.95 or 0.25, venta and 0.5 or 0.25, venta and 0.1 or 0.3)
            end
        end
    end
end

function P.mipc()
    local W = OS.W
    OS.marco("Mi PC")
    local x, y = W / 2 - 620, 130
    for i, e in ipairs(COMPONENTES) do
        local puesto
        for _, m in ipairs(e.modelos) do if m[1] == G.modelos[e.id] then puesto = m end end
        local xx, yy = x + ((i - 1) % 2) * 630, y + math.floor((i - 1) / 2) * 190
        c(xx, yy, 610, 172, 0.13, 0.13, 0.18, 1, 12)
        img(puesto[1], xx + 14, yy + 14, 234, 143)
        t(xx + 270, yy + 26, e.nombre, 16, 0.75, 0.75, 0.82)
        t(xx + 270, yy + 50, puesto[2], 21, 1, 1, 1, 1, 2)
        boton(xx + 270, yy + 104, 200, 46, "Mejorar", function() OS.pagina = e.id; OS.ir("sahara") end, 0.95, 0.5, 0.1)
    end
    local q = math.floor(calidad_setup())
    c(x, 530, 1240, 250, 0.13, 0.13, 0.18, 1, 12)
    t(x + 30, 552, "Calidad del setup  " .. q .. "/100   (" .. resolucion(q) .. ")", 24, 1, 1, 1, 1, 2)
    c(x + 30, 600, 1180, 20, 0.25, 0.25, 0.3, 1, 8)
    c(x + 30, 600, math.max(10, 11.8 * q), 20, 0.95, 0.35, 0.6, 1, 8)
    t(x + 30, 644, string.format("Seguidores %d      Directos %d      Record %d viendo      Retos %d      Ganado %s", G.seguidores, G.directos, G.record, G.retos, dinero_texto(G.ganado)), 19, 0.85, 0.85, 0.9)
    t(x + 30, 690, (A.pc_limpia or 0) > A.reloj and "PC limpia: menos lag" or "La PC tiene polvo: levantate y limpia la torre", 18, 1, 0.85, 0.4)
    t(x + 30, 724, (A.mesa_limpia or 0) > A.reloj and "Mesa ordenada: mejor imagen" or "La mesa esta desordenada: puedes ordenarla", 18, 1, 0.85, 0.4)
end

function P.ajustes()
    local W = OS.W
    OS.marco("Ajustes")
    local x, y = W / 2 - 400, 140
    local function fila(nombre, valor, b1, f1, b2, f2)
        c(x, y, 800, 90, 0.13, 0.13, 0.18, 1, 12)
        t(x + 28, y + 18, nombre, 20, 1, 1, 1, 1, 2)
        t(x + 28, y + 50, valor, 16, 0.75, 0.75, 0.82)
        boton(x + 440, y + 20, 160, 50, b1, f1)
        if b2 then boton(x + 616, y + 20, 160, 50, b2, f2) end
        y = y + 104
    end
    local n = numero(G.fondo, 1)
    fila("Fondo de pantalla", (FONDOS[n] or FONDOS[1])[1], "Cambiar", function() G.fondo = n % #FONDOS + 1; A.sucio = true end)
    fila("Volumen", math.floor(OS.web_volumen * 100 + 0.5) .. "%", "Bajar", function() OS.web_volumen = limitar(OS.web_volumen - 0.1, 0, 1) end,
        "Subir", function() OS.web_volumen = limitar(OS.web_volumen + 0.1, 0, 1) end)
    fila("Altavoces", OS.silencio and "En silencio" or ((CATALOGO.por_id.altavoces.niveles[G.niveles.altavoces] or { "Los del monitor" })[1]), OS.silencio and "Activar" or "Silenciar",
        function() OS.silencio = not OS.silencio end)
    fila("Navegador", OS.web_listo and "Listo" or "Falta el complemento", "Cerrar todo", function() OS.mandar({ cmd = "cerrar" }); OS.musica = false end)
    fila("Apagar la PC", "Te levantas de la silla", "Apagar", function() OS.apagar(true) end)
end

-- Minijuego: un flamenco que salta sillas de playa.
function J.saltar()
    if not J.activo then
        J.activo, J.y, J.vy, J.x, J.puntos, J.siguiente = true, 0, 0, {}, 0, 0.8
        J.perdio = false
    elseif J.y <= 0.001 then J.vy = 2.5 end
end
function J.atender(dt)
    if not J.activo then return end
    J.vy = J.vy - 6.8 * dt
    J.y = math.max(0, J.y + J.vy * dt)
    if J.y == 0 and J.vy < 0 then J.vy = 0 end
    local v = 0.55 + math.min(0.5, J.puntos * 0.012)
    J.siguiente = J.siguiente - dt
    if J.siguiente <= 0 then
        table.insert(J.x, { x = 1.05, h = 0.11 + math.random() * 0.09 })
        J.siguiente = 0.95 + math.random() * 0.9
    end
    for i = #J.x, 1, -1 do
        local o = J.x[i]
        o.x = o.x - v * dt
        if o.x < 0.18 and o.x > 0.12 and J.y < o.h then
            J.activo, J.perdio = false, true
            if J.puntos > numero(G.record_juego, 0) then G.record_juego = J.puntos; A.sucio = true end
            if en_vivo and cada("perdio", 6) then reaccion("fallo", 3, 0.08) end
            return
        end
        if o.x < -0.05 then
            table.remove(J.x, i)
            J.puntos = J.puntos + 1
            if J.puntos % 10 == 0 and en_vivo then reaccion("jugada", 4, 0.25) end
        end
    end
end

function P.juego()
    local W = OS.W
    OS.marco("Flamingo Run")
    J.zona = { x = 30, y = 108, w = W - 60, h = 860 }
    boton(30, 108, W - 60, 860, nil, J.saltar)
    t(W / 2, 1000, "Clic, Enter o X para saltar        Record " .. numero(G.record_juego, 0), 19, 0.8, 0.8, 0.86, 1, 0, 1)
end

function OS.armar()
    OS.lista, OS.botones = {}, {}
    local app = OS.app:sub(1, 4) == "web:" and "web" or OS.app
    if app ~= "juego" and app ~= "tuich" then J.zona = nil end
    P[app]()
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
        if menu.abierto or modo or A.muerto_ahora or distancia_setup() > 5 then OS.pendiente = nil; CAM.quitar(0); return end
        bloquear_botones()
        if A.sentado or (not asiento and A.reloj > OS.pendiente - 29) then
            if A.sentado and A.reloj < (A.sentado_desde or 0) + 1.2 then return end
            if not OS.acercando then
                OS.acercando = A.reloj + 1.3
                A.saldo = mover_dinero(0)
            end
            -- La vista se acerca al monitor antes de encender.
            local y, z = CAM.monitor()
            local x0, y0, z0 = del_setup(0, y - 0.55, z)
            local tx, ty, tz = del_setup(0, y, z)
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
    if A.reloj < OS.nace + 1.6 then OS.raton = nil; return end -- pantalla de arranque
    if vise.input.just_pressed(AJUSTES.tecla_menu) then
        if OS.app:sub(1, 4) == "web:" then OS.ir("escritorio") else OS.apagar(true); return end
    end
    local web = OS.app:sub(1, 4) == "web:" and OS.web_visible
    local ex, ey = vise.input.pad_axis("LX"), vise.input.pad_axis("LY")
    if web then
        -- El mando mueve el raton real sobre la pagina.
        if math.abs(ex) + math.abs(ey) > 0.08 then OS.mandar({ cmd = "mover", x = ex * math.abs(ex) * 1300 * dt, y = -ey * math.abs(ey) * 1300 * dt }) end
        local ry = vise.input.pad_axis("RY")
        if math.abs(ry) > 0.15 and cada("rueda", 0.05) then OS.mandar({ cmd = "rueda", v = ry * 90 }) end
        if vise.input.pad_just_pressed("CROSS") then OS.mandar({ cmd = "clic" }) end
        if vise.input.pad_just_pressed("CIRCLE") then OS.ir("escritorio") end
    else
        if math.abs(ex) + math.abs(ey) > 0.08 then OS.cx, OS.cy = OS.cx + ex * math.abs(ex) * 1500 * dt, OS.cy - ey * math.abs(ey) * 1500 * dt end
        local clic = pulsa("ENTER", "CROSS") or vise.input.just_pressed("SPACE")
        if OS.raton then
            OS.cx, OS.cy = OS.cx + OS.raton.dx, OS.cy + OS.raton.dy
            clic = clic or OS.raton.clic > 0
            OS.raton = nil
        end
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
            if OS.app == "escritorio" then OS.apagar(true); return end
            OS.ir("escritorio")
        end
    end
    J.atender(dt)
    if OS.rehacer or A.reloj > (OS.proximo or 0) then OS.armar() end
    if OS.hueco and (OS.app == "tuich" or OS.app == "camara") then CAM.directo(OS.hueco) end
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
        if type(m.error) == "string" then OS.web_error = m.error end
        if m.visible ~= nil then
            local antes = OS.web_visible
            OS.web_visible = m.visible == true
            -- Se cerro desde el navegador (Inicio, clic fuera o la X): vuelve al escritorio.
            if antes and not OS.web_visible and not OS.web_error and OS.app:sub(1, 4) == "web:" and A.reloj > (OS.web_pide or 0) + 0.5 then
                OS.app, OS.rehacer = "escritorio", true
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
    if A.ped and A.ped ~= ped then A.sentado, asiento = false, nil; cancelar_entrega(); INTER.trabajo = nil; OS.apagar(false) end -- cambiaste de personaje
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

-- 10. PANTALLA ---------------------------------------------------------------
-- Aqui solo se dibuja: las funciones del juego no se pueden usar en esta parte.
local COLORES = { { 1, 0.45, 0.65 }, { 0.4, 0.85, 1 }, { 1, 0.8, 0.35 }, { 0.55, 1, 0.6 }, { 0.8, 0.6, 1 }, { 1, 0.6, 0.4 } }
local E = 1 -- escala segun tu pantalla

local function caja(x, y, w, h, r, g, b, a, redondo)
    vise.ui.draw_rect(x * E, y * E, w * E, h * E, r, g, b, a, (redondo or 8) * E)
end
local function letras(x, y, t, tam, r, g, b, a, grosor, lado)
    if vise.ui.draw_text_px(x * E, y * E, t, tam * E, r, g, b, a or 1, grosor or 0, lado or 0) == false then
        vise.ui.draw_text(x * E, y * E, t, r, g, b, a or 1)
    end
end
local function ancho_letras(t, tam, grosor)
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

local function dibujar_menu(ancho)
    local x, w = ancho / 2 - 260, 520
    local alto = 120 + #menu.items * 34 + 34
    caja(x, 150, w, alto, 0.05, 0.05, 0.08, 0.93, 12)
    letras(x + 24, 166, menu.titulo or "", 24, 1, 0.4, 0.6, 1, 2)
    letras(x + w - 24, 170, menu.saldo or "", 18, 0.5, 0.95, 0.55, 1, 1, 2)
    letras(x + 24, 200, menu.info or "", 15, 0.75, 0.75, 0.82)
    for i, it in ipairs(menu.items) do
        local y = 230 + (i - 1) * 34
        if i == menu.fila then caja(x + 12, y, w - 24, 32, 0.85, 0.2, 0.42, 0.9, 6) end
        letras(x + 24, y + 7, it.texto, 17, 1, 1, 1, 1, i == menu.fila and 1 or 0)
        letras(x + w - 24, y + 7, it.derecha or "", 17, 1, 0.9, 0.55, 1, 1, 2)
    end
    local it = menu.items[menu.fila]
    local pie = 230 + #menu.items * 34 + 10
    letras(x + 24, pie, it and it.nota or "", 15, 0.8, 0.8, 0.86)
    letras(x + w - 24, pie, "X / Enter elegir     O / Borrar volver", 13, 0.55, 0.55, 0.62, 1, 0, 2)
    -- Foto y rendimiento de la pieza elegida
    if it and it.imagen then
        local fx = x + w + 14
        caja(fx, 150, 384, 296, 0.05, 0.05, 0.08, 0.93, 12)
        vise.ui.draw_image("en_vivo_img/" .. it.imagen .. ".png", (fx + 12) * E, 162 * E, 360 * E, 220 * E, 1, 1, 1, 1)
        letras(fx + 16, 392, "Rendimiento", 15, 0.8, 0.8, 0.86)
        for i = 1, NIVEL_MAX_PC do
            local lleno = i <= it.nivel
            caja(fx + 16 + (i - 1) * 89, 416, 82, 12, lleno and 0.95 or 0.22, lleno and 0.3 or 0.22, lleno and 0.5 or 0.27, 1, 4)
        end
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
        caja(ancho / 2 - 210, 560, 420, p.modelo and 330 or 120, 0.05, 0.05, 0.08, 0.95, 14)
        letras(ancho / 2, 574, "UNBOXING", 22, 1, 0.62, 0.15, 1, 2, 1)
        if p.modelo then vise.ui.draw_image("en_vivo_img/" .. p.modelo .. ".png", (ancho / 2 - 180) * E, 606 * E, 360 * E, 220 * E, 1, 1, 1, 1) end
        letras(ancho / 2, p.modelo and 842 or 624, p.nombre, 22, 1, 1, 1, 1, 2, 1)
        return
    end
    local titulo, detalle = texto_entrega()
    if not titulo then return end
    local x = ancho - 384
    caja(x, 210, 360, 78, 0.05, 0.05, 0.08, 0.88, 10)
    caja(x, 210, 6, 78, 1, 0.62, 0.15, 1, 3)
    letras(x + 20, 218, "SAHARA", 13, 1, 0.62, 0.15, 1, 2)
    letras(x + 20, 235, titulo, 18, 1, 1, 1, 1, 1)
    if e and e.progreso then
        caja(x + 20, 266, 320, 10, 0.2, 0.2, 0.25, 1, 4)
        caja(x + 20, 266, math.max(4, 320 * e.progreso), 10, 1, 0.62, 0.15, 1, 4)
    else
        letras(x + 20, 261, detalle, 14, 0.8, 0.8, 0.86)
    end
end

local function dibujar_juego()
    local z = J.zona
    if not z then return end
    if vise.ui.draw_rect_gradient(z.x * E, z.y * E, z.w * E, z.h * E, 1, 0.55, 0.45, 1, 0.4, 0.2, 0.55, 1, 1) == false then caja(z.x, z.y, z.w, z.h, 0.7, 0.35, 0.5, 1, 0) end
    local suelo = z.y + z.h * 0.82
    caja(z.x, suelo, z.w, z.h * 0.18, 0.93, 0.8, 0.55, 1, 0)
    caja(z.x + z.w * 0.72, z.y + z.h * 0.12, 110, 110, 1, 0.85, 0.5, 1, 55)
    local fx, fy = z.x + z.w * 0.15, suelo - J.y * z.h
    caja(fx - 26, fy - 74, 54, 34, 1, 0.42, 0.62, 1, 17) -- flamenco
    caja(fx + 18, fy - 112, 10, 56, 1, 0.42, 0.62, 1, 5)
    caja(fx + 14, fy - 122, 26, 20, 1, 0.5, 0.68, 1, 9)
    caja(fx + 36, fy - 114, 14, 8, 0.15, 0.1, 0.12, 1, 3)
    caja(fx - 6, fy - 42, 5, 42, 0.95, 0.5, 0.4, 1, 2)
    caja(fx + 8, fy - 42, 5, 42, 0.95, 0.5, 0.4, 1, 2)
    for _, o in ipairs(J.x) do
        local h = o.h * z.h
        if o.x > 0.02 and o.x < 0.97 then caja(z.x + o.x * z.w - 20, suelo - h, 40, h, 0.2, 0.65, 0.75, 1, 6) end
    end
    letras(z.x + 24, z.y + 18, "Puntos " .. J.puntos, 26, 1, 1, 1, 1, 2)
    if not J.activo then
        letras(z.x + z.w / 2, z.y + z.h * 0.36, J.perdio and "Chocaste. Otra vez?" or "Pulsa para empezar", 34, 1, 1, 1, 1, 2, 1)
    end
end

local function dibujar_os()
    local W = OS.W
    local edad = A.reloj - (OS.nace or 0)
    if edad < 1.6 then -- arranque
        caja(0, 0, W, 1080, 0.02, 0.02, 0.04, limitar(edad * 4, 0, 1), 0)
        letras(W / 2, 460, "ViceOS", 64, 1, 0.45, 0.65, limitar(edad * 2, 0, 1), 2, 1)
        caja(W / 2 - 160, 570, 320, 8, 0.2, 0.2, 0.25, 1, 4)
        caja(W / 2 - 160, 570, math.max(8, 320 * limitar(edad / 1.5, 0, 1)), 8, 1, 0.45, 0.65, 1, 4)
        return
    end
    for _, d in ipairs(OS.lista) do
        local k = d[1]
        if k == 1 then caja(d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9], d[10])
        elseif k == 2 then letras(d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9], d[10], d[11])
        elseif k == 3 then vise.ui.draw_image(d[2], d[3] * E, d[4] * E, d[5] * E, d[6] * E, 1, 1, 1, 1)
        elseif k == 4 then
            if vise.ui.draw_rect_gradient(d[2], d[3], d[4] * E, d[5] * E, d[6], d[7], d[8], 1, d[9], d[10], d[11], 1, 1) == false then
                caja(d[2], d[3], d[4], d[5], d[9], d[10], d[11], 1, 0)
            end
        elseif k == 5 then
            local col = COLORES[d[7]]
            letras(d[2], d[3], d[4], 15, col[1], col[2], col[3], 1, 2)
            letras(d[2], d[3] + 21, d[5], d[6], 1, 1, 1)
        end
    end
    dibujar_juego()
    if OS.app:sub(1, 4) == "web:" and OS.web_visible then return end
    local b = OS.bajo_cursor()
    if b and not (J.zona and b.accion == J.saltar) then vise.ui.draw_rect_outline(b.x * E, b.y * E, b.w * E, b.h * E, 1, 1, 1, 0.9, 8 * E, 3 * E) end
    local x, y = OS.cx, OS.cy
    for i = 0, 11 do -- flecha del raton
        local l = 2 + i * 1.3
        caja(x - 1, y + i * 2 - 1, l + 3, 4, 0, 0, 0, 0.9, 0)
    end
    for i = 0, 10 do caja(x, y + i * 2, 1 + i * 1.3, 2, 1, 1, 1, 1, 0) end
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
    if OS.pendiente then return end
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
    if A.sentado then letras(ancho / 2, 960, "Borrar o Circulo para levantarte", 15, 1, 1, 1, 0.8, 0, 1) end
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
    if not menu.abierto and not modo then dibujar_interaccion(ancho) end
    if menu.abierto then dibujar_menu(ancho) end
    if modo then dibujar_ayuda(ancho, alto) end
    if A.aviso and A.reloj < A.aviso_hasta then
        local lw = ancho_letras(A.aviso, 17, 1) + 40
        caja(ancho / 2 - lw / 2, alto - 190, lw, 38, 0.05, 0.05, 0.08, 0.9)
        letras(ancho / 2, alto - 181, A.aviso, 17, 1, 1, 1, 1, 1, 1)
    end
end)
