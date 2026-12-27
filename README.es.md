<p align="center"><img src="scripts/en_vivo_img/marca.png" width="110" alt="Logo de EN VIVO"></p>

# EN VIVO

**Arma tu setup, mejora tu PC y transmite. Un mod de vida de streamer para un jugador.**

[Read in English](README.md) · [Descargar](../../releases/latest) · [Instalación](#instalación) · [Controles](#controles) · [Cambios](CHANGELOG.md) · [Licencia](LICENSE)

![Un setup colocado en una casa, con el aviso para usar la PC](docs/ingame.jpg)

| Escritorio | Juegos 3D |
|---|---|
| ![Escritorio](docs/desktop.png) | ![Juegos 3D](docs/games.png) |
| **Tienda** | **Streamers NPC** |
| ![Tienda](docs/shop.png) | ![Streamers NPC](docs/channels.png) |

**Menú del mod**

![Menú del mod](docs/menu.png)

*La primera imagen es del juego. Las demás vistas las dibuja el simulador del mod.*

> **Versión temprana.** Colocar el setup, el escritorio de la PC y cargar canales lejanos ya se vieron funcionar en el juego. Los últimos arreglos (navegador, streamers visibles y bailando, sentarse) **por ahora solo se probaron fuera del juego**, así que puede haber fallos. Puedes avisar en [Issues](../../issues).

## Qué puedes hacer

**Armar**
- Coloca un escritorio básico ($600 de dinero del juego) en cualquier casa y mueve cada pieza o tu asiento por separado.
- Mejora la mesa, silla, monitores, teclado y mouse, cámara, micrófono, luces y altavoces.
- Mejora el procesador, tarjeta gráfica, RAM e internet para tener menos lag y más calidad.
- Mira la foto de cada producto en la tienda, pídelo, recibe al repartidor, abre la caja e instala lo que llegó.

**Transmitir**
- Gana espectadores y seguidores, recibe donaciones y cumple retos con tiempo.
- El chat reacciona a choques, policía, saltos y disparos. Transmite desde la mesa o por la ciudad.

**Usar la PC**
- Un escritorio con barra de tareas, menú inicio, fondos y aplicaciones de directos, webcam, tienda y configuración.
- Google, YouTube y Spotify en una ventana real del navegador colocada sobre la pantalla de la PC.
- Doce canales de NPC con personajes, voces, bailes y gestos del propio juego. Síguelos, dona o pide una colaboración.
- Siete juegos web 3D. En directo, tu webcam y el chat quedan al lado del juego.

**Conocer a otros streamers**
- Cinco transmiten desde la calle, tres mientras manejan y cuatro desde su cuarto. Los de calle y auto cargan el lugar real del mapa.
- Los de calle y auto también pueden aparecer cerca de ti, con un cartel de EN VIVO sobre la cabeza. Salúdalos para salir en su directo y ganar seguidores.
- Marca su zona en el mapa desde su canal, o apaga los encuentros en el menú.

> Las compras, donaciones y premios cambian el dinero de tu personaje en el modo historia. **Haz antes una copia de tu partida.**

## Requisitos

| Necesitas | Detalles |
|---|---|
| Juego | GTA VI 1.0.2.1 para PC, modo historia |
| Cargador de mods | larp-more-better con [VISE](https://github.com/letilav0/VISE) 1.0.1, ya funcionando |
| Para el navegador y los juegos web | Microsoft Edge o Google Chrome, internet y el juego en modo **ventana o ventana sin bordes** |

## Instalación

1. Descarga el ZIP de la [última versión](../../releases/latest) y descomprímelo.
2. Cierra el juego.
3. Copia todo lo que hay en `scripts/` a `bin/scripts/`, dentro de tu carpeta de larp-more-better. Deja `en_vivo_img` junto a `en_vivo.luau`.
4. Copia `plugin/en-vivo-web.asi` a `bin/plugins/`.
5. Abre el juego y entra al modo historia.

El complemento solo hace falta para el navegador, los juegos web y usar el mouse en el escritorio de la PC. Sin él, el escritorio funciona con teclado o mando.

**Desinstalar:** borra esos archivos, y también `%LOCALAPPDATA%\EnVivoPC` si usaste el navegador.

## Tu primer directo

El mod te guía con ocho misiones cortas en la parte de abajo de la pantalla. Se activan o apagan en el menú, en **Step-by-step guide** (Guia paso a paso).

1. Pulsa **Inicio** para abrir el menú. Elige **Buy and place setup** (Comprar y colocar setup).
2. Apunta donde quieres la mesa y pulsa **Enter**.
3. Acércate a la mesa y pulsa **Re Pág** para transmitir.
4. Mira la PC y pulsa **G** para encenderla.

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

**En un juego web:** mantén L1 para mover el mouse con el stick izquierdo y haz clic con X. Para salir, pulsa Inicio o mantén Círculo cerca de un segundo.

**Idioma:** sale en inglés. Para ponerlo en español, abre el menú y elige **Language**.

**Otras teclas:** cambia las del menú y del directo en la tabla `AJUSTES`, al principio de `en_vivo.luau`.

## Juegos web

| Juego | Autor | Tipo | Mando |
|---|---|---|---|
| [Zombie Town](https://www.adityabawankule.io/play/zombie-town) | Aditya Bawankule | Disparos | Sin confirmar |
| [HexGL](https://hexgl.bkcore.com/) | BKcore | Carreras | Sí, elige Gamepad en su menú |
| [Slow Roads](https://slowroads.io/) | Topograph | Conducir | Sí |
| [PolyTrack](https://www.kodub.com/apps/polytrack) | Kodub | Carreras | Sin confirmar |
| [Bruno's World](https://bruno-simon.com/) | Bruno Simon | Explorar en auto | Sí |
| [Q1K3](https://phoboslab.org/q1k3/) | PhobosLab | Disparos | Sin confirmar |
| [Krunker](https://krunker.io/) | Yendis | Disparos en línea | Sin confirmar |

Cada juego se abre desde la página de su autor. Aquí no se copia ni se incluye ninguno, y sus autores no tienen relación con este mod. El soporte para mando es de cada juego y no se ha probado junto con el mod. Krunker se juega en línea con otras personas y tiene anuncios y tienda; puedes jugar sin cuenta.

## Privacidad

- Es una ventana normal de Edge o Chrome con **su propio perfil separado**. No usa el perfil de tu navegador de siempre.
- Si inicias sesión en una página, lo haces en ese navegador, que recuerda tu sesión en esta computadora para la próxima vez. No va dentro de tu partida guardada. El mod nunca lee, guarda ni envía contraseñas.
- El navegador siempre se abre con los permisos normales de tu usuario de Windows, aunque el juego corra como administrador.
- Mientras la PC del juego está encendida, el complemento usa un "hook" de mouse de Windows para mover el cursor. Solo cuenta lo que haces con el juego en primer plano y se quita al apagar la PC.
- Todo el código del complemento está en [`plugin/en_vivo_web.cpp`](plugin/en_vivo_web.cpp).

## Compilar el complemento

Necesitas Visual Studio con las herramientas de C++ para escritorio. Abre un **x64 Native Tools Command Prompt** y ejecuta:

```bat
plugin\build.cmd
```

`plugin/vise/vise.h` es la cabecera del SDK de VISE v1.0.1, de letilav0, sin cambios y bajo la licencia MIT de [`plugin/vise/LICENSE`](plugin/vise/LICENSE). Esa licencia cubre solo esa cabecera. Los lugares de la calle vienen de los scripts de ejemplo del mismo proyecto.

## Qué no se incluye

Aquí no se distribuyen archivos ni modelos 3D del juego. Los muebles usan modelos que ya están en tu juego, buscados por su nombre. Las fotos de productos, el logo y la caja de Sahara y la imagen del juego muestran contenido que es de sus dueños. Los modelos propios de tarjeta gráfica que se ven en las manos al instalar no están incluidos; sin ellos, el script se salta ese objeto y la instalación continúa.

## Licencia

Este mod usa la [licencia MIT](LICENSE). Puedes usarlo, cambiarlo y compartirlo si mantienes el aviso de autor. No cubre la cabecera de VISE de arriba, los juegos web, ni el contenido del juego y las marcas, que son de sus dueños.

## Aviso

Mod no oficial hecho por fans, **solo para un jugador**. No lo uses en línea. No tiene relación con Rockstar Games, Take-Two Interactive ni con las marcas de hardware, navegadores o sitios web mencionados, ni cuenta con su respaldo. Las marcas son de sus dueños. Úsalo bajo tu responsabilidad.
