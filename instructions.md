# Setup del portátil — Primer día

Guía para dejar el Mac del trabajo listo con mis dotfiles. Tiempo total: **~1 hora** (casi todo esperando).

> **Antes del lunes (desde casa):** el repo `dotfiles` de GitHub tiene que ser **público**.
> Si es privado, no se puede clonar sin iniciar sesión con la cuenta personal.
> GitHub → repo `dotfiles` → Settings → Danger Zone → Change visibility → Public.

---

## ✅ Checklist rápida

- [ ] 1. Alta del Mac y actualizaciones
- [ ] 2. Preguntar a IT: permisos de admin + política de IA
- [ ] 3. Instalar Xcode Command Line Tools
- [ ] 4. Clonar `dotfiles`
- [ ] 5. Ejecutar `bootstrap.sh`
- [ ] 6. Conectar GitHub (cuenta de la empresa)
- [ ] 7. Abrir Ghostty y comprobar que todo funciona
- [ ] 8. Remates manuales (VS Code, Raycast, Claude Code)
- [ ] 9. Arrancar un proyecto de la empresa

---

## 1. Alta del Mac (~15 min)

Encender, crear usuario, login corporativo y dejar que terminen las actualizaciones.
**No instalar nada más todavía.**

## 2. Preguntar a IT o a mi responsable (2 min)

- [ ] ¿Tengo **permisos de administrador** / puedo instalar software?
  → Sin ellos, Homebrew no funciona. Pedirlos a IT.
- [ ] ¿Cuál es la **política de herramientas de IA** (Claude Code, Cursor, Copilot)? ¿Hay **licencia de empresa**?
  → No instalar Claude Code con mi cuenta personal hasta tener respuesta.

Aprovechar para preguntar también:
- [ ] ¿Usamos VS Code o Cursor? (si es Cursor, cambiar `visual-studio-code` por `cursor` en el `Brewfile`)
- [ ] ¿Cuál es la organización de GitHub y qué repo debería clonar primero?

## 3. Herramientas de Apple (5–10 min)

Abrir **Terminal** (Cmd+Espacio → "Terminal"):

```bash
xcode-select --install
```

Aceptar la ventana y esperar a que termine. Con esto ya hay `git`.

## 4. Descargar mis dotfiles

```bash
git clone https://github.com/TU-USUARIO/dotfiles.git ~/dotfiles
```

> Si falla con "Repository not found": el repo sigue siendo privado. Ponerlo público desde el móvil
> (github.com → repo → Settings) o descargarlo como ZIP y descomprimirlo en `~/dotfiles`.

## 5. Ejecutar el script (15–20 min)

```bash
cd ~/dotfiles
chmod +x bootstrap.sh
./bootstrap.sh
```

Me va a pedir:

| Qué pide | Qué poner |
|---|---|
| **Password** | La contraseña del Mac. Al escribir **no se ve nada**; es normal |
| **Nombre completo** | Mi nombre y apellidos |
| **Email del trabajo** | El de la empresa (el mismo de la cuenta de GitHub de la empresa) |
| **Passphrase** de la clave SSH | Una contraseña para la llave. Mac la guarda en el llavero |

> Si se instaló Xcode Tools en este mismo momento, el script se para: volver a lanzar `./bootstrap.sh`.
> Si algo falla a mitad: arreglarlo y **volver a lanzar el script**. Está hecho para repetirse sin romper nada.

## 6. Conectar GitHub (cuenta de la empresa)

```bash
gh auth login
```

Elegir en orden:
1. **GitHub.com**
2. **SSH**
3. Subir la clave que ofrece (`~/.ssh/id_ed25519.pub`) → **Yes**
4. **Login with a web browser** → copiar el código → iniciar sesión con la cuenta **de la empresa**

## 7. Abrir Ghostty y comprobar

Cerrar Terminal y abrir **Ghostty** (a partir de ahora, esta es mi terminal).

```bash
node -v                 # debe salir v22.x o similar
pnpm -v                 # debe salir una versión
git config user.email   # mi email del trabajo
ssh -T git@github.com   # "Hi <usuario>! You've successfully authenticated"
```

- [ ] Todo responde bien

## 8. Remates manuales (5 min)

- [ ] **VS Code**: si el script dijo que no encontraba `code`:
  abrir VS Code → `Cmd+Shift+P` → "Shell Command: Install 'code' command in PATH" → volver a lanzar `./bootstrap.sh`
- [ ] **Raycast**: abrirlo y seguir el asistente. Para usarlo con Cmd+Espacio, antes desactivar el atajo de Spotlight en
  Ajustes del Sistema → Teclado → Atajos de teclado → Spotlight
- [ ] **Claude Code**: **solo** si en el paso 2 me dieron OK, con la cuenta/licencia que indiquen y siguiendo la documentación oficial.
  Comprobar después que lee mis preferencias: `ls ~/.claude/CLAUDE.md`
- [ ] **Figma, Loom, TablePlus, Bruno**: abrir cada una una vez e iniciar sesión cuando toque

## 9. La prueba de verdad: arrancar un proyecto

