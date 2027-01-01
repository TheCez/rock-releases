# Rock releases

Downloads for the **Kospet Rock** (also named C16): the phone app and two systems for the watch, which can live side by side on it.

> Unofficial hobby builds, at your own risk. Not made, endorsed or supported by Kospet, Core Devices, Espruino (Pur3 Ltd) or DaFlasher.
> Pebble and PebbleOS are trademarks of Core Devices LLC.

| Download | What | Source code | Based on |
| --- | --- | --- | --- |
| [`app-…`](https://github.com/TheCez/rock-releases/releases) | **Rock Updater**, the Android app (12 or newer) | [rock-updater](https://github.com/TheCez/rock-updater) | |
| [`pebbleos-…`](https://github.com/TheCez/rock-releases/releases) | **PebbleOS** for the Rock | [pebbleos-kospet-rock](https://github.com/TheCez/pebbleos-kospet-rock) | [coredevices/PebbleOS](https://github.com/coredevices/PebbleOS) |
| [`espruino-…`](https://github.com/TheCez/rock-releases/releases) | **Espruino** for the Rock, runs many Bangle.js 2 apps | [espruino-kospet-rock](https://github.com/TheCez/espruino-kospet-rock) | [espruino/Espruino](https://github.com/espruino/Espruino) |

## Install

1. **Follow [fanoush's guide](https://github.com/fanoush/ds-d6/tree/master/espruino/DFU/Magic3) carefully**, until the watch shows up as **`DfuTarg`**. Charge the watch first. There is no way back to the
   original firmware, and a mistake here can ruin the watch.
2. **Install Rock Updater** on your phone (Android 12 or newer), from the newest [`app-…` release](https://github.com/TheCez/rock-releases/releases). Under *Versions*, choose *Beta* if there is no
   latest version yet, and download Espruino and PebbleOS in the app.
3. **Install Espruino first:** with the watch in `DfuTarg`, tap **Install Espruino**. `DfuTarg` only waits about 90 seconds; if the app doesn't
   find the watch, start `DfuTarg` again.
4. **Once Espruino has started, install PebbleOS from there:** tap **Switch to PebbleOS**.

That's it. From now on, update and switch between the two in Rock Updater as you like.

If a transfer stops, start the same step again. [Obtainium](https://github.com/ImranR98/Obtainium) works for the app too: this repository, with the release title filter `Rock Updater`.

## Beta and latest

Builds arrive here by themselves when PebbleOS or Espruino move on. They passed all automatic checks, but nobody has run them on a watch yet:
GitHub shows them as **Pre-release**, Rock Updater as **Beta**. Once one has proved itself on a real watch, it becomes the latest version.

(For the maintainer: *Actions → Release → Run workflow*, and tick what was tested. That also brings `main` of the source repositories to those builds.)

Every build passes `check.py` before it appears: checksums, no changes to the watch's bootloader, and sizes that keep both systems apart.

## Licences and source code

- Rock Updater: Apache-2.0; notices in the app under "About and licences".
- PebbleOS: Apache-2.0 ([licence](https://github.com/coredevices/PebbleOS/blob/main/LICENSE)), changed for the Rock. One file of ours is MPL-2.0. Its
  builds also contain fonts from PebbleOS's resources, which have their own owners.
- `check.py` and the workflows here: Apache-2.0.
- Espruino: [MPL-2.0](https://mozilla.org/MPL/2.0/), changed for the Rock; notices in the `NOTICES.txt` of each release.

Source code: [pebbleos-kospet-rock](https://github.com/TheCez/pebbleos-kospet-rock), [espruino-kospet-rock](https://github.com/TheCez/espruino-kospet-rock) and
[rock-updater](https://github.com/TheCez/rock-updater); the newest is on the branch `beta`. Each firmware release names the upstream commit it was made from. Rights holders
with a concern: please open an issue, and it will be taken care of.

## Credits

[DaFlasher](https://github.com/atc1441/DaFlasherFiles) by atc1441, which opened these watches; [fanoush](https://github.com/fanoush/ds-d6) for the
bootloader; [jeffmer](https://github.com/jeffmer/WatchApps); [Gordon Williams](https://www.espruino.com) for Espruino; Core Devices for PebbleOS.
