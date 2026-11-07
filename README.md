<div align="center">

<img src="docs/hero.png" alt="3MF To AD5X - turn any 3MF into an AD5X-ready OrcaSlicer project" width="900">

<br><br>

# 🖨️ 3MF To AD5X

**Drop in any 3MF. Get an AD5X-ready OrcaSlicer project. Keep the author's settings.**

<br>

[![Download](https://img.shields.io/badge/⬇%20Download-Windows%20.exe-2ea44f?style=for-the-badge)](https://github.com/iChristGit/3MF-to-AD5X/releases/download/v1.0.0/3MF-To-AD5X.exe)
[![Issues](https://img.shields.io/badge/Found%20a%20bug%3F-Open%20an%20issue-d73a4a?style=for-the-badge)](https://github.com/iChristGit/3MF-to-AD5X/issues)
[![PRs](https://img.shields.io/badge/PRs-welcome-8957e5?style=for-the-badge)](https://github.com/iChristGit/3MF-to-AD5X/pulls)

![Printer](https://img.shields.io/badge/printer-Flashforge%20AD5X-ff6a00?style=flat-square)
![Slicer](https://img.shields.io/badge/OrcaSlicer-2.4.2-2ea44f?style=flat-square)
![Platform](https://img.shields.io/badge/tested%20on-Windows%2011-0078D6?style=flat-square&logo=windows&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-install.sh-FCC624?style=flat-square&logo=linux&logoColor=black)
![Python](https://img.shields.io/badge/python-3.8+-3776AB?style=flat-square&logo=python&logoColor=white)
![Deps](https://img.shields.io/badge/core%20deps-none-brightgreen?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)

<br>

[**Download**](#-download) · [**Linux**](#-linux) · [**Quick start**](#-quick-start) · [**Sources**](#-supported-sources) · [**Features**](#-features) · [**Build**](#-build-from-source) · [**Command line**](#-command-line) · [**How it works**](#-how-it-works) · [**Contribute**](#-contributing)

</div>

<br>

> [!IMPORTANT]
> **Conversion is tested on the Flashforge AD5X + Windows 11.** A macOS app now builds from source ([see below](#-build-from-source)) and is self-tested on both Apple Silicon and Intel, but the converted *results* have only been checked in OrcaSlicer on Windows. A Linux installer is included ([see below](#-linux)); it is self-tested headless on Ubuntu 24.04 (install, GUI start-up, CLI conversion of a synthetic project), but converted results haven't been checked in OrcaSlicer on Linux. Other Flashforge machines are untested and **contributors are very welcome**. If you find a bug, or a value that doesn't match the author's original settings or what the AD5X really does, please [open an issue](https://github.com/iChristGit/3MF-to-AD5X/issues) or send a PR.

---

## ✨ Why?

You found a great model on **MakerWorld** or **Printables**, but the project was made for another printer. Open it in OrcaSlicer with an AD5X and you get the wrong machine profile, wrong G-code, wrong speeds, and the author's carefully tuned settings quietly replaced by defaults.

| | ❌ Opening the raw 3MF | ✅ After 3MF To AD5X |
|---|---|---|
| **Printer profile** | Bambu / Prusa machine | Flashforge AD5X 0.4 nozzle |
| **Start / end G-code** | Wrong printer | AD5X G-code |
| **Speeds** | Made for another printer | AD5X speeds, matched to the layer height |
| **Author's settings** | Silently swapped for defaults | Kept (walls, infill, supports, seam, brim, ...) |
| **Filament preset** | Unknown / missing | AD5X preset by material (PLA → PLA Basic, ...) |
| **Unused filaments** | Clutter | Removed and renumbered |

---

## 📥 Download

<div align="center">

### [⬇ Get the latest version](https://github.com/iChristGit/3MF-to-AD5X/releases/latest)

Single file · no install · no Python needed · just double-click

</div>

Prefer to build it yourself? Jump to [Build from source](#-build-from-source).

---

## 🐧 Linux

No exe needed. One script installs it for your user (no root), adds an entry to your application menu and puts two commands on your `PATH`:

```bash
git clone https://github.com/iChristGit/3MF-to-AD5X.git
cd 3MF-to-AD5X
./install.sh
```

Then start **3MF To AD5X** from your app menu, or run:

```bash
3mf-to-ad5x-gui                    # the GUI (optionally: 3mf-to-ad5x-gui a.3mf folder/)
3mf-to-ad5x model.3mf              # command line -> model_AD5X.3mf
```

**Requirements:** Python 3.8+ and Tk for the GUI (the command line tool needs nothing but Python). If `tkinter` is missing the installer tells you the exact command for your distro:

| Distro | Install Tk |
|---|---|
| Debian / Ubuntu / Mint | `sudo apt install python3-tk python3-venv` |
| Fedora / RHEL | `sudo dnf install python3-tkinter` |
| Arch / Manjaro | `sudo pacman -S tk` |
| openSUSE | `sudo zypper install python3-tk` |

<details>
<summary><b>Installer options, running without installing, uninstalling</b></summary>

<br>

| Command | What it does |
|---|---|
| `./install.sh` | Install to `~/.local` (or `/usr/local` when run with `sudo`) |
| `./install.sh --prefix /opt/ad5x` | Install somewhere else |
| `./install.sh --no-extras` | Skip Pillow + tkinterdnd2 (no thumbnails / drag & drop) |
| `./install.sh --no-desktop` | Skip the menu entry and icons |
| `./install.sh --uninstall` | Remove everything it installed (`--purge` also deletes saved settings) |
| `./run_gui.sh` | Run the GUI straight from the cloned folder, installing nothing |

The optional extras go into a private virtualenv inside the install folder, so nothing is changed system-wide and modern distros' "externally-managed-environment" pip error never comes up. Re-run `./install.sh` any time to update after a `git pull`.

If `~/.local/bin` isn't on your `PATH`, the installer prints the line to add to `~/.bashrc`. Settings live in `~/.config/3MF To AD5X/`. Dark mode follows your GNOME / KDE theme on first launch.

</details>

---

## 🚀 Quick start

<table>
<tr>
<td align="center" width="20%"><h3>1️⃣</h3><b>Add</b><br>files or drag & drop folders</td>
<td align="center" width="20%"><h3>2️⃣</h3><b>Tick</b><br>what to convert</td>
<td align="center" width="20%"><h3>3️⃣</h3><b>Choose</b><br>where the output goes</td>
<td align="center" width="20%"><h3>4️⃣</h3><b>Convert</b><br>one click</td>
<td align="center" width="20%"><h3>5️⃣</h3><b>Open</b><br>in OrcaSlicer</td>
</tr>
</table>

> [!WARNING]
> In OrcaSlicer 2.4.2 open the result with **`File → Open Project`**. **Do not drag it into the window**, or the project profile may not load correctly.

```mermaid
flowchart LR
    A["📦 Any project 3MF<br/>MakerWorld · Bambu · Orca · Printables"] --> C{{"🔧 3MF To AD5X"}}
    B["🖨️ AD5X machine template"] --> C
    C --> D["✅ AD5X-ready 3MF"]
    D --> E["🎨 OrcaSlicer 2.4.2<br/>File → Open Project"]
```

---

## 🧩 Supported sources

| Source | How to get the file | |
|---|---|:-:|
| **MakerWorld** | Download the *print profile* 3MF | ✅ |
| **Bambu Studio** | Saved `.3mf` project | ✅ |
| **OrcaSlicer** | Saved `.3mf` project | ✅ |
| **Printables** | Open the model → **Download** the project the designer saved in PrusaSlicer | ✅ |
| Creality Cloud, Snapmaker Space, makeronline, Meshy … | Any Bambu/Orca-style project 3MF | 🟡 should work |

> [!NOTE]
> A plain mesh-only 3MF (no slicer project inside) has no settings to carry over. The geometry still works, but there is nothing to preserve.

---

## 🎛 Features

<table>
<tr>
<td width="50%" valign="top">

### 🖥 Modern GUI
- Gradient header, cards, **light + dark mode**
- **Live preview** with source, layer height, filaments + material
- File list with **thumbnails**, sorting, **search** and filters
- **Drag & drop** files and whole folders
- Right-click menu, log panel, progress bar
- Big folders load in the background
- Remembers window size and settings

</td>
<td width="50%" valign="top">

### ⚙ Conversion engine
- Rebuilds `different_settings_to_system` so Orca **keeps the author's values**
- **AD5X speeds** matched to the layer height
- **Drops unused filaments**, renumbers everything
- **Prime tower** follows the model, overlap warning
- Model centred by its **real bounding box**
- Temperatures capped to AD5X limits
- Geometry, paint, supports and seams are **never touched**

</td>
</tr>
</table>

<details>
<summary><b>⌨ Keyboard shortcuts</b></summary>

<br>

| Shortcut | Action |
|---|---|
| `Ctrl+O` | Add files |
| `Ctrl+A` | Check all shown |
| `Ctrl+Enter` | Convert |
| `F5` | Rescan |
| `Ctrl+F` | Search |
| `Ctrl+L` | Toggle log |
| `Space` | Tick / untick |
| `Del` | Remove from list |

</details>

---

## 🛠 Build from source

You need **Python 3.8+** and, on macOS, the Xcode Command Line Tools.

### Windows

```bat
git clone https://github.com/iChristGit/3MF-to-AD5X.git
cd 3MF-to-AD5X
build_exe.bat
```

`build_exe.bat` installs PyInstaller and the optional extras, builds in about a minute, and leaves **`3MF-To-AD5X.exe`** in the folder. Copy that one file anywhere.

### macOS

```bash
xcode-select --install          # once, for the tools the build script needs
git clone https://github.com/iChristGit/3MF-to-AD5X.git
cd 3MF-to-AD5X
./build_mac.sh
```

That leaves **`dist/3MF-To-AD5X.app`** — a single folder you can copy anywhere or zip and share. No Python needed on the machine that runs it.

The build takes a minute or two. It generates the icon, builds the app, ad-hoc signs it, then verifies the result and launches it once to be sure it works.

<p align="center">
  <img src="docs/macos.png" alt="3MF To AD5X on macOS" width="640">
</p>

### Choosing the right Python

The GUI needs a Tk-capable Python with **Tcl/Tk 8.6 or newer**. The build script picks up whatever `python3` is on your `PATH` and refuses to keep going if it can't be used — an app built against a bad Python opens as a **blank window** on modern macOS. The common cases:

| Python you have | How to build |
|---|---|
| [python.org](https://www.python.org/downloads/macos/) **universal2 installer** (recommended) | `./build_mac.sh` — builds a **universal2** app that runs on both Apple Silicon and Intel |
| [python.org](https://www.python.org/downloads/macos/) **arm64/Intel-only installer** | `PYTHON=/Library/Frameworks/Python.framework/V*/bin/python3 ./build_mac.sh` |
| Homebrew `python3` **after** `brew install python-tk@3.11` (or `@3.14`) | `PYTHON=/opt/homebrew/bin/python3.11 ./build_mac.sh --native` |
| Apple `/usr/bin/python3` | **No** — its Apple-internal Tcl/Tk is 8.5 (deprecated), windows render blank. The script rejects it and explains. |

Homebrew caveats: `python-tk@3.11` gives Tk 8.6, `python-tk@3.14` gives Tk 9.0 — both fine. But Homebrew Python is **single-architecture** only, so it `--native` builds; it can't produce the universal2 app that runs on both kinds of Mac.

<details>
<summary><b>Building for both Apple Silicon and Intel (universal2)</b></summary>

<br>

`./build_mac.sh` on its own builds a **universal2** app that runs natively on both, which needs a **universal2 Python** — download the *"macOS 64-bit universal2 installer"* from [python.org](https://www.python.org/downloads/macos/) (it bundles Tcl/Tk 8.6+).

```bash
# universal2 Python already on PATH -> just run it:
./build_mac.sh

# or point the script at the python.org install explicitly:
PYTHON=/Library/Frameworks/Python.framework/V*/bin/python3 ./build_mac.sh
```

Already have a universal2 Python on your `PATH`? Then plain `./build_mac.sh` finds it by itself.

If your Python doesn't qualify, the script says so and tells you what it found, rather than quietly producing an app that only runs on one kind of Mac.

</details>

<details>
<summary><b>Just want a quick local test build?</b></summary>

<br>

```bash
# Homebrew Python with Tk support (one-time: brew install python-tk@3.11):
PYTHON=/opt/homebrew/bin/python3.11 ./build_mac.sh --native
```

Builds for this Mac only, and works with any Tk-capable Python (Homebrew included), which makes it a good first try to confirm everything is set up. The result runs on **this** Mac but not on the other kind of Mac, so don't share that one.

</details>

<details>
<summary><b>"damaged" or "can't be opened" when someone double-clicks it</b></summary>

<br>

The app is **not signed or notarised**, so macOS Gatekeeper quarantines it. The first person to open it does this once:

- **Right-click the app → Open → Open**, or
- run this in Terminal:
  ```bash
  xattr -dr com.apple.quarantine /path/to/3MF-To-AD5X.app
  ```

After that it opens normally. This is normal for any self-built macOS app; only a paid Apple Developer ID plus notarisation removes the warning entirely.

</details>

<details>
<summary><b>Optional extras</b> (auto-detected, the app works without them)</summary>

<br>

| Package | Gives you |
|---|---|
| `pillow` | Smooth, larger previews and row thumbnails |
| `tkinterdnd2` | Drag & drop |

```bash
pip install pillow tkinterdnd2     # or: pip3 install ...
```

Both build scripts pick these up automatically when they're already installed.

</details>

---

## 💻 Command line

No GUI needed. The engine uses only the Python standard library.

```bash
python bambu2ad5x.py model.3mf                        # -> model_AD5X.3mf
python bambu2ad5x.py *.3mf                            # batch convert
python bambu2ad5x.py model.3mf -o out.3mf             # custom output (single input)
python bambu2ad5x.py model.3mf --overwrite            # replace the original (safe swap)
python bambu2ad5x.py model.3mf --keep-unused-filaments
python bambu2ad5x.py model.3mf --template my_ad5x_project.3mf
```

<details>
<summary><b>All options</b></summary>

<br>

| Option | Description |
|---|---|
| `-o, --output` | Output file (single input only) |
| `--template` | Use your own AD5X project as the machine template |
| `--report` | Write a `.report.txt` next to the output |
| `--overwrite` | Replace the original. Built in a temp file and swapped in only on success, so a failure never damages your file |
| `--keep-unused-filaments` | Don't remove filaments the model doesn't use |

</details>

---

## 🔬 How it works

OrcaSlicer loads a project's print / filament / printer preset **by name**. For every key that is *not* listed in `different_settings_to_system`, it silently swaps in the installed system preset's value, so the author's tuning gets lost.

3MF To AD5X:

1. Takes the **machine half** (printer profile, G-code, limits, build area) from a bundled **AD5X template** (`ad5x_template.json`).
2. Copies the **author's half** (layers, walls, infill, supports, seam, brim, ironing, fuzzy skin, prime tower, temperatures, colours, painting).
3. Rebuilds `different_settings_to_system` so Orca **keeps** those values.
4. Replaces speeds with AD5X-appropriate ones, removes unused filaments, repositions the prime tower.
5. Writes a new `.3mf` and leaves the geometry untouched.

<details>
<summary><b>Speeds by layer height</b></summary>

<br>

| Layer | Sparse infill | Internal solid | Gap infill |
|---|---|---|---|
| 0.16 mm | 330 | 300 | 200 |
| 0.20 mm | 270 | 250 | 200 |
| 0.24 mm | 230 | 230 | 180 |

Heights in between are interpolated. Outside 0.16–0.24 the nearest preset is used and a note is added.

</details>

<details>
<summary><b>Printables / PrusaSlicer files</b></summary>

<br>

Settings are mapped to Orca names (walls, infill, supports, seam, brim, ironing, temps, bed temps, colours, per-object/part extruders, painted colours/supports/seam). Modifier and support-blocker volumes are skipped and reported.

</details>

---

## 🧵 Other Flashforge machines

Built and tested for the **AD5X** only. Other Flashforge printers should work as a starting point, but bed size, limits and G-code may differ. To target a different machine, save an empty project for it in OrcaSlicer and pass it with `--template my_project.3mf`. Please report how it goes in the [Issues](https://github.com/iChristGit/3MF-to-AD5X/issues) tab.

---

## ❓ Troubleshooting

<details>
<summary><b>Show common problems</b></summary>

<br>

| Problem | Fix |
|---|---|
| Result looks wrong when dragged into Orca | Use **File → Open Project** instead |
| "Replace original" fails | Close the file in OrcaSlicer first |
| No drag & drop | `pip install tkinterdnd2` and rebuild. On Linux just re-run `./install.sh` (needs internet once) |
| Blurry / no thumbnails | `pip install pillow` and rebuild |
| Build says Python not found | Reinstall Python with *Add to PATH* ticked |
| Build says Python is not universal2 | Use the [python.org universal2 installer](https://www.python.org/downloads/macos/), or build with `./build_mac.sh --native` for this Mac only |
| Build refuses Tcl/Tk 8.5 ("blank window") | Homebrew: `brew install python-tk@3.11`, then `PYTHON=/opt/homebrew/bin/python3.11 ./build_mac.sh --native`. Or install a [python.org](https://www.python.org/downloads/macos/) build |
| macOS app opens to a blank / grey window | It was built with Apple's deprecated Tk 8.5. Rebuild with a Tk 8.6+ Python (see above) |
| Linux: `ModuleNotFoundError: tkinter` / GUI won't start | Install Tk for your distro (see [Linux](#-linux)); the CLI still works without it |
| Linux: `3mf-to-ad5x: command not found` | Add `~/.local/bin` to your `PATH` (the installer prints the exact line) |
| Linux: generic icon / window not grouped in the dock | Log out and back in once so the desktop re-reads the new menu entry |
| Windows SmartScreen warns about the exe | It's an unsigned PyInstaller build. Build it yourself from source if you prefer |
| macOS says the app is damaged or can't be opened | Unsigned build — right-click → Open, or see [Gatekeeper](#-build-from-source) |

</details>

---

## 🤝 Contributing

This is a community project and it needs more eyes and more test files. Contributions of any size are welcome.

| | How you can help |
|---|---|
| 🧪 | **Test more files** from different sources and check the result in OrcaSlicer 2.4.2 |
| 🔍 | **Verify values** against the author's original *and* real AD5X behaviour (speeds, temps, G-code, flush volumes, prime tower) |
| 🐧 | **Linux / macOS**: testing, fixes, `build.sh`, AppImage, macOS build |
| 🖨️ | **Other Flashforge printers**: templates and test results |
| 🌍 | **Docs & translations** |

<details>
<summary><b>What to include in an issue</b></summary>

<br>

1. Where the 3MF came from (MakerWorld, Printables, …) and a link if possible
2. Your OS and Python version (or that you used the exe)
3. What you expected vs what happened
4. The generated `.report.txt` and the log output

**Pull requests:** keep the engine (`bambu2ad5x.py`) dependency-free and mention which printer / OS / files you tested with.

</details>

<details>
<summary><b>Project structure</b></summary>

<br>

```
3MF-to-AD5X/
├── docs/
│   ├── hero.png           # README banner
│   ├── screenshot.png     # app screenshot
│   └── macos.png          # macOS app screenshot
├── assets/
│   ├── make_icon.py       # regenerates the app icons from scratch
│   ├── appicon.png        # 1024×1024 source for the .icns
│   ├── appicon.icns       # macOS bundle icon
│   ├── appicon.ico        # Windows exe icon
│   └── appicon.gif        # runtime icon fallback for old Tk
├── bambu2ad5x.py          # conversion engine (stdlib only) + CLI
├── bambu2ad5x_gui.py      # Tkinter GUI
├── ad5x_template.json     # AD5X 0.4 nozzle machine template
├── build_exe.bat          # builds 3MF-To-AD5X.exe with PyInstaller
├── build_mac.sh           # builds 3MF-To-AD5X.app (universal2, or --native)
├── install.sh             # Linux installer / uninstaller (menu entry, commands, icons)
├── packaging/             # Linux .desktop entry + icons used by install.sh
├── run_gui.bat            # runs the GUI without building (Windows)
├── run_gui.sh             # runs the GUI without installing (Linux)
├── LICENSE
└── README.md
```

</details>

---

## 🙏 Credits

- 🌐 **[ForgeBridge](https://forgebridge.app)** — the website that inspired this project, and it can convert files online too. Go check it out!
- 🧡 **[OrcaSlicer](https://github.com/SoftFever/OrcaSlicer)** for the slicer and its open Flashforge profiles.
- 🤖 Vibe coded with [Claude](https://claude.ai).

## ⚖ License & disclaimer

Released under the [MIT License](LICENSE).

This is an unofficial community tool, not affiliated with Flashforge, Bambu Lab, Prusa, OrcaSlicer or ForgeBridge. Converted profiles are a best effort: **always check the result in the slicer preview** before printing, and keep a backup of your originals (especially with *Replace originals*). Use at your own risk.

<div align="center">

<br>

**If this saved you time, drop a ⭐ on the repo!**

</div>
