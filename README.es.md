# EN VIVO – vida de streamer para el modo historia de GTA VI

*[Read in English](README.md)*

**EN VIVO** es un mod de un jugador para GTA VI. Pon un escritorio en cualquier casa, mejóralo pieza por pieza y transmite para un chat que reacciona a lo que haces.

> **Estado: versión temprana.**
> - El mod se probó con un simulador, fuera del juego.
> - El escritorio de la PC, sus juegos, los directos de NPC, la webcam y el navegador **todavía no se han comprobado dentro del juego**. Puede haber fallos ahí.
> - Los textos dentro del juego salen en **inglés**. También están en **español**: menú > **Language**.

## Qué puedes hacer

- **Tu setup donde quieras.** Compra un escritorio básico ($600 de dinero del juego), colócalo en cualquier casa y mueve cada pieza o tu asiento por separado.
- **Mejorar el equipo.** Mesa, silla, monitores, teclado y mouse, cámara, micrófono, luces y altavoces.
- **Mejorar la PC.** Procesador, tarjeta gráfica, RAM e internet. Una PC mejor da menos lag y más calidad al directo.
- **Entregas.** Un repartidor trae tus pedidos. Abre la caja, mira qué llegó e instálalo con una animación.
- **Directos.** Espectadores, seguidores, chat, donaciones y retos con tiempo. El chat reacciona a choques, policía, saltos, disparos y más. Transmite desde la mesa o por la ciudad.
- **PC dentro del juego.** Un escritorio con barra de tareas, menú inicio, reloj (la hora de Vice City) y fondos. Aplicaciones: directos, webcam con vistas y filtros, tienda, información del sistema y configuración.
- **Juegos 3D en el monitor.** La aplicación JoySystem abre juegos web gratis en la ventana del navegador: [Zombie Town](https://www.adityabawankule.io/play/zombie-town) de Aditya Bawankule, [HexGL](https://hexgl.bkcore.com/) de BKcore, [Slow Roads](https://slowroads.io/) de Topograph, [PolyTrack](https://www.kodub.com/apps/polytrack) de Kodub, [Bruno's World](https://bruno-simon.com/) de Bruno Simon, [Q1K3](https://phoboslab.org/q1k3/) de PhobosLab, [Krunker](https://krunker.io/) de Yendis. Cada uno se juega desde la página de su autor; aquí no se copia ni se incluye ninguno, y no tienen relación con este mod. Puedes transmitir mientras juegas, con tu webcam y el chat al lado, y tu personaje no se mueve de la silla.
- **Ver a streamers NPC.** Doce canales, cada uno con un personaje real del juego que habla con las voces del propio juego, con subtítulos y chat. Síguelos, saluda, dona o pide una colaboración para ganar seguidores.
- **Navegador real.** Google, YouTube y Spotify se abren en una ventana real de Edge (o Chrome si no hay Edge) colocada sobre la pantalla de la PC.
- **Objetos que se usan.** Mira una pieza para usarla: limpiar la PC, ordenar la mesa, cambiar el color de la luz, probar el micrófono o silenciar los altavoces.

Las compras, donaciones y premios cambian el dinero de tu personaje en el modo historia. Haz antes una copia de tu partida.

## Requisitos

- GTA VI **1.0.2.1**, modo historia
- Una instalación de **larp-more-better / [VISE](https://github.com/letilav0/VISE) 1.0.1** que funcione
- Para el navegador: Microsoft Edge o Google Chrome, y el juego en modo **ventana o ventana sin bordes**

## Instalación

1. Cierra el juego.
2. Copia todo lo que hay en `scripts/` a `bin/scripts/`, dentro de tu carpeta de larp-more-better. Deja la carpeta `en_vivo_img` junto a `en_vivo.luau`.
3. Copia `plugin/en-vivo-web.asi` a `bin/plugins/`.
4. Abre el juego y entra al modo historia.

El complemento solo hace falta para el navegador y para usar el mouse en el escritorio de la PC. Sin él, el escritorio funciona con teclado o mando.

Para desinstalarlo, borra esos archivos. El perfil del navegador está en `%LOCALAPPDATA%\EnVivoPC`; bórralo también si lo usaste.

## Controles

| Acción | Teclado | Mando (DualSense) |
|---|---|---|
| Abrir o cerrar el menú | Inicio | L1 + cruceta abajo |
| Empezar o cortar el directo | Re Pág | Desde el menú |
| Usar lo que miras | G | Cuadrado |
| Menú y PC: moverte | Flechas (en la PC también el mouse) | Cruceta (en la PC también el stick izquierdo) |
| Menú y PC: elegir | Enter | X |
| Menú y PC: volver | Borrar | Círculo |
| Apagar la PC o salir del navegador | Inicio | Círculo |

Primeros pasos: pulsa Inicio, elige **Buy and place setup** (Comprar y colocar setup), apunta donde lo quieres y pulsa Enter. Después acércate a la mesa y pulsa Re Pág.

Los juegos del JoySystem necesitan internet y usan sus propios controles, casi siempre teclado y mouse. Slow Roads, HexGL (elige Gamepad en su menú) y Bruno's World incluyen soporte para mando. Con un juego abierto, mantén L1 para mover el mouse con el stick izquierdo y haz clic con Equis. Para salir, pulsa Inicio o mantén Círculo cerca de un segundo. Krunker es un juego en línea con otras personas, anuncios y tienda; no hace falta cuenta para jugar.

Para poner el español, abre el menú y elige **Language**, o usa la configuración de la PC.

Algunos valores, como las teclas del menú y del directo, están en la tabla `AJUSTES`, al principio de `en_vivo.luau`.

## El navegador y tu privacidad

- Es una ventana normal de Edge o Chrome con **su propio perfil separado**. No usa el perfil de tu navegador de siempre.
- Si inicias sesión en una página, lo haces en ese navegador. El mod nunca lee, guarda ni envía contraseñas.
- Mientras la PC del juego está encendida, el complemento usa un "hook" de mouse de Windows para mover el cursor. Solo cuenta lo que haces con el juego en primer plano y se quita al apagar la PC.
- Todo el código del complemento está en [`plugin/en_vivo_web.cpp`](plugin/en_vivo_web.cpp).

## Qué no se incluye

Aquí no se distribuyen archivos del juego ni nada hecho a partir de ellos. Los muebles usan modelos que ya están en tu juego, buscados por su nombre. Los modelos propios de tarjeta gráfica que se ven en las manos al instalar no están incluidos; sin ellos, el script se salta ese objeto y la instalación continúa.

## Compilar el complemento

Necesitas Visual Studio con las herramientas de C++ para escritorio. Abre un **x64 Native Tools Command Prompt** y ejecuta:

```bat
plugin\build.cmd
```

`plugin/vise/vise.h` es la cabecera del SDK de VISE v1.0.1, de letilav0, sin cambios y bajo la licencia MIT de [`plugin/vise/LICENSE`](plugin/vise/LICENSE). Esa licencia cubre solo esa cabecera.

## Licencia

Este mod usa la [licencia MIT](LICENSE). Puedes usarlo, cambiarlo y compartirlo si mantienes el aviso de autor. No cubre la cabecera de VISE de arriba, los juegos web, ni el contenido del juego y las marcas, que son de sus dueños.

## Aviso

Mod no oficial hecho por fans, **solo para un jugador**. No lo uses en línea. No tiene relación con Rockstar Games, Take-Two Interactive ni con las marcas de hardware, navegadores o sitios web mencionados, ni cuenta con su respaldo. Las marcas son de sus dueños. Úsalo bajo tu responsabilidad.
