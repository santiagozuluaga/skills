---
name: qa-visual
description: "Captura una interfaz web, móvil o de escritorio en varios tamaños y busca fallos visuales con revisores independientes. Usar con \"QA visual\", \"revisa cómo se ve\" o tras cambiar la interfaz. No es para probar que una funcionalidad funciona de punta a punta (usa verificar-con-evidencia)."
---

# QA visual

Los tests unitarios no ven un botón tapado. Captura la interfaz en uso y revísala como lo haría una persona. Si el proyecto no tiene interfaz gráfica, dilo y usa una verificación de API, CLI o datos.

## 1. Preparar

- Entorno local o de pruebas con datos de prueba. Producción solo con permiso.
- De 1 a 3 flujos: los que cambiaron y el principal.
- **Web:** 390×844, 820×1180 y 1440×900, salvo que el proyecto defina otros.
- **Móvil:** un teléfono pequeño, uno grande y tableta si se soporta, con texto ampliado.
- **Escritorio:** ventana mínima, normal y maximizada.
- Incluye tema oscuro, idiomas largos o texto de derecha a izquierda si el producto los soporta.

Usa la herramienta de automatización del proyecto. Pide permiso antes de agregar una.

## 2. Capturar

Para cada flujo y tamaño, con un script repetible:

- Video del recorrido, o capturas en cada transición si no se puede grabar.
- Estados: inicial, cargando, vacío, error, sin permisos, menú abierto, texto largo.
- Errores de consola o de la app, y peticiones fallidas.

## 3. Chequeos automáticos primero

Comprueba con código lo que no requiere criterio: desborde horizontal, elementos interactivos tapados, texto cortado, imágenes rotas, contraste y navegación con teclado. Es más barato y repetible.

## 4. Revisores

Si hay subagentes, lanza uno por tamaño. Si no, haz una pasada por tamaño. Cada revisor recibe las imágenes y la intención del diseño, no tu sospecha.

Buscan superposiciones, cortes, desalineación, saltos, parpadeos, acciones sin respuesta visual y diferencias con el diseño de referencia. Cada hallazgo trae tamaño, captura o momento, qué se ve, qué debería verse y gravedad.

## 5. Confirmar

Junta duplicados. Abre la captura de cada hallazgo y descarta los que no se vean. Separa los fallos nuevos de los que ya existían, comparando con la rama base si es posible.

## 6. Arreglar, solo si lo pidieron

Arregla la causa en la estructura, no con márgenes o capas sueltas. Vuelve a capturar todos los tamaños. Si el fallo se puede detectar con código, agrega el chequeo.

## Respuesta final

Hallazgos por gravedad con su captura, antes y después de cada arreglo, lo que no se probó y lo que debe probar una persona. La revisión automática no atrapa todo.
