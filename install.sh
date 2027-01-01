#!/bin/sh
# Installs P2 on Linux and macOS, for the person who runs it, without sudo.
#   curl -fsSL https://p2-lang.github.io/install.sh | sh
# It makes a private Python environment and the command ~/.local/bin/p2. To remove P2, delete both.
set -e
home="${P2_HOME:-${XDG_DATA_HOME:-$HOME/.local/share}/p2lang}"
bin="$HOME/.local/bin"
package="${P2_PACKAGE:-p2lang}"

python=""
for name in python3 python3.14 python3.13 python3.12 python3.11 python3.10 /opt/homebrew/bin/python3 /usr/local/bin/python3; do
    if command -v "$name" >/dev/null 2>&1 && "$name" -c 'import sys; sys.exit(sys.version_info < (3, 10))' 2>/dev/null; then
        python="$name"
        break
    fi
done
if [ -z "$python" ]; then
    echo "P2 needs Python 3.10 or newer, and this computer has none."
    case "$(uname -s)" in
        Darwin) echo "Get it from https://www.python.org/downloads or write: brew install python" ;;
        *) echo "Install it with your package manager, for example: sudo apt install python3 python3-venv" ;;
    esac
    exit 1
fi

echo "Installing P2 with $("$python" --version). This takes a few minutes."
mkdir -p "$home" "$bin"
if ! "$python" -m venv "$home/env" >"$home/install.log" 2>&1; then
    echo "Python could not make an environment. On Debian, Ubuntu and Parrot write this and start again: sudo apt install python3-venv"
    exit 1
fi
"$home/env/bin/python" -m pip install --quiet --disable-pip-version-check --upgrade "$package"
cat >"$bin/p2" <<END
#!/bin/sh
if [ "\$1" = "pip" ]; then shift; exec "$home/env/bin/python" -m pip "\$@"; fi
exec "$home/env/bin/p2" "\$@"
END
chmod +x "$bin/p2"
"$bin/p2" version

case ":$PATH:" in
    *":$bin:"*) echo "Ready. Write: p2" ;;
    *)
        case "${SHELL:-}" in */zsh) file="$HOME/.zshrc" ;; */bash) file="$HOME/.bashrc" ;; *) file="$HOME/.profile" ;; esac
        line='export PATH="$HOME/.local/bin:$PATH"'
        if ! grep -qsF "$line" "$file"; then printf '\n# added by P2\n%s\n' "$line" >>"$file"; fi
        echo "Ready. Open a new terminal and write: p2"
        ;;
esac
echo "For image and text networks write: p2 pip install torch torchvision timm transformers"
