---
name: depurar-desde-reproduccion
description: "Encuentra la causa raíz de un bug reproduciéndolo primero y descartando hipótesis con evidencia. Usar con \"se rompió\", \"este test empezó a fallar\", \"por qué se cae\", un error o un stack trace, o algo que ayer funcionaba, aunque el código venga pegado y la causa parezca obvia. No es para lentitud (usa optimizar-con-medicion)."
---

# Depurar desde la reproducción

Un arreglo que no se puede atar a un fallo reproducido es una suposición. Cada línea que se entrega debe venir de evidencia.

## 1. Reproducir

- Haz que falle a demanda con el comando, petición o test más pequeño posible. Anota la salida exacta.
- Usa la superficie donde se reportó: navegador, API, CLI o datos. Un test unitario que pasa no demuestra que el bug desapareció.
- Si no se reproduce, ajusta las condiciones: misma versión, mismos datos, mismo orden, concurrencia, carga. Agrega logs en la zona sospechosa y léelos mientras corre.
- Pide al usuario solo lo que no puedas alcanzar tú, y di qué ya intentaste.

No agregues funcionalidades ni otros cambios hasta entender este bug.

## 2. Encontrar la causa

1. Escribe de 2 a 4 causas posibles.
2. Para cada una, nombra la observación que la descartaría y hazla. Logs, un depurador, una entrada más pequeña o `git bisect` valen más que leer código y adivinar.
3. Empieza por la prueba que descarta más posibilidades.
4. Para cuando sobreviva una causa y puedas mostrar el mecanismo, no solo una coincidencia.

Si dos arreglos basados en la misma suposición fallaron, prueba la suposición antes de intentar un tercero.

## 3. Arreglar

1. Escribe un test que falle por la razón encontrada. Si un test sería muy costoso, conserva el comando de reproducción.
2. Haz el cambio más pequeño que arregle la causa, no el síntoma. Revierte lo que agregaste por una hipótesis que resultó falsa.
3. Revisa quién más llama al código que cambiaste.
4. Repite la reproducción en la misma superficie y luego corre los tests.

Si el mismo tipo de bug puede volver en otro lugar, usa correccion-a-regla. Antes de darlo por terminado, usa verificar-con-evidencia.

## Respuesta final

Qué estaba roto, la reproducción, la causa raíz con su evidencia, las hipótesis descartadas, el arreglo y la salida de la reproducción fallando antes y pasando después.
