---
name: podar-instrucciones
description: "Audita CLAUDE.md, AGENTS.md, reglas y skills: mide su costo, quita lo inútil y pasa a código lo que se pueda. Usar con \"tengo demasiados skills\", \"limpia mi CLAUDE.md\" o \"gasto muchos tokens\"."
disable-model-invocation: true
---

# Podar instrucciones

Cada instrucción permanente se paga en todas las conversaciones y aun así se puede ignorar. Conserva solo lo que cambia el resultado y no se puede comprobar con código.

## 1. Inventario (solo lectura)

Lista las instrucciones del proyecto y las personales que el usuario incluya. Estima los tokens (caracteres ÷ 4) y separa:

- **Costo fijo:** archivos que se cargan siempre, y nombre más descripción de cada skill.
- **Costo por uso:** cuerpo del skill y sus referencias.

Busca duplicados, contradicciones, rutas o comandos que ya no existen, y skills que compiten por la misma petición. Si hay historial, anota cuáles se usaron de verdad.

## 2. Clasificar cada regla

| Tipo | Acción |
|---|---|
| Repite lo que el código, los tipos o el lint ya dicen | Borrar |
| Se puede comprobar | Convertir en tipo, lint, test o CI, y luego borrar |
| Pasos que siempre se repiten igual | Convertir en script o plantilla |
| Solo aplica a una carpeta o tarea | Mover a una regla local o un skill |
| Exige criterio y cambia el resultado | Conservar, más corta |
| Seguridad, permisos, legal u operación | Conservar hasta que exista un control probado que la reemplace |

## 3. Proponer

Muestra la tabla con el ahorro estimado y espera aprobación antes de borrar o editar. No toques archivos personales ni skills de terceros sin permiso específico. Verifica que los archivos estén en git o guarda una copia.

## 4. Comprobar las dudosas

Para reglas caras o de valor incierto, compara con y sin ellas:

1. Elige 2 o 3 tareas reales con un criterio de éxito definido antes de ejecutar.
2. Ejecuta cada tarea varias veces en cada condición, en sesiones nuevas.
3. Evalúa con tests. Si hace falta un juez, que no sepa qué versión está viendo.
4. Si no mejora nada, propón quitarla. Si los resultados varían mucho, di que no es concluyente.

Avisa del costo antes de empezar. Repite solo al cambiar de modelo o cuando una regla importante falle.

## Respuesta final

Tokens fijos antes y después, qué se borró, qué pasó a código y cómo se probó, qué se conservó y por qué, y qué sigue en duda.
