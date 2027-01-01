# Rock releases

Downloads for the **Kospet Rock** (Hopofit C16): the phone app and two systems for the watch, which can live side by side on it.

> Unofficial hobby builds, at your own risk. Not made, endorsed or supported by Kospet, Core Devices, Espruino (Pur3 Ltd) or DaFlasher.
> Pebble and PebbleOS are trademarks of Core Devices LLC.

| Tag | What | Made from |
| --- | --- | --- |
| `app-…` | **Rock Updater**, the Android app (12 or newer) | [rock-updater](https://github.com/TheCez/rock-updater) |
| `pebbleos-…` | PebbleOS for the Rock | [pebbleos-kospet-rock](https://github.com/TheCez/pebbleos-kospet-rock) |
| `espruino-…` | Espruino for the Rock, runs many Bangle.js 2 apps | [espruino-kospet-rock](https://github.com/TheCez/espruino-kospet-rock) |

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

## Licences

Rock Updater: Apache-2.0 ("About and licences" in the app). PebbleOS: Apache-2.0; its builds also contain fonts from PebbleOS's resources, which
have their own owners. Espruino: MPL-2.0, notices in the `NOTICES.txt` of each release. Source code: the repositories above, at the commits
named in each release. Rights holders with a concern: please open an issue, and it will be taken care of.
