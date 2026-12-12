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
| `claude/` | Claude Code: `CLAUDE.md` global, `settings.json` (permisos), comandos (`/prototipo`, `/spec`, `/merge-ready`, `/pr`, `/actualizar-producto`), plantilla de CLAUDE.md por repo |
| `instructions.md` | Guía del primer día: setup del portátil y rutina diaria |
| `primeros-dias.md` | Checklist de los primeros 30 días y banco de preguntas |
| `templates/` | Carpeta de producto (`producto-init`) y plantillas sueltas como el work log (`tpl`) |
| `vscode/` | Ajustes y extensiones de VS Code |

## Claude Code
- **Capas**: `claude/CLAUDE.md` (global, cómo trabajo) → `CLAUDE.md` en cada repo (stack, comandos, arquitectura; parte de `claude/templates/project-CLAUDE.md`) → `CLAUDE.local.md` (notas personales, no se commitea).
- **Lo crítico va en `settings.json`** (push, `.env`, `reset --hard`), no solo en prosa. Si la empresa usa *managed settings*, esas mandan.
- **Mantenimiento**: si Claude repite un error dos veces, añade una regla; poda el archivo una vez al mes.

## Flujo de producto

```
conversación → /prototipo → validar → /spec → wt feat/x → construir → /merge-ready → /pr → lanzar → /actualizar-producto
```

| Comando | Dónde | Qué hace |
|---|---|---|
| `producto-init <nombre>` | Terminal | Crea `~/code/<nombre>-producto`: estrategia, user journey, métricas, decisiones, features y prototipos |
| `producto-link <carpeta>` | Terminal, dentro del repo | Conecta la carpeta de producto con el repo (vía `CLAUDE.local.md`, ignorado por git) |
| `wt <rama>` / `wtls` / `wtrm <rama>` | Terminal | Worktree aislado por tarea, con `.env` copiado y puerto libre |
| `tpl [nombre]` | Terminal | Lista o copia plantillas sueltas (work log) |
| `/prototipo <idea>` | Claude Code | Prototipo HTML no funcional para validar antes de construir |
| `/spec <idea>` | Claude Code | Spec corto, guardado en `features/` de la carpeta de producto |
| `/merge-ready` | Claude Code | Typecheck, lint, tests y revisión del diff (incluido coste y rendimiento) |
| `/pr` | Claude Code | Descripción de la PR |
| `/actualizar-producto` | Claude Code | Pone al día journey, feature, decisiones y métricas |

**La carpeta de producto es personal y local**: no se sube a este repo (es público) ni al de la empresa, salvo que el equipo decida adoptarla.

## Lo que NO va en este repo
- Nombre y email de git → `~/.gitconfig.local`
- Tokens, rutas de la empresa → `~/.zshrc.local`
- Claves SSH, nunca
- La carpeta de producto ni nada con información de la empresa
