# Rock releases

Downloads for the **Kospet Rock** (Hopofit C16): the phone app and two systems for the watch, which can live side by side on it.

> Unofficial hobby builds, at your own risk. Not made, endorsed or supported by Kospet, Core Devices, Espruino (Pur3 Ltd) or DaFlasher.
> Pebble and PebbleOS are trademarks of Core Devices LLC.

| Tag | What | Based on |
| --- | --- | --- |
| `app-…` | **Rock Updater**, the Android app (12 or newer) | |
| `pebbleos-…` | PebbleOS for the Rock | [coredevices/PebbleOS](https://github.com/coredevices/PebbleOS) |
| `espruino-…` | Espruino for the Rock, runs many Bangle.js 2 apps | [espruino/Espruino](https://github.com/espruino/Espruino) |

## Install

**Do you need DaFlasher?** Only once, and only if the watch still has its original firmware:

| Your watch now | DaFlasher? | Start at |
| --- | --- | --- |
| Original Kospet firmware | **Yes, once.** Rock Updater can't install anything on it yet | Step 1 |
| Espruino from DaFlasher, but no `DfuTarg` yet | No longer | Step 1, the bootloader part of the guide |
| Shows up as `DfuTarg`, or runs Espruino with the new bootloader | **No** | Step 2 |

Espruino gets installed twice: an **old one with DaFlasher**, only to put the bootloader in place, and then **the one from here with Rock Updater**,
which is the one you keep.

### 1. Once, with DaFlasher: the bootloader

Follow [fanoush's guide](https://github.com/fanoush/ds-d6/tree/master/espruino/DFU/Magic3) up to the point where the watch shows up as `DfuTarg`:

1. With [DaFlasher](https://github.com/atc1441/DaFlasherFiles), install the old Espruino file that the guide names (`espruino_2v10.102_magic3-dafit.bin`).
2. Connect to it with the Espruino Web IDE, and install the bootloader as the guide describes.

You don't need the guide's newer Espruino files: step 3 installs the one from here. DaFlasher isn't needed after this.

> **There is no way back to the original firmware, and a mistake here can make the watch unusable for good.** Charge it fully first, and don't
> restart it or let it run empty halfway through. The guide says which firmware versions it was tried with (Kospet Rock: MOY-NAX3).

It worked if the watch shows up over Bluetooth as **`DfuTarg`**.

### 2. Rock Updater

Install `RockUpdater.apk` from the newest [`app-…` release](https://github.com/TheCez/rock-releases/releases) on your phone (Android 12 or newer). Under **Versions**, choose *Latest*, or
*Beta* if there is no latest version yet. Then download Espruino and PebbleOS in the app, **before** the next step: `DfuTarg` only waits about
90 seconds.

### 3. Espruino first, with Rock Updater

1. Bring the watch into `DfuTarg`. If it already runs Espruino, the app can also find it without this.
2. The app says "Ready in update mode". Tap **Install Espruino**, and keep the watch close to the phone.
3. Wait until the watch has started Espruino and shows its screen.

### 4. Then PebbleOS, with Rock Updater

With Espruino running, tap **Switch to PebbleOS**. The first time takes longest, because PebbleOS's assets are sent too. Then pair the watch in the
Pebble app.

From now on, switch between the two in Rock Updater whenever you like. Each keeps its apps, settings and its own Bluetooth pairing.

*Why Espruino first?* The app can install PebbleOS straight from `DfuTarg` too, but that hasn't been tried on a fresh watch. Espruino first is the
order that is known to work.

### If something goes wrong

- **The app doesn't find the watch:** `DfuTarg` may have timed out. Bring the watch into it again, with the app open.
- **The transfer stopped:** the watch stays in update mode or returns to it. Start the same step again.
- **PebbleOS runs, but the app can't restart it:** hold POWER for 6 seconds. In Espruino: Settings, Utilities, Reboot to DFU.

[Obtainium](https://github.com/ImranR98/Obtainium) works for the app too: this repository, with the release title filter `Rock Updater`.

## Beta and latest

Builds arrive here by themselves when PebbleOS or Espruino move on. They passed all automatic checks, but nobody has run them on a watch yet:
GitHub shows them as **Pre-release**, Rock Updater as **Beta**. Once one has proved itself on a real watch, it becomes the latest version.

Every build passes `check.py` before it appears: checksums, no changes to the watch's bootloader, and sizes that keep both systems apart.

## Licences and source code

- Rock Updater: Apache-2.0; notices in the app under "About and licences".
- PebbleOS: Apache-2.0 ([licence](https://github.com/coredevices/PebbleOS/blob/main/LICENSE)), changed for the Rock. One file of ours is MPL-2.0. Its
  builds also contain fonts from PebbleOS's resources, which have their own owners.
- Espruino: [MPL-2.0](https://mozilla.org/MPL/2.0/), changed for the Rock; notices in the `NOTICES.txt` of each release.

The repositories with our changes aren't public yet. **For the source code of any build here, open an issue: you get it free of charge.** Each release
names the upstream commit it was made from. Rights holders with a concern: please open an issue too, and it will be taken care of.

## Credits

[DaFlasher](https://github.com/atc1441/DaFlasherFiles) by atc1441, which opened these watches; [fanoush](https://github.com/fanoush/ds-d6) for the
bootloader; [jeffmer](https://github.com/jeffmer/WatchApps); [Gordon Williams](https://www.espruino.com) for Espruino; Core Devices for PebbleOS.
