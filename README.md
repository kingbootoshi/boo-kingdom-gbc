# Boo Quest

A Game Boy Color RPG. You are King Bootoshi, and your kingdom just split apart.

Something corrupted block 775087. To save everyone, the King broke his own essence into pieces, and the Boos scattered across the land. He wakes up weak, alone, and very sure he can fix it all by himself.

He can't. That's the game.

![Title screen](screenshots/title.png) ![The Origin Glade](screenshots/glade.png)

## Download

Get `boo-kingdom.gbc` from the [latest release](../../releases/latest). Version 2.0 has Chapter 1 and Chapter 2.

- Game Boy Color only (it won't run on the original grey Game Boy)
- 1 MB ROM, MBC5 with 32 KB battery save

## What's inside

- **Befriend Boos, don't catch them.** 11 Boos to bring home, each with a flaw that causes trouble and is also their power.
- **Dice for everything.** A d20 spins on screen and you stop it with A. Fights, locks, climbs, lies and jokes all roll.
- **Choices the world remembers.** Be kind, bossy or silly. The Boos notice, and they talk about it.
- **Turn-based battles** with weak spots, crits, fumbles, and flaw meters that go off when you least want them to.
- **Trust battles.** Some Boos you can't fight. You calm them down while the corruption attacks you both.
- **A home that grows.** Give each Boo a job at the Glade and watch it rebuild.
- **Two chapters.** Finish Chapter 1 and the kingdom opens up for Chapter 2.
- **Quests, a shop and rides.** Take jobs from the quest board, buy gadgets from Toupe, and ride out of the Royal Garage.
- **Talking portraits** with blinking eyes and moving mouths.
- **An original chiptune soundtrack.** 13 songs, all 4 Game Boy sound channels.
- **Campfire saves** into the cartridge's battery memory, with 3 save slots.

![Talking to the Wizard](screenshots/talk.png) ![A choice](screenshots/choice.png)
![A dice check](screenshots/dice.png) ![A battle](screenshots/battle.png)
![Your party follows you](screenshots/party.png) ![The pause sheet](screenshots/pause.png)

## How to play

### In your browser

Play at [boos.quest](https://boos.quest). Your progress saves in that browser, and the menu lets you download the save file.

### On a ModRetro Chromatic (DevDay Edition)

You need the setup from ModRetro's [DevDay quickstart guide](https://modretro.com/00011): updated firmware, Developer Mode turned on, and your AI coding agent with the ModRetro Chromatic plugin installed.

1. Put the cartridge you want to use in your Chromatic. The demo cartridge works.
2. Connect the Chromatic to your computer with USB and turn it on.
3. Give your agent this prompt:

```
Use the ModRetro Chromatic plugin to flash Boo Quest to the cartridge in my connected Chromatic.
Download the ROM from https://github.com/kingbootoshi/boo-kingdom-gbc/releases/latest/download/boo-kingdom.gbc
It is an original homebrew game, 1 MB, MBC5 with battery save.
After flashing, tell me to turn the Chromatic off and on to start it.
```

Flashing replaces the game that is on that cartridge now.

Want to try it before you flash? Ask your agent: `Stream a live demo of the Boo Quest ROM to my connected Chromatic.` The game runs on your computer and the Chromatic shows it. Nothing is written to your cartridge.

### On a computer

Open the ROM in a Game Boy Color emulator:

- [SameBoy](https://sameboy.github.io) (macOS, Windows, Linux). On macOS: `brew install --cask sameboy`
- [mGBA](https://mgba.io) (macOS, Windows, Linux)
- [Emulicious](https://emulicious.net) (Windows, macOS, Linux; needs Java)

### On another Game Boy Color

Copy the ROM to a flash cartridge, like an EverDrive GB X7, or write it to an MBC5 cart with battery save.

### Updates keep your save

A new version of the ROM loads a save from an older version, v1.0 included. In an emulator, replace the `.gbc` and keep your `.sav` file next to it with the same name.

New to the game? Read the [game guide](GUIDE.md). It has no story spoilers.

## Credits

Made by **Bootoshi** ([@kingbootoshi](https://x.com/kingbootoshi)). Boo characters and art by Bootoshi.

Built with [GBDK-2020](https://github.com/gbdk-2020/gbdk-2020).

## License

Copyright Bootoshi. All rights reserved.
