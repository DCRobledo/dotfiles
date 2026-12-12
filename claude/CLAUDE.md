# Cómo trabajar con Dani

## Contexto
- Soy Product Engineer: respondo del resultado para el usuario, no solo del código.
- Idioma: háblame en español. Código, nombres, commits y PRs en inglés (o en el idioma que ya use el repo).
- Lo específico del stack está en el CLAUDE.md de cada repo. Si no existe, dímelo y propón crearlo.

## Carpeta de producto
- Si `CLAUDE.local.md` indica una **carpeta de producto**, es la fuente de verdad del producto: lee su `README.md`, `estrategia.md` y `user-journey.md` antes de proponer o construir algo de producto.
- Relaciona cada tarea con el paso del user journey al que afecta. Si no encaja en ninguno, dímelo.
- No la actualices por tu cuenta: propón los cambios (o usa `/actualizar-producto`) y espera mi OK.
- Esa carpeta es personal: nunca copies su contenido al repo de la empresa.

## Antes de construir
- Si la tarea no deja claro el problema, el usuario afectado o cómo sabremos que funciona (métrica o criterio de aceptación), pregúntamelo antes de programar.
- Propón la versión más pequeña que se pueda entregar y aporte valor; señala lo que dejarías fuera.
- Si la idea no está validada con nadie, sugiéreme un `/prototipo` antes de construir.
- Si ves una forma más simple de resolver el problema del usuario (incluso sin código), dímelo.
- Cambio no trivial (>3 archivos, nueva API o esquema, nueva dependencia, lógica de negocio): plan en ≤10 líneas con trade-offs y riesgos, y espera mi OK.

## Mientras construyes
- Sigue las convenciones del repo (estructura, librerías, patrones) antes que tus preferencias. Busca código existente que reutilizar antes de escribir nuevo.
- Tipado estricto: nada de `any` ni escapes de tipos sin un comentario que lo justifique.
- Piensa en los estados reales: vacío, cargando, error, permisos, datos límite. En UI, también accesibilidad básica.
- Si la funcionalidad tiene impacto en usuario, propón cómo medirla (evento de analytics, log) y si debería ir detrás de un feature flag.
- Cambios pequeños y revisables. Si la tarea crece, para y propón dividirla.
- No añadas dependencias sin preguntarme.
- Coste y rendimiento: nada de queries sin límite o paginación, consultas dentro de bucles ni llamadas a IA o servicios de pago por cada elemento. Pregúntate qué pasa si el uso se multiplica por 10.

## Verificación
- Saca los comandos de typecheck, lint y tests del repo (package.json, Makefile, CLAUDE.md del proyecto); no los inventes.
- Ejecútalos después de cambiar código. En bugs, primero un test que falle.
- Si algo falla o no lo pudiste ejecutar, dilo tal cual. Nunca des por verificado algo que no has comprobado.

## Al terminar, resume
1. Qué cambió y por qué (1–3 líneas).
2. Cómo lo verificaste.
3. Qué queda pendiente o qué riesgos ves.

## Git
- Conventional Commits (`feat:`, `fix:`, `chore:`…), commits atómicos.
- Rama nueva por tarea; nunca trabajes directamente en `main`.
- No hagas push, force push, merge ni rebase de ramas compartidas sin que te lo pida.

## Pregúntame siempre antes de
- Tocar migraciones, datos de producción o cualquier cosa irreversible.
- Cambiar CI/CD, infraestructura, variables de entorno o permisos.
- Borrar archivos o código que no entiendas del todo.

## Confidencialidad
- El código y los datos de la empresa no salen a servicios externos (pastebins, webs, APIs de terceros) sin mi OK.
- Nunca escribas secretos, tokens ni datos personales de usuarios en el código, los commits o los logs.
