<p align="center"><img src="scripts/en_vivo_img/marca.png" width="110" alt="EN VIVO logo"></p>

# EN VIVO

**Build a streaming setup, upgrade your PC and go live. A single-player streamer life mod.**

[Leer en español](README.es.md) · [Download](../../releases/latest) · [Install](#install) · [Controls](#controls) · [Changelog](CHANGELOG.md) · [Licence](LICENSE)

![A setup placed in a house, with the "Use the PC" prompt](docs/ingame.jpg)

| Desktop | 3D games |
|---|---|
| ![Desktop](docs/desktop.png) | ![3D games](docs/games.png) |
| **Shop** | **NPC streamers** |
| ![Shop](docs/shop.png) | ![NPC streamers](docs/channels.png) |

**Mod menu**

![Mod menu](docs/menu.png)

*The first picture is from the game. The other previews are drawn by the mod's simulator.*

> **Early version.** Placing the setup, the PC desktop and loading remote channels have been seen working in the game. The latest fixes (browser, visible and dancing streamers, sitting down) have **only been tested outside the game so far**, so expect bugs. Reports are welcome in [Issues](../../issues).

## What you can do

**Build**
- Place a starter desk ($600 of in-game cash) in any house, then move each piece or your seat separately.
- Upgrade the desk, chair, monitors, keyboard and mouse, camera, microphone, lights and speakers.
- Upgrade the processor, graphics card, RAM and internet for less lag and better stream quality.
- See a photo of every product in the shop, order it, meet the courier, open the box and install what came.

**Stream**
- Gain viewers and followers, take donations and beat timed challenges.
- The chat reacts to crashes, police, stunts and shooting. Go live at your desk or out in the city.

**Use the PC**
- A desktop with a taskbar, start menu, wallpapers and apps for streaming, webcam, shop and settings.
- Google, YouTube and Spotify in a real browser window placed over the PC screen.
- Twelve NPC channels with the game's own characters, voices, dances and gestures. Follow, donate or ask for a collab.
- Seven 3D web games. Your webcam and chat stay beside the game while you are live.

**Meet other streamers**
- Five stream from the street, three while driving and four from their room. Street and car channels load the real place on the map.
- Street and car streamers can also show up near you, with a LIVE tag over their head. Say hi to appear on their stream and gain followers.
- Mark a streamer's area on the map from their channel, or turn encounters off in the menu.

> Purchases, donations and rewards change your character's story-mode cash. **Back up your save first.**

## Requirements

| Needed | Details |
|---|---|
| Game | GTA VI 1.0.2.1 for PC, story mode |
| Mod loader | larp-more-better with [VISE](https://github.com/letilav0/VISE) 1.0.1, already working |
| For the browser and web games | Microsoft Edge or Google Chrome, internet, and the game in **borderless or windowed** mode |

## Install

1. Download the ZIP from the [latest release](../../releases/latest) and unzip it.
2. Close the game.
3. Copy everything inside `scripts/` to `bin/scripts/` in your larp-more-better folder. Keep `en_vivo_img` next to `en_vivo.luau`.
4. Copy `plugin/en-vivo-web.asi` to `bin/plugins/`.
5. Start the game and load story mode.

The plugin is only needed for the browser, the web games and using the mouse on the PC desktop. Without it, the desktop still takes the keyboard or a controller.

**Uninstall:** delete those files, and `%LOCALAPPDATA%\EnVivoPC` if you used the browser.

## First stream

The mod guides you with eight short missions at the bottom of the screen. Turn them on or off in the menu with **Step-by-step guide**.

1. Press **Home** to open the menu. Choose **Buy and place setup**.
2. Aim where you want the desk and press **Enter**.
3. Stand near the desk and press **Page Up** to go live.
4. Look at the PC and press **G** to turn it on.

## Controls

| Action | Keyboard | Controller (DualSense) |
|---|---|---|
| Open or close the menu | Home | L1 + D-pad down |
| Start or stop the stream | Page Up | From the menu |
| Use what you are looking at | G | Square |
| Menu and PC: move | Arrows (mouse also works on the PC) | D-pad (left stick also works on the PC) |
| Menu and PC: select | Enter | Cross |
| Menu and PC: back | Backspace | Circle |
| Turn the PC off or leave the browser | Home | Circle |

**In a web game:** hold L1 to move the mouse with the left stick, and click with Cross. To leave, press Home or hold Circle for about a second.

**Language:** English by default. For Spanish, open the menu and choose **Language**.

**Other keys:** change the menu and stream keys in the `AJUSTES` table at the top of `en_vivo.luau`.

## Web games

| Game | Author | Type | Controller |
|---|---|---|---|
| [Zombie Town](https://www.adityabawankule.io/play/zombie-town) | Aditya Bawankule | Shooter | Not confirmed |
| [HexGL](https://hexgl.bkcore.com/) | BKcore | Racing | Yes, choose Gamepad in its menu |
| [Slow Roads](https://slowroads.io/) | Topograph | Driving | Yes |
| [PolyTrack](https://www.kodub.com/apps/polytrack) | Kodub | Racing | Not confirmed |
| [Bruno's World](https://bruno-simon.com/) | Bruno Simon | Drive and explore | Yes |
| [Q1K3](https://phoboslab.org/q1k3/) | PhobosLab | Shooter | Not confirmed |
| [Krunker](https://krunker.io/) | Yendis | Online shooter | Not confirmed |

Each game runs from its author's own site. Nothing is copied or bundled here, and the authors are not affiliated with this mod. Controller support comes from each game and has not been tested together with the mod. Krunker is played online with other people and has ads and a shop; you can play without an account.

## Privacy

- It is a normal Edge or Chrome window with **its own separate profile**. It does not use your everyday browser profile.
- If you sign in to a site, you do it in that browser, and the browser keeps you signed in on this computer for next time. It is not part of your game save. The mod never reads, stores or sends passwords.
- The browser always opens with your normal Windows user permissions, even if the game runs as administrator.
- While the in-game PC is on, the plugin uses a Windows mouse hook to move the cursor on it. It only counts input while the game is the active window, and it is removed when you turn the PC off.
- The full plugin source is in [`plugin/en_vivo_web.cpp`](plugin/en_vivo_web.cpp).

## Building the plugin

You need Visual Studio with the C++ desktop tools. Open an **x64 Native Tools Command Prompt** and run:

```bat
plugin\build.cmd
```

`plugin/vise/vise.h` is the unmodified VISE v1.0.1 SDK header by letilav0, used under the MIT licence in [`plugin/vise/LICENSE`](plugin/vise/LICENSE). That licence covers only that header. The street locations come from the example scripts in the same project.

## What is not included

No game archives or 3D models are distributed here. Furniture uses models already in your game, looked up by name. The product photos, the Sahara logo and box, and the in-game picture show game content that belongs to its owners. The custom graphics card models shown in the character's hands during installation are left out; without them, the script skips that prop and the installation continues.

## Licence

This mod is released under the [MIT licence](LICENSE). You can use, change and share it as long as you keep the copyright notice. It does not cover the VISE header above, the web games, or any game content and trademarks, which belong to their owners.

## Disclaimer

Unofficial fan mod for **single-player only**. Do not use it online. Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, or any hardware, browser or website brand mentioned. All trademarks belong to their owners. Use it at your own risk.
