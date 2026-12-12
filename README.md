# dotfiles

Configuración de mi entorno de trabajo en macOS (TypeScript / Product Engineering).

## Instalar en un Mac nuevo

```bash
git clone https://github.com/<tu-usuario>/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x bootstrap.sh
./bootstrap.sh
```

Si el repo es privado y aún no tienes git configurado, descárgalo como ZIP desde GitHub,
descomprímelo en `~/dotfiles` y ejecuta el script.

## Qué hay

| Archivo | Para qué |
|---|---|
| `Brewfile` | CLI y apps que se instalan con Homebrew |
| `bootstrap.sh` | Instala todo y enlaza la configuración |
| `zsh/.zshrc` | Shell, alias de git y pnpm |
| `git/.gitconfig` | Git con delta, rebase en pull, alias |
| `config/` | mise (Node), Starship (prompt), Ghostty (terminal) |
| `claude/` | Claude Code: `CLAUDE.md` global, `settings.json` (permisos), comandos `/spec` y `/pr`, plantilla de CLAUDE.md por repo |
| `vscode/` | Ajustes y extensiones de VS Code |

## Claude Code
- **Capas**: `claude/CLAUDE.md` (global, cómo trabajo) → `CLAUDE.md` en cada repo (stack, comandos, arquitectura; parte de `claude/templates/project-CLAUDE.md`) → `CLAUDE.local.md` (notas personales, no se commitea).
- **Lo crítico va en `settings.json`** (push, `.env`, `reset --hard`), no solo en prosa. Si la empresa usa *managed settings*, esas mandan.
- **Mantenimiento**: si Claude repite un error dos veces, añade una regla; poda el archivo una vez al mes.

## Lo que NO va en este repo
- Nombre y email de git → `~/.gitconfig.local`
- Tokens, rutas de la empresa → `~/.zshrc.local`
- Claves SSH, nunca
