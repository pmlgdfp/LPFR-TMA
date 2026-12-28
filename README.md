# LPFR TMA

One more position at Faro: LPFR_TMA, 119.130.

**English** · [Português](README.pt.md) · [Download](download) · [Manual in PDF](manual/LPFR-TMA-Manual-EN.pdf)

![LPFR TMA](images/lpfr-tma.png)

## Install and use, in short

1. Close EuroScope.
2. Open [`LPFR-TMA-Setup.exe`](download/LPFR-TMA-Setup.exe?raw=true) and choose the EuroScope folder. The official LPPC package has to be there already.
3. Without the installer: double-click **LPFR_TMA.bat** and accept the notice of Windows.
4. In **CONNECT**, choose **LPFR_TMA** in the list **Callsign**.

## Introduction

### What it is

**LPFR TMA** adds the position **LPFR_TMA** (Faro TMA, 119.130) to your LPPC package. It has the TMA of Faro from FL110 to FL240. When it is online, **LPFR_APP** has the airspace up to FL100.

### What it is for

- Split the approach of Faro between two controllers on busy days.
- Hand the flights over from one to the other in EuroScope, as between two sectors.

### What you need

- EuroScope 3.2 (Windows) with the package of your vACC working.

## Installation

### What there is to download

Everything is on the project page, in the folder [`download`](download). Choose **one** of these files:

| File | What it is for |
|---|---|
| [`LPFR-TMA-Setup.exe`](download/LPFR-TMA-Setup.exe?raw=true) | Installer. This is the easiest way. |
| [`LPFR-TMA.zip`](download/LPFR-TMA.zip?raw=true) | Everything in a folder, with this manual and the licences. |
| [`LPFR_TMA.bat`](download/LPFR_TMA.bat?raw=true) | Double-click it and the position is installed. It finds the EuroScope folder by itself. |
| [`LPFR-TMA.exe`](download/LPFR-TMA.exe?raw=true) | The same, in a program with buttons. |

### Step by step

1. Close EuroScope.
2. Open **LPFR-TMA-Setup.exe** and choose the EuroScope folder. The official LPPC package has to be there already.
3. Without the installer: double-click **LPFR_TMA.bat** and accept the notice of Windows.
4. When the vACC sends a new sector file, do this again.

### Removing

Double-click **LPFR_TMA.bat** again and answer **Yes**: the files go back to what they were.

## On the radar

### Who has what

![Who has what](images/lpfr-tma-numbered.png)

### What is added

| What you see | Meaning |
|---|---|
| Sector file | The position **LPFR_TMA** (code **FRTMA**) and the TMA of Faro split at FL105. |
| Profiles and frequencies | **LPFR_TMA** appears in the list of profiles of **CONNECT** and in the list of frequencies. |
| **CPDLC** | **LPYU** for LPFR_TMA. **LPYF** stays on LPFR_APP. |

## Step by step

### Connecting

1. In **CONNECT**, choose **LPFR_TMA** in the list **Callsign**.
2. Mark **119.130** as the primary frequency. With Active Positions or LPPC Tools, it is marked by itself.

### Working with LPFR_APP

1. Arrivals enter the TMA. Hand them over to LPFR_APP when they descend to FL100.
2. Departures go from LPFR_APP to the TMA on the way to FL110.
3. With nobody on LPFR_TMA, LPFR_APP has everything up to FL240, as usual.

> [!NOTE]
> All the Faro controllers who are online need to have this installed to see the split. Check with your vACC whether you may connect on this position, and whether the network accepts the callsign `LPFR_TMA`.

## If something goes wrong

| Problem | What to do |
|---|---|
| Windows does not let you open the file. | Right-click the file > **Properties** > tick **Unblock** > **OK**. |

If none of this helps, open an **Issue** on the project page (https://github.com/pmlgdfp/LPFR-TMA/issues).

## Source code

The program is in [`src/tma.cpp`](src/tma.cpp) and the rules in [`src/tma205.h`](src/tma205.h). It reads the newest `.ese` of the EuroScope folder, adds the position and splits the sectors. Before it changes a file, it keeps a copy next to it, with `.before_LPFR_TMA` at the end of the name. The sector file is not part of this project.

## Licence

GPL-3.0: [LICENSE](LICENSE). The work of other people is in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). For flight simulation only.
