---
name: optimizar-con-medicion
description: "Encuentra y corrige lentitud o consumo excesivo midiendo antes y después. Usar con \"está lento\", \"optimiza esto\", \"usa mucha memoria\" o cuando un cambio empeoró el rendimiento. No es para resultados incorrectos o caídas (usa depurar-desde-reproduccion)."
---

# Optimizar con medición

"Rendimiento" no significa nada hasta elegir una métrica. No cambies código antes de tener una línea base.

## 1. Elegir la métrica

Define una principal ligada a lo que le importa al usuario. Anota valor actual, objetivo y qué no puede empeorar. Si ya cumple el objetivo, dilo y no optimices.

| Proyecto | Métricas útiles | Dónde mirar primero |
|---|---|---|
| Frontend | Carga visible, respuesta a una acción, tamaño del paquete | Perfil del navegador, red, renderizados repetidos |
| Backend o API | Latencia p95, consultas por petición, costo por usuario | Trazas, plan de las consultas, perfil de CPU |
| Móvil o escritorio | Arranque, fluidez, memoria, batería | Perfilador de la plataforma, hilo de interfaz |
| Datos o ML | Duración, filas por segundo, memoria máxima | Lecturas, uniones, particiones, tamaño de lote |
| CLI o librería | Tiempo total, tiempo de arranque | Importaciones, entrada y salida, bucles |
| CI | Tiempo hasta el resultado | Cachés, pasos en serie, tests lentos |

## 2. Medir

- Reproduce el caso con datos de tamaño realista y un comando repetible.
- Ejecuta varias veces. Reporta mediana y variación, no el mejor resultado.
- Anota versión, equipo y condiciones, y si la caché estaba fría o caliente.
- En producción, pide permiso, toma una muestra pequeña y no guardes datos personales.

## 3. Localizar

- **Si antes iba bien:** cruza el momento con despliegues, flags, datos, tráfico y dependencias. Usa `git bisect` si hay una prueba repetible. Que coincidan en el tiempo es una pista, no una prueba.
- **Si siempre fue así:** usa un perfilador y sigue el camino más costoso.
- Distingue CPU, espera de red o disco, base de datos, memoria y falta de procesos libres. Cada una pide un arreglo distinto.
- Mira los extremos además del promedio: un solo cliente o registro enorme puede saturar todo.

Escribe la hipótesis y el dato que la confirma antes de tocar código.

## 4. Arreglar en este orden

1. Lo obvio: algoritmo costoso, consultas N+1, trabajo dentro de un bucle, índice faltante.
2. Trabajo inútil: datos que se piden y nadie usa.
3. Repetición: calcular una sola vez por petición o por pantalla.
4. Caché compartida, solo con una regla clara de invalidación.
5. Código nativo, concurrencia o cambio de arquitectura, solo si lo anterior no alcanza.

Un cambio a la vez. Si no mejora más que la variación normal, reviértelo.

## 5. Proteger la mejora

Repite la misma medición y corre los tests. Agrega un control estable: número máximo de consultas, tamaño máximo o una alerta con margen. Evita tests que fallen por milisegundos.

## Respuesta final

Métrica antes y después con su variación, causa con evidencia, cambio hecho, intentos descartados, control agregado y lo que no se midió.
