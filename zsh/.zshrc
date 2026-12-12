# ~/.zshrc — gestionado desde ~/dotfiles

# Homebrew (Apple Silicon e Intel)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Historial
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

# Autocompletado
autoload -Uz compinit && compinit

# Herramientas
command -v mise     >/dev/null && eval "$(mise activate zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"
command -v fzf      >/dev/null && source <(fzf --zsh)

# --- Alias ---
alias ls="eza --group-directories-first"
alias ll="eza -la --git --group-directories-first"
alias cat="bat --paging=never"
alias ..="cd .."
alias ...="cd ../.."

# git
alias g="git"
alias gs="git status -sb"
alias gco="git checkout"
alias gcb="git checkout -b"
alias gl="git log --oneline --graph --decorate -20"
alias gp="git push"
alias gpl="git pull"

# pnpm / proyectos TS
alias p="pnpm"
alias pi="pnpm install"
alias pd="pnpm dev"
alias pt="pnpm test"
alias pl="pnpm lint"
alias ptc="pnpm tsc --noEmit"   # typecheck sin compilar

# GitHub
alias prc="gh pr create --fill"
alias prv="gh pr view --web"

# --- Producto: plantillas y carpeta de producto ---
export DOTFILES="$HOME/dotfiles"

# tpl                -> lista plantillas sueltas
# tpl work-log [dst] -> copia la plantilla a ./dst.md
tpl() {
  local dir="$DOTFILES/templates"
  if [ -z "$1" ]; then
    ls "$dir" | grep '\.md$' | sed 's/\.md$//'
    echo "(carpeta de producto completa: producto-init <nombre>)"
    return
  fi
  local src="$dir/$1.md"
  [ -f "$src" ] || { echo "No existe la plantilla '$1'. Disponibles:"; tpl; return 1; }
  local dst="${2:-$1}.md"
  [ -e "$dst" ] && { echo "Ya existe $dst"; return 1; }
  cp "$src" "$dst" && echo "Creado $dst"
}

# producto-init ucademy -> crea ~/code/ucademy-producto con la estructura de producto
# Es PERSONAL y local: no se sube ni a este repo ni al de la empresa.
producto-init() {
  [ -z "$1" ] && { echo "Uso: producto-init <nombre>   (crea \$CODE/<nombre>-producto)"; return 1; }
  local dst="$CODE/$1-producto"
  [ -e "$dst" ] && { echo "Ya existe $dst"; return 1; }
  mkdir -p "$CODE"
  cp -R "$DOTFILES/templates/producto" "$dst"
  (cd "$dst" && git init -q && git add -A && git commit -qm "chore: init product folder") >/dev/null 2>&1
  echo "Creada $dst (git local, sin remoto)"
  echo "Siguiente: entra en el repo de la empresa y ejecuta  producto-link $dst"
}

# producto-link ~/code/ucademy-producto -> conecta la carpeta de producto con el repo actual
# Escribe en CLAUDE.local.md y .claude/settings.local.json (ambos ignorados por git)
producto-link() {
  local dir="${1:-}"
  [ -z "$dir" ] && { echo "Uso: producto-link <carpeta-de-producto>"; return 1; }
  dir="$(cd "$dir" 2>/dev/null && pwd)" || { echo "No existe la carpeta"; return 1; }
  local root; root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Ejecútalo dentro de un repo"; return 1; }
  local md="$root/CLAUDE.local.md"
  if ! grep -q "Carpeta de producto:" "$md" 2>/dev/null; then
    printf "\n## Carpeta de producto\nCarpeta de producto: %s\n@%s/README.md\n" "$dir" "$dir" >> "$md"
  fi
  mkdir -p "$root/.claude"
  local st="$root/.claude/settings.local.json"
  [ -f "$st" ] || echo '{}' > "$st"
  jq --arg d "$dir" '.permissions.additionalDirectories = ((.permissions.additionalDirectories // []) + [$d] | unique)' \
    "$st" > "$st.tmp" && mv "$st.tmp" "$st"
  echo "Enlazada $dir con $(basename "$root")"
}

# --- Worktrees: una copia aislada del repo por tarea ---
# wt feat/mi-tarea   -> crea ../<repo>-wt/feat-mi-tarea, copia .env y config local, instala y entra
# wtls               -> lista worktrees
# wtrm feat/mi-tarea -> borra el worktree (la rama se conserva)
wt() {
  [ -z "$1" ] && { echo "Uso: wt <rama>"; return 1; }
  local root; root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Ejecútalo dentro de un repo"; return 1; }
  local repo; repo="$(basename "$root")"
  local dir; dir="$(dirname "$root")/${repo}-wt/${1//\//-}"
  if git -C "$root" show-ref --verify --quiet "refs/heads/$1"; then
    git -C "$root" worktree add "$dir" "$1" || return 1
  else
    git -C "$root" worktree add -b "$1" "$dir" || return 1
  fi
  for f in "$root"/.env*; do [ -f "$f" ] && cp "$f" "$dir/"; done
  [ -f "$root/CLAUDE.local.md" ] && cp "$root/CLAUDE.local.md" "$dir/"
  [ -f "$root/.claude/settings.local.json" ] && mkdir -p "$dir/.claude" && cp "$root/.claude/settings.local.json" "$dir/.claude/"
  cd "$dir" || return 1
  [ -f package.json ] && pnpm install
  local port=3001
  while lsof -iTCP:"$port" -sTCP:LISTEN >/dev/null 2>&1; do port=$((port + 1)); done
  export PORT="$port"
  echo ""
  echo "Worktree listo en $dir"
  echo "Arrancar en otro puerto:  PORT=$port pnpm dev   (si usa Vite: pnpm dev --port $port)"
  echo "Agente aislado aquí:      claude"
}
alias wtls="git worktree list"
wtrm() {
  [ -z "$1" ] && { echo "Uso: wtrm <rama>"; return 1; }
  local root; root="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)" || { echo "Ejecútalo dentro de un repo"; return 1; }
  root="$(dirname "$root")"
  local dir; dir="$(dirname "$root")/$(basename "$root")-wt/${1//\//-}"
  git -C "$root" worktree remove "$dir" && echo "Borrado $dir (la rama $1 sigue existiendo)"
}

# Carpeta de trabajo
export CODE="$HOME/code"
alias code-dir="cd $CODE"

# Configuración solo de esta máquina (tokens, rutas de empresa...). No va al repo.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
