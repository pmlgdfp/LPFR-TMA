# LPFR TMA

One more position at Faro: LPFR_U_APP, 119.130.

**English** · [Português](README.pt.md) · [Download](https://github.com/pmlgdfp/LPFR-TMA/releases/latest) · [Manual in PDF](manual/LPFR-TMA-Manual-EN.pdf)

![Downloads](https://img.shields.io/github/downloads/pmlgdfp/LPFR-TMA/total?label=downloads)

![LPFR TMA](images/lpfr-tma.png)

## Install and use, in short

1. Download [`LPFR-TMA-Quick.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Quick.exe), close EuroScope and double-click it. It installs everything by itself.
2. When it says **Done**, open EuroScope, press **CONNECT** and choose **LPFR_U_APP** in the list **Callsign**.

There is also the normal installer, the `.zip` and the single files: see [Installation](#installation).

## Introduction

### What it is

**LPFR TMA** adds the position **LPFR_U_APP** (Faro TMA, 119.130) to your LPPC package. It has the TMA of Faro from FL110 to FL240. When it is online, **LPFR_APP** has the airspace up to FL100. The callsign ends in APP, like **LPPR_U_APP** at Porto, so that it appears on the maps of the network.

### What it is for

- Split the approach of Faro between two controllers on busy days.
- Hand the flights over from one to the other in EuroScope, as between two sectors.

### What you need

- EuroScope 3.2 (Windows) with the package of your vACC working.

## Installation

### What there is to download

Everything is on the project page, in [Releases](https://github.com/pmlgdfp/LPFR-TMA/releases/latest). Choose **one** of these files:

| File | What it is for |
|---|---|
| [`LPFR-TMA-Quick.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Quick.exe) | Quick. Double-click it and it is done: it finds EuroScope, installs the tool and switches it on. Double-click it again to take it out. |
| [`LPFR-TMA-Setup.exe`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA-Setup.exe) | Normal. Installer where you choose the folder. |
| [`LPFR-TMA.zip`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA.zip) | Everything in a folder, with this manual and the licences. |
| [`LPFR-TMA.dll`](https://github.com/pmlgdfp/LPFR-TMA/releases/latest/download/LPFR-TMA.dll) | Only the plug-in. It adds the position when you open EuroScope, and adds it again when a new sector file comes. |

### The quick way

1. Close EuroScope.
2. Double-click **LPFR-TMA-Quick.exe** and accept the permission request of Windows. If Windows says “Windows protected your PC”, click **More info** and then **Run anyway**: the program does not have a paid signature.
3. When it says **Done**, open EuroScope, press **CONNECT** and choose **LPFR_U_APP** in the list **Callsign**.

> [!TIP]
> To take it out, open **LPFR-TMA-Quick.exe** again and answer **Yes**. If the vACC sends a new package and the tool no longer appears, open it too: it switches the tool on again.

### The normal way and by hand

1. Close EuroScope.
2. Open **LPFR-TMA-Setup.exe** and choose the EuroScope folder. The official LPPC package has to be there already.
3. To keep the position when the vACC sends a new sector file, load the plug-in: **OTHER SET** > **Plug-ins...** > **Load** > `LPPC\Plugins\LPFR-TMA.dll`.
4. By hand: copy **LPFR-TMA.dll** to `LPPC\Plugins` and load it the same way. Wait for the message **Ready**, close EuroScope and open it again.

### Removing

Open **LPFR-TMA-Quick.exe** again and answer **Yes**: the files go back to what they were.

## On the radar

### Who has what

![Who has what](images/lpfr-tma-numbered.png)

### What is added

| What you see | Meaning |
|---|---|
| Sector file | The position **LPFR_U_APP** (code **FRTMA**) and the TMA of Faro split at FL105. |
| Profiles and frequencies | **LPFR_U_APP** appears in the list of profiles of **CONNECT** and in the list of frequencies. |
| **CPDLC** | **LPYU** for LPFR_U_APP. **LPYF** stays on LPFR_APP. |

## Step by step

### Connecting

1. In **CONNECT**, choose **LPFR_U_APP** in the list **Callsign**.
2. **119.130** is marked as the primary frequency by itself, with the plug-in loaded.

### Working with LPFR_APP

1. Arrivals enter the TMA. Hand them over to LPFR_APP when they descend to FL100.
2. Departures go from LPFR_APP to the TMA on the way to FL110.
3. With nobody on LPFR_U_APP, LPFR_APP has everything up to FL240, as usual.

> [!NOTE]
> All the Faro controllers who are online need to have this installed to see the split. If you had the version with the callsign `LPFR_TMA`, it changes to `LPFR_U_APP` by itself. Check with your vACC whether you may connect on this position.

## If something goes wrong

| Problem | What to do |
|---|---|
| Windows does not let you open the file. | Right-click the file > **Properties** > tick **Unblock** > **OK**. |

If none of this helps, open an **Issue** on the project page (https://github.com/pmlgdfp/LPFR-TMA/issues).

## Source code

The code is in [`src`](src): it is the same as the other tools, and this part is [`setup/lpfr_tma.h`](src/setup/lpfr_tma.h). It reads the newest `.ese`, adds the position and splits the sectors. Before it changes a file it keeps a copy next to it, with `.before_LPFR_TMA` at the end of the name.

To build it: Python 3 with `pip install ziglang`, the file `EuroScopePlugIn.h` (EuroScope plug-in development files) in the folder `src/inc`, and then

```
bash src/build.sh LPFR-TMA
```

The program used by the installers is [`src/tma.cpp`](src/tma.cpp).

The installers are in [`installer`](installer) (NSIS). [`plugon.cpp`](installer/plugon.cpp) is what switches the plug-ins on in the EuroScope profiles.

## Licence

GPL-3.0: [LICENSE](LICENSE). The work of other people is in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). For flight simulation only.
