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

# Carpeta de trabajo
export CODE="$HOME/code"
alias code-dir="cd $CODE"

# Configuración solo de esta máquina (tokens, rutas de empresa...). No va al repo.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