```bash
cd ~/code
git clone git@github.com:EMPRESA/REPO.git
cd REPO
cat README.md        # leer cómo se arranca
pnpm install
pnpm dev
```

- [ ] La app se abre en local → **entorno listo** 🎉

Si falla, lo normal es que falte algo propio del proyecto:
- Un archivo **`.env`** → preguntar al equipo dónde se consiguen las variables
- Una **base de datos u otros servicios** → abrir OrbStack y buscar en el README algo tipo `docker compose up -d`
- Una **versión concreta de Node** → `mise install` dentro de la carpeta del repo

Preguntar esto el primer día es lo normal.

---

## 🆘 Si algo se rompe

| Error | Qué significa | Qué hacer |
|---|---|---|
| `Permission denied` / pide admin | No tengo permisos de administrador | Hablar con IT |
| Una app del Brewfile no se instala | La empresa la bloquea | Ignorarla o pedirla a IT. El script sigue |
| `command not found: brew` | Homebrew no se cargó en esta terminal | Cerrar y abrir la terminal |
| `command not found: node` / `pnpm` | mise no se ha activado | Abrir una terminal nueva o ejecutar `mise install` |
| `Permission denied (publickey)` al clonar | La clave SSH no está en GitHub | Repetir el paso 6 |
| `xcode-select: note: install requested` | Las herramientas de Apple se están instalando | Esperar y relanzar el script |

Si no está aquí: copiar el **error completo** y buscarlo, o preguntar a alguien del equipo.

---

## ☀️ Rutina diaria: abrir el entorno de trabajo

### Al empezar el día (~5 min)

**1. Abrir las apps base** (Raycast: Cmd+Espacio → escribir el nombre)
- [ ] Slack / herramienta de chat
- [ ] Gestor de tareas (Linear / Jira / lo que use el equipo) → **mirar qué tengo hoy**
- [ ] OrbStack (si el proyecto usa Docker)
- [ ] Ghostty

**2. Ir al proyecto y ponerlo al día** (en Ghostty)

```bash
z REPO                 # salta a la carpeta del proyecto (o: cd ~/code/REPO)
gs                     # ¿en qué rama estoy? ¿tengo cambios sin guardar?
git checkout main
gpl                    # traer lo último (git pull)
pi                     # pnpm install, por si alguien añadió dependencias
```

**3. Levantar servicios y app**

```bash
docker compose up -d   # solo si el proyecto usa base de datos/servicios en Docker
pd                     # pnpm dev → arranca la app
```

> Truco: dejar `pnpm dev` corriendo en una pestaña de Ghostty (Cmd+T para nueva pestaña) y trabajar en otra.

**4. Abrir el editor y el agente**

```bash
code .                 # abre el proyecto en VS Code
claude                 # Claude Code en otra pestaña (si está aprobado)
```

**5. Empezar una tarea**

```bash
gcb feat/nombre-corto  # nueva rama para la tarea (git checkout -b)
```

**6. Pestañas del navegador fijas**
- [ ] La app en local (`localhost:XXXX`)
- [ ] Monitor de errores (Sentry o el que usen)
- [ ] Analytics (PostHog / Amplitude / Mixpanel)
- [ ] Figma del proyecto

> Truco: guardar todas estas como **Quicklinks en Raycast** o como un grupo de pestañas en el navegador,
> para abrirlas todas de una vez.

### Durante el día

| Quiero... | Comando |
|---|---|
| Ver qué he cambiado | `gs` y `git diff` |
| Comprobar tipos antes de subir | `ptc` (`pnpm tsc --noEmit`) |
| Pasar el linter | `pl` |
| Pasar los tests | `pt` |
| Guardar cambios | `git add -A && git commit -m "feat: ..."` |
| Subir la rama | `gp` |
| Abrir el Pull Request | `prc` |
| Ver el PR en el navegador | `prv` |
| Buscar algo en el código | `rg "texto"` |
| Buscar un comando que usé antes | `Ctrl+R` |
| Ramas en las que he trabajado | `git recent` |
| Deshacer el último commit (sin perder cambios) | `git undo` |

### Al terminar el día (~3 min)

```bash
gs                     # ¿algo sin guardar?
g wip && gp            # si me quedo a medias: commit "wip" y push, para no perder nada
```

- [ ] Parar `pnpm dev` con **Ctrl+C**
- [ ] Parar Docker si lo usé: `docker compose down`
- [ ] Apuntar en mi **work log** qué hice hoy y qué queda para mañana (2 líneas)
- [ ] Actualizar el estado de mis tareas en el gestor

---

## 📎 Chuleta de alias

| Alias | Hace |
|---|---|
| `gs` | git status |
| `gco` / `gcb` | cambiar de rama / crear rama |
| `gl` | historial reciente en gráfico |
| `gp` / `gpl` | push / pull |
| `p` / `pi` / `pd` | pnpm / install / dev |
| `pt` / `pl` / `ptc` | tests / lint / typecheck |
| `prc` / `prv` | crear PR / ver PR en web |
| `ll` | listar archivos con detalle y estado git |
| `z carpeta` | saltar a una carpeta usada antes |
| `git undo` / `git amend` / `git wip` | deshacer commit / añadir al último / guardar a medias |
