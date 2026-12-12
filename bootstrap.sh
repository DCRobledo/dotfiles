#!/usr/bin/env bash
# bootstrap.sh — deja un Mac nuevo listo para trabajar.
# Uso: git clone <tu-repo> ~/dotfiles && cd ~/dotfiles && ./bootstrap.sh
# Se puede ejecutar varias veces sin romper nada.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
info() { printf "\n\033[1;34m==> %s\033[0m\n" "$1"; }

# 1. Herramientas de línea de comandos de Apple (git, compiladores)
if ! xcode-select -p >/dev/null 2>&1; then
  info "Instalando Xcode Command Line Tools (acepta la ventana y vuelve a lanzar el script)"
  xcode-select --install
  exit 0
fi

# 2. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  info "Instalando Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
if [ -x /opt/homebrew/bin/brew ]; then eval "$(/opt/homebrew/bin/brew shellenv)"; fi
if [ -x /usr/local/bin/brew ]; then eval "$(/usr/local/bin/brew shellenv)"; fi

# 3. Paquetes y apps
info "Instalando paquetes del Brewfile"
brew bundle --file="$DOTFILES/Brewfile" || echo "Alguna app no se instaló (puede que la empresa lo bloquee). Sigo."

# 4. Enlaces simbólicos (hace copia de seguridad de lo que ya exista)
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.backup.$(date +%Y%m%d%H%M%S)"
  fi
  ln -sfn "$src" "$dst"
  echo "  $dst -> $src"
}
info "Enlazando configuración"
link "$DOTFILES/zsh/.zshrc"               "$HOME/.zshrc"
link "$DOTFILES/git/.gitconfig"           "$HOME/.gitconfig"
link "$DOTFILES/git/.gitignore_global"    "$HOME/.gitignore_global"
link "$DOTFILES/config/mise/config.toml"  "$HOME/.config/mise/config.toml"
link "$DOTFILES/config/starship.toml"     "$HOME/.config/starship.toml"
link "$DOTFILES/config/ghostty/config"    "$HOME/.config/ghostty/config"
link "$DOTFILES/claude/CLAUDE.md"         "$HOME/.claude/CLAUDE.md"
link "$DOTFILES/claude/settings.json"     "$HOME/.claude/settings.json"
link "$DOTFILES/claude/commands"          "$HOME/.claude/commands"
link "$DOTFILES/vscode/settings.json"     "$HOME/Library/Application Support/Code/User/settings.json"

# 5. Identidad de git (solo esta máquina, fuera del repo)
if [ ! -f "$HOME/.gitconfig.local" ]; then
  info "Configurando tu identidad de git para este portátil"
  read -r -p "  Nombre completo: " GIT_NAME
  read -r -p "  Email del trabajo: " GIT_EMAIL
  printf "[user]\n  name = %s\n  email = %s\n" "$GIT_NAME" "$GIT_EMAIL" > "$HOME/.gitconfig.local"
fi

# 6. Node LTS + pnpm
info "Instalando Node LTS y activando pnpm"
mise install
eval "$(mise activate bash)"
corepack enable || npm install -g pnpm

# 7. Extensiones de VS Code
if command -v code >/dev/null 2>&1; then
  info "Instalando extensiones de VS Code"
  while read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force >/dev/null || true
  done < "$DOTFILES/vscode/extensions.txt"
else
  echo "  Abre VS Code, pulsa Cmd+Shift+P > 'Shell Command: Install code in PATH' y relanza el script."
fi

# 8. Clave SSH nueva para este portátil
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
  info "Generando clave SSH para este portátil"
  EMAIL="$(git config --get user.email || echo "")"
  ssh-keygen -t ed25519 -C "$EMAIL" -f "$HOME/.ssh/id_ed25519"
  eval "$(ssh-agent -s)" >/dev/null
  ssh-add --apple-use-keychain "$HOME/.ssh/id_ed25519" 2>/dev/null || ssh-add "$HOME/.ssh/id_ed25519"
fi

# 9. Carpeta de código
mkdir -p "$HOME/code"

info "Listo. Pasos manuales que quedan:"
cat <<'EOF'
  1. gh auth login            -> elige GitHub.com, SSH y sube la clave que se acaba de generar
  2. Abre una terminal nueva (o Ghostty) para cargar la configuración
  3. Claude Code: SOLO después de confirmar la política de IA de la empresa
     y con la cuenta/licencia que te den. Instálalo con el método de la documentación oficial.
  4. Raycast: ábrelo y sustituye Spotlight por Cmd+Espacio (Ajustes del sistema > Teclado > Atajos)
EOF
