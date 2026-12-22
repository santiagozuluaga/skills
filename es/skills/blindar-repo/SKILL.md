---
name: blindar-repo
description: "Audita cualquier repo y lo prepara para que agentes y personas escriban buen código: estructura, chequeos, tests y verificación. Usar con \"blinda este repo\", \"audita el proyecto\" o antes de automatizar PRs."
disable-model-invocation: true
---

# Blindar repo

Objetivo: que el camino fácil sea el correcto. Un agente copia lo que ve, así que cada atajo existente se reproduce.

## 1. Reconocer el proyecto

Lee manifiestos, configuración, CI, README, instrucciones para agentes y los últimos 50 commits. Anota lenguajes, tipo de proyecto, comandos reales y qué partes son críticas. En un monorepo, trata cada paquete por separado. No supongas el stack ni propongas cambiarlo.

Ejecuta los chequeos existentes y anota si pasan y cuánto tardan. Que algo esté configurado no prueba que funcione. Si el repo no es de confianza, pide permiso antes de ejecutar su código.

## 2. Auditar (solo lectura)

Evalúa cada capa como `sólida`, `parcial` o `ausente`, con un archivo o comando como evidencia:

1. **Código base:** una sola forma soportada de hacer cada cosa, límites claros entre módulos, sin código muerto que copiar.
2. **Análisis estático:** formato, lint, tipos si el lenguaje los permite, reglas de dependencias, secretos y dependencias vulnerables. Todo en CI y bloqueando el merge.
3. **Verificación:** tests de comportamiento y una forma repetible de usar el sistema real.
4. **Instrucciones escritas:** cuáles podrían ser un chequeo y cuáles están obsoletas.
5. **Revisión humana:** qué se revisa a mano que una máquina podría revisar.

Según el tipo de proyecto, mira además:

| Tipo | Puntos frecuentes |
|---|---|
| Frontend | Efectos y temporizadores usados como parche, estado duplicado, accesibilidad, tamaño del paquete |
| Backend o API | Validación en la entrada, permisos por recurso, N+1, tiempos límite, reintentos idempotentes |
| Móvil o escritorio | Trabajo pesado en el hilo de interfaz, permisos, modo sin conexión, versiones antiguas |
| Datos o ML | Esquemas, duplicados, ejecuciones repetibles, datos de entrenamiento filtrados en la prueba |
| CLI o librería | Códigos de salida, compatibilidad de la API pública, ejemplos que funcionan |
| Infraestructura | Plan antes de aplicar, permisos mínimos, estado protegido, vuelta atrás |

Cuenta los patrones que se propagan: supresiones de lint o tipos, errores tragados, copias casi iguales, comentarios que justifican un atajo e importaciones que cruzan límites.

## 3. Priorizar

Entrega como máximo 5 mejoras, ordenadas por frecuencia × daño ÷ esfuerzo. Para cada una: evidencia, cambio, capa y cómo se probará. Ajusta la exigencia al tamaño: un script personal no necesita la misma protección que un sistema de pagos.

Pide aprobación del plan antes de editar, salvo que el usuario ya haya pedido aplicarlo.

## 4. Aplicar, una mejora por commit o PR

1. **Frena casos nuevos.** Si hay muchas violaciones previas, congela la cuenta actual y falla solo si aumenta.
2. **Da un mensaje útil:** qué está mal, por qué y qué usar en su lugar.
3. **Prueba el chequeo:** falla con una violación real y pasa con el código correcto.
4. **Limpia lo viejo** en lotes pequeños, con los tests en verde.
5. **Borra** la regla escrita que el chequeo reemplaza.

Usa las herramientas del proyecto antes de agregar otra. No cambies el comportamiento del producto; si aparece un bug, repórtalo aparte.

## 5. ¿Listo para automatizar?

Responde `sí` solo si todo se cumple, y enumera lo que falta:

- CI bloquea el merge y es estable.
- Los flujos principales se pueden verificar en el sistema real.
- Quien verifica no es quien escribió el código.
- Hay vuelta atrás probada y monitoreo de errores.
- Autenticación, pagos, permisos, migraciones, borrados e infraestructura exigen aprobación humana.

## Respuesta final

Tabla de capas con evidencia, cambios y cómo se probaron, cuentas antes y después, lo que no se revisó y la siguiente mejora.
