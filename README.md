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

The watch needs the Espruino bootloader once; [fanoush's guide](https://github.com/fanoush/ds-d6/tree/master/espruino/DFU/Magic3) shows how to get
it there with [DaFlasher](https://github.com/atc1441/DaFlasherFiles). Then install Rock Updater from the newest `app-…` release. It finds,
checks and downloads everything else from here, and updates itself.
[Obtainium](https://github.com/ImranR98/Obtainium) works for the app too: this repository, with the release title filter `Rock Updater`.

## Beta and latest

Builds arrive here by themselves when PebbleOS or Espruino move on. They passed all automatic checks, but nobody has run them on a watch yet:
GitHub shows them as **Pre-release**, Rock Updater as **Beta**. Once one has proved itself on a real watch, the **Release** action makes it the
latest version.

*For the maintainer:* Actions → Release → Run workflow → choose what you tested.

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
