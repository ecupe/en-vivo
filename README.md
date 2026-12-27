# EN VIVO – streamer life for GTA VI story mode

*[Leer en español](README.es.md)*

**EN VIVO** ("live") is a single-player mod for GTA VI. Put a desk in any house, upgrade it piece by piece, and stream to a chat that reacts to what you do.

> **Status: early version.**
> - The mod has been tested with a simulator, outside the game.
> - The PC desktop, its games, the NPC streams, the webcam and the web browser have **not been verified inside the game yet**. Expect bugs there.
> - The in-game text is in **English** by default, with **Spanish** as the second language.

## Features

- **Your setup, anywhere.** Buy a starter desk ($600 of in-game cash), place it in any house, and move each piece or your seat separately.
- **Gear upgrades.** Desk, chair, monitors, keyboard and mouse, camera, microphone, lights and speakers.
- **PC upgrades.** Processor, graphics card, RAM and internet. A better PC means less lag and better stream quality.
- **Deliveries.** Orders arrive with a courier. Open the box, see what came, then install it with an animation.
- **Streaming.** Viewers, followers, chat, donations and timed challenges. Chat reacts to crashes, police, stunts, shooting and more. Go live at your desk or out in the city.
- **In-game PC.** A desktop with a taskbar, start menu, clock (Vice City time) and wallpapers. Apps: streaming, webcam with views and filters, shop, system information and settings.
- **JoySystem games on the monitor.** Simple playable takes on Street Trash III, Time Jackers, Bang For Your Buck and Tenebrae Lux, with saved records. You can stream while you play, and your character stays in the chair. These are original remakes written for this mod, **not** the game's own versions: those can only be started from the console or arcade machines in the game.
- **Watch NPC streamers.** Twelve channels, each with a real character from the game talking with the game's own voices, subtitles and a live chat. Follow, say hi, donate, or ask for a collab to gain followers.
- **Real web browser.** Google, YouTube and Spotify open in a real Edge window (or Chrome if Edge is missing) placed over the PC screen.
- **Hands-on objects.** Look at a piece to use it: clean the PC, tidy the desk, change the light colour, test the mic, mute the speakers.

Purchases, donations and rewards change your character's story-mode cash. Back up your save first.

## Requirements

- GTA VI **1.0.2.1**, story mode
- A working **larp-more-better / [VISE](https://github.com/letilav0/VISE) 1.0.1** setup
- For the browser: Microsoft Edge or Google Chrome, and the game in **borderless or windowed** mode

## Install

1. Close the game.
2. Copy everything inside `scripts/` to `bin/scripts/` in your larp-more-better folder. Keep the `en_vivo_img` folder next to `en_vivo.luau`.
3. Copy `plugin/en-vivo-web.asi` to `bin/plugins/`.
4. Start the game and load story mode.

The plugin is only needed for the browser and for using the mouse on the PC desktop. Without it, the desktop still takes the keyboard or a controller.

To uninstall, delete those files. The browser profile is in `%LOCALAPPDATA%\EnVivoPC`; delete that too if you used it.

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

First steps: press Home, choose **Buy and place setup**, aim where you want it and press Enter. Then stand near the desk and press Page Up.

Each JoySystem game shows its own controls at the bottom of the screen.

To change the language, open the menu and choose **Language**, or use Settings on the PC.

Some values, such as the menu and stream keys, are in the `AJUSTES` table at the top of `en_vivo.luau`.

## The browser and your privacy

- It is a normal Edge or Chrome window with **its own separate profile**. It does not use your everyday browser profile.
- If you sign in to a site, you do it in that browser. The mod never reads, stores or sends passwords.
- While the in-game PC is on, the plugin uses a Windows mouse hook to move the cursor on it. It only counts input while the game is the active window, and it is removed when you turn the PC off.
- The full plugin source is in [`plugin/en_vivo_web.cpp`](plugin/en_vivo_web.cpp).

## Not included

No game files, or anything made from them, are distributed here. Furniture uses models already in your game, looked up by name. The custom graphics card models shown in the character's hands during installation are left out; without them, the script skips that prop and the installation continues.

## Building the plugin

You need Visual Studio with the C++ desktop tools. Open an **x64 Native Tools Command Prompt** and run:

```bat
plugin\build.cmd
```

`plugin/vise/vise.h` is the unmodified VISE v1.0.1 SDK header by letilav0, used under the MIT licence in [`plugin/vise/LICENSE`](plugin/vise/LICENSE). That licence covers only that header.

## Disclaimer

Unofficial fan mod for **single-player only**. Do not use it online. Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, or any hardware, browser or website brand mentioned. All trademarks belong to their owners. Use it at your own risk.
