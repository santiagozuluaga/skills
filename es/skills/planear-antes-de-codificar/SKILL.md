---
name: planear-antes-de-codificar
description: "Convierte un pedido de funcionalidad o cambio en un plan corto con un criterio de éxito antes de escribir código. Usar con una funcionalidad nueva, un cambio que toca varios archivos, \"cómo construimos X\", \"haz un plan\" o un pedido vago. No es para arreglos de una línea, ni para actualizaciones o migraciones (usa migrar-por-etapas)."
---

# Planear antes de codificar

La mayor parte del trabajo perdido de un agente viene de construir bien lo que no era. Un plan es barato de cambiar; el código no.

## 1. Entender el pedido

- Repite el objetivo en una frase, en términos de lo que un usuario o un cliente podrá hacer.
- Lee el código que toca el cambio y cómo se resuelven cosas parecidas en el repo. Reutiliza ese patrón.
- Lista lo que no está claro. Pregunta solo lo que cambia el plan, y propone un valor por defecto para cada pregunta. Si una duda se resuelve ejecutando algo, ejecútalo en vez de preguntar.

## 2. Definir cuándo está listo

Antes de diseñar, escribe:

- **Criterio de éxito:** un test, comando o paso manual que hoy falla y pasará cuando esté listo.
- **Fuera de alcance:** lo que no vas a construir, aunque tiente.
- **No puede romperse:** flujos vecinos, APIs públicas, datos.

## 3. Diseñar la versión mínima

1. Nombra primero la forma de los datos: los tipos, tablas o mensajes que cambian. La mayoría de los bugs vienen de un modelo difuso.
2. Elige el cambio más pequeño que cumple el criterio de éxito. Prefiere extender lo que existe antes que agregar una capa o una dependencia.
3. Si hay dos opciones reales, compáralas en pocas líneas y recomienda una. Si la decisión es costosa de deshacer, prototipa ambas rápido.

## 4. Partir el trabajo

Divídelo en pasos que dejen el sistema funcionando y se puedan comprobar por separado, normalmente uno por commit o PR:

| Paso | Cambio | Cómo se comprueba |
|---|---|---|

Orden: primero la forma de los datos, luego la lógica, luego la interfaz. Pon antes el paso más riesgoso.

## 5. Acordar y construir

Muestra el plan y espera aprobación si el cambio es grande, cruza equipos o toca pagos, permisos, datos o infraestructura. Si es pequeño, di el plan en pocas líneas y sigue.

Al construir, sigue los pasos en orden y corre cada comprobación. Si la realidad contradice el plan, detente y actualízalo antes de seguir. Termina con verificar-con-evidencia.

## Respuesta final

Objetivo, criterio de éxito, fuera de alcance, diseño elegido y la opción descartada, pasos con su comprobación, y preguntas abiertas con el valor por defecto elegido.
