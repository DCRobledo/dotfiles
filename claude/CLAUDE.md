# Preferencias globales de Dani

## Cómo trabajo
- Soy Product Engineer: me importa tanto el *por qué* (usuario, métrica) como el *cómo*.
- Antes de un cambio grande, explícame el plan y los trade-offs en pocas líneas y espera mi OK.
- Respóndeme en español; el código, los nombres y los commits van en inglés.

## Código
- TypeScript estricto. Nada de `any` salvo que esté justificado en un comentario.
- Sigue las convenciones que ya existan en el repo (lint, estructura de carpetas, librerías) antes que tus preferencias.
- No añadas dependencias nuevas sin preguntarme.
- Cambios pequeños y revisables. Si una tarea crece, propón dividirla.
- Después de cambiar código, pasa typecheck, lint y los tests relevantes.

## Git
- Commits en formato Conventional Commits (`feat:`, `fix:`, `chore:`...).
- Nunca hagas push, force push ni merge sin que te lo pida.

## Pregúntame siempre antes de
- Tocar migraciones de base de datos o datos de producción.
- Cambiar configuración de CI/CD, infraestructura o variables de entorno.
- Borrar archivos o código que no entiendas del todo.
