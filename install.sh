#!/usr/bin/env bash
# 3MF To AD5X - Linux installer
#
#   ./install.sh                  install for the current user (~/.local), no root needed
#   sudo ./install.sh             install system-wide (/usr/local)
#   ./install.sh --prefix DIR     install somewhere else
#   ./install.sh --no-extras      skip Pillow / tkinterdnd2 (thumbnails + drag & drop)
#   ./install.sh --no-desktop     skip the menu entry and icons (CLI + launcher only)
#   ./install.sh --uninstall      remove everything this script installed
#   ./install.sh --uninstall --purge   ...and also delete saved settings
#
# After installing you get:
#   3mf-to-ad5x-gui [files...]    the GUI (also in your application menu)
#   3mf-to-ad5x model.3mf         the command line converter
set -euo pipefail

NAME="3mf-to-ad5x"
SRC="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"

if [ "$(id -u)" -eq 0 ]; then PREFIX="/usr/local"; else PREFIX="${HOME}/.local"; fi
EXTRAS=1; DESKTOP=1; UNINSTALL=0; PURGE=0

usage() { sed -n '2,16p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
  case "$1" in
    --prefix)     [ $# -ge 2 ] || { echo "--prefix needs a directory" >&2; exit 2; }; PREFIX="$2"; shift ;;
    --prefix=*)   PREFIX="${1#*=}" ;;
    --no-extras)  EXTRAS=0 ;;
    --no-desktop) DESKTOP=0 ;;
    --uninstall)  UNINSTALL=1 ;;
    --purge)      PURGE=1 ;;
    -h|--help)    usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

mkdir -p "$PREFIX"
PREFIX="$(cd "$PREFIX" && pwd)"
APPDIR="$PREFIX/share/$NAME"
BINDIR="$PREFIX/bin"
APPS="$PREFIX/share/applications"
ICONS="$PREFIX/share/icons/hicolor"
SIZES="48 64 128 256 512"

if [ -t 1 ]; then B=$'\033[1m'; G=$'\033[32m'; Y=$'\033[33m'; R=$'\033[31m'; N=$'\033[0m'; else B=""; G=""; Y=""; R=""; N=""; fi
say()  { printf '%s\n' "$*"; }
ok()   { printf '%s✓%s %s\n' "$G" "$N" "$*"; }
warn() { printf '%s!%s %s\n' "$Y" "$N" "$*" >&2; }
die()  { printf '%s✗ %s%s\n' "$R" "$*" "$N" >&2; exit 1; }

refresh_caches() {
  if command -v update-desktop-database >/dev/null 2>&1; then update-desktop-database "$APPS" >/dev/null 2>&1 || true; fi
  if command -v gtk-update-icon-cache >/dev/null 2>&1; then gtk-update-icon-cache -q -t "$ICONS" >/dev/null 2>&1 || true; fi
}

# ------------------------------------------------------------------------------------------ uninstall
if [ "$UNINSTALL" -eq 1 ]; then
  say "${B}Uninstalling 3MF To AD5X from $PREFIX${N}"
  rm -f  "$BINDIR/$NAME" "$BINDIR/$NAME-gui" "$APPS/$NAME.desktop"
  rm -rf "$APPDIR"
  for s in $SIZES; do rm -f "$ICONS/${s}x${s}/apps/$NAME.png"; done
  refresh_caches
  if [ "$PURGE" -eq 1 ]; then
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/3MF To AD5X"
    ok "Removed saved settings"
  fi
  ok "Uninstalled"
  exit 0
fi

# ------------------------------------------------------------------------------------------ checks
say "${B}Installing 3MF To AD5X${N}  ->  $PREFIX"

for f in bambu2ad5x.py bambu2ad5x_gui.py ad5x_template.json assets/appicon.png packaging/$NAME.desktop; do
  [ -f "$SRC/$f" ] || die "Missing $f next to install.sh - run this from a complete clone of the repo."
done

PY=""
for c in python3 python; do
  if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 8) else 1)' 2>/dev/null; then
    PY="$(command -v "$c")"; break
  fi
done
[ -n "$PY" ] || die "Python 3.8 or newer is required (install python3 with your package manager)."
ok "Python: $PY ($("$PY" -c 'import platform; print(platform.python_version())'))"

distro_hint() {
  local id="" like=""
  if [ -r /etc/os-release ]; then
    id="$(sed -n 's/^ID=//p' /etc/os-release | tr -d '"' | head -1)"
    like="$(sed -n 's/^ID_LIKE=//p' /etc/os-release | tr -d '"' | head -1)"
  fi
  case " $id $like " in
    *" debian "*|*" ubuntu "*) echo "sudo apt install python3-tk python3-venv" ;;
    *" fedora "*|*" rhel "*|*" centos "*) echo "sudo dnf install python3-tkinter" ;;
    *" arch "*)     echo "sudo pacman -S tk" ;;
    *" suse "*|*" opensuse "*) echo "sudo zypper install python3-tk" ;;
    *" alpine "*)   echo "sudo apk add python3-tkinter" ;;
    *" void "*)     echo "sudo xbps-install python3-tkinter" ;;
    *)              echo "install the Tk bindings for Python 3 (often called python3-tk / python3-tkinter)" ;;
  esac
}

