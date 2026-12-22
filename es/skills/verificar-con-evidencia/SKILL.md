---
name: verificar-con-evidencia
description: "Prueba un cambio en el sistema real y entrega evidencia antes de darlo por terminado. Usar al acabar una funcionalidad o un arreglo, antes de abrir un PR, o con \"verifica\", \"pruébalo\" o \"¿de verdad funciona?\". No es para revisar cómo se ve una interfaz (usa qa-visual)."
---

# Verificar con evidencia

"Compila" y "los tests pasan" no demuestran que funcione. Usa el sistema como lo haría quien lo consume y guarda pruebas fáciles de revisar.

## 1. Definir qué se prueba

Escribe antes de probar:

- El resultado que debe ver el usuario, el cliente de la API o el siguiente proceso.
- De 1 a 3 cosas que nunca deben pasar, por ejemplo cobrar dos veces.
- Los flujos vecinos que el cambio podría romper.

Si no coincide con lo pedido, aclara la intención antes de seguir.

## 2. Elegir cómo probar

| Proyecto | Cómo usarlo | Evidencia |
|---|---|---|
| Web | Navegador automatizado | Captura o video, consola, peticiones |
| API o servicio | Peticiones reales a una instancia local | Respuesta, estado en la base de datos, logs |
| Móvil | Simulador o dispositivo de prueba | Captura o video, logs |
| Escritorio | App compilada, con depuración remota si existe | Captura, archivos creados |
| CLI | Pseudoterminal o tmux | Salida, código de salida, archivos |
| Datos o ML | Ejecución completa con una muestra variada | Conteos, esquema, comparación con lo esperado |
| Librería | Proyecto mínimo que la instala y la usa | Salida del ejemplo |
| Infraestructura | Plan y entorno de prueba | Plan revisado, estado real |

Usa primero lo que el repo ya tenga. Si repites los mismos pasos, guárdalos como un comando pequeño del proyecto.

Si el repo tiene un mapa de funcionalidades, úsalo y actualízalo. Si no lo tiene y los flujos se van a verificar a menudo, propón uno: qué existe, cómo se llega y qué demuestra que funciona.

## 3. Probar

1. En un arreglo, reproduce el fallo antes del cambio.
2. Recorre el flujo principal de principio a fin.
3. Intenta romperlo: vacío, muy grande, caracteres raros, repetido, simultáneo, sin permisos, sin red.
4. Comprueba los efectos: filas, archivos, mensajes, cobros.
5. Recorre los flujos vecinos.

Usa datos de prueba y un entorno local o de pruebas. No verifiques en producción sin permiso explícito. Detén solo los procesos que tú iniciaste.

Sube de nivel solo si el riesgo lo justifica: pruebas basadas en propiedades si hay muchas entradas posibles; un modelo formal si hay concurrencia o sincronización crítica.

## 4. Juzgar con otros ojos

Si el cambio es importante y hay subagentes, pide la verificación a uno que no haya escrito el código. Dale el objetivo y cómo arrancar el sistema, no tu conclusión. Un hallazgo cuenta si se puede reproducir.

## Respuesta final

- **Veredicto:** `PASA`, `FALLA` o `NO CONCLUYENTE`. Nunca presentes lo no concluyente como aprobado.
- **Evidencia** de cada punto del paso 1, con su ubicación.
- **No probado:** qué quedó fuera y por qué.
- Si falla, arregla la causa y repite el paso 3.