HAVE_TK=1
if ! "$PY" -c 'import tkinter' >/dev/null 2>&1; then
  HAVE_TK=0
  warn "Python's tkinter is not installed - the GUI needs it (the command line tool works without it)."
  warn "Install it with:  $(distro_hint)"
  warn "Continuing; the GUI will work as soon as tkinter is installed - no need to re-run this script."
elif ! "$PY" -c 'import tkinter,sys; sys.exit(0 if tkinter.TkVersion >= 8.6 else 1)' >/dev/null 2>&1; then
  warn "Your Tk is older than 8.6 - the GUI may render badly. Install a newer Tk / Python."
else
  ok "tkinter: OK"
fi

# ------------------------------------------------------------------------------------------ app files
mkdir -p "$APPDIR/assets" "$BINDIR"
install -m 644 "$SRC/bambu2ad5x.py" "$SRC/bambu2ad5x_gui.py" "$SRC/ad5x_template.json" "$APPDIR/"
install -m 644 "$SRC/assets/appicon.png" "$APPDIR/assets/"
[ -f "$SRC/assets/appicon.gif" ] && install -m 644 "$SRC/assets/appicon.gif" "$APPDIR/assets/"
[ -f "$SRC/LICENSE" ] && install -m 644 "$SRC/LICENSE" "$APPDIR/"
ok "Program files -> $APPDIR"

# ------------------------------------------------------------------------------------------ optional extras (private venv)
RUNPY="$PY"
if [ "$EXTRAS" -eq 1 ]; then
  VENV="$APPDIR/venv"
  if [ -x "$VENV/bin/python" ] || "$PY" -m venv --system-site-packages "$VENV" >/dev/null 2>&1; then
    if "$VENV/bin/python" -m pip install --quiet --disable-pip-version-check --upgrade pillow tkinterdnd2 >/dev/null 2>&1; then
      RUNPY="$VENV/bin/python"
      ok "Extras installed (smooth thumbnails + drag & drop)"
    else
      rm -rf "$VENV"
      warn "Could not download Pillow / tkinterdnd2 (offline?). Continuing without thumbnails + drag & drop."
      warn "Re-run ./install.sh later to add them."
    fi
  else
    rm -rf "$VENV"
    warn "Could not create a virtualenv (Debian/Ubuntu: sudo apt install python3-venv). Continuing without extras."
  fi
else
  rm -rf "$APPDIR/venv"
fi

# ------------------------------------------------------------------------------------------ launchers
write_launcher() {   # $1 = target path, $2 = script name
  {
    printf '#!/usr/bin/env bash\n# Generated by install.sh - launcher for 3MF To AD5X\n'
    printf 'exec %q %q "$@"\n' "$RUNPY" "$APPDIR/$2"
  } > "$1"
  chmod 755 "$1"
}
write_launcher "$BINDIR/$NAME"     bambu2ad5x.py
write_launcher "$BINDIR/$NAME-gui" bambu2ad5x_gui.py
ok "Commands -> $BINDIR/$NAME  and  $BINDIR/$NAME-gui"

# ------------------------------------------------------------------------------------------ desktop entry + icons
if [ "$DESKTOP" -eq 1 ]; then
  mkdir -p "$APPS"
  sed "s|@BIN@|$BINDIR|g" "$SRC/packaging/$NAME.desktop" > "$APPS/$NAME.desktop"
  chmod 644 "$APPS/$NAME.desktop"
  for s in $SIZES; do
    if [ -f "$SRC/packaging/icons/$NAME-$s.png" ]; then
      mkdir -p "$ICONS/${s}x${s}/apps"
      install -m 644 "$SRC/packaging/icons/$NAME-$s.png" "$ICONS/${s}x${s}/apps/$NAME.png"
    fi
  done
  refresh_caches
  ok "Application menu entry (search for \"3MF To AD5X\")"
fi

# ------------------------------------------------------------------------------------------ verify
if "$BINDIR/$NAME" --help >/dev/null 2>&1; then
  ok "Command line tool works"
else
  warn "The command line tool failed to start - run: $BINDIR/$NAME --help"
fi

if [ "$HAVE_TK" -eq 1 ]; then
  if [ -n "${DISPLAY:-}" ]; then
    if out="$("$BINDIR/$NAME-gui" --selftest 2>&1)"; then
      ok "GUI self-test passed"
    else
      warn "GUI self-test failed:"; printf '%s\n' "$out" | tail -5 >&2
    fi
  else
    say "  (no display detected - skipped the GUI self-test)"
  fi
fi

case ":$PATH:" in
  *":$BINDIR:"*) ;;
  *) warn "$BINDIR is not on your PATH. Add this to ~/.bashrc (or ~/.zshrc):"
     warn "    export PATH=\"$BINDIR:\$PATH\"" ;;
esac

say ""
say "${B}Done.${N}  Start the GUI from your app menu, or run:  ${B}$NAME-gui${N}"
say "Command line:  ${B}$NAME model.3mf${N}      Remove:  ${B}./install.sh --uninstall${N}"
