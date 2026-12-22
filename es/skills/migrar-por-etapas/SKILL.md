---
name: migrar-por-etapas
description: "Planea y ejecuta actualizaciones grandes sin un cambio de golpe: framework, lenguaje, librería, API o base de datos. Usar con \"actualiza React\", \"migra a X\" o \"cambiemos de base de datos\"."
---

# Migrar por etapas

El sistema debe funcionar en cada paso y poder volver atrás. Termina borrando lo viejo.

## 1. Motivo y alcance

Escribe qué se gana: seguridad, soporte, función necesaria o costo. Si no hay un beneficio concreto, recomienda no migrar.

Consulta la documentación oficial actual: versiones soportadas, cambios incompatibles y ruta recomendada. Revisa la compatibilidad de las dependencias y busca parches propios, APIs privadas y partes sin tests.

## 2. Elegir la ruta

- **Versión por versión:** opción por defecto. Los avisos de obsolescencia guían el trabajo.
- **Salto directo:** solo con buena cobertura de tests y si las versiones intermedias no aportan. Lee igual todas las notas de versión.
- **Por partes:** cuando viejo y nuevo pueden convivir detrás de un mismo límite. Sirve para pantallas, servicios o módulos.

Prueba la ruta en una rama desechable para contar y agrupar los fallos antes de prometer un plan.

## 3. Código: compatibilidad doble

1. Agrega a CI la versión nueva junto a la actual, primero sin bloquear.
2. Haz que el código funcione con ambas, en PRs pequeños que se fusionan a la rama principal.
3. Reúne las diferencias en un solo lugar y marca cada una para borrarla.
4. No debilites ni omitas tests para avanzar.
5. Cuando ambas pasen, haz que CI bloquee en las dos.

Para cambios mecánicos, usa una herramienta que edite la estructura del código en vez de buscar y reemplazar texto.

## 4. APIs y clientes

Agrega lo nuevo sin quitar lo anterior, mide quién usa lo viejo, avisa con una fecha y retíralo cuando el uso llegue a cero. Las apps móviles y los clientes externos no se actualizan el mismo día.

## 5. Datos: un tipo a la vez

1. Crea la estructura nueva sin quitar la anterior.
2. Escribe en ambas. Define cuál manda y qué pasa si falla una escritura.
3. Copia lo histórico en lotes que se puedan reanudar y repetir.
4. Compara conteos y contenido, y corrige las diferencias.
5. Cambia las lecturas poco a poco.
6. Deja de escribir en la anterior solo tras un periodo estable.

Antes de tocar datos reales, prueba la restauración de una copia de seguridad y pide aprobación. Borrar lo anterior siempre requiere una aprobación aparte.

## 6. Desplegar

Avanza de desarrollo a un grupo pequeño y luego al resto. En cada paso compara errores, latencia, memoria y resultados de negocio. Define antes los límites que obligan a volver atrás y ensaya esa vuelta.

## 7. Cerrar

Quita la versión vieja de CI, el código de compatibilidad, los flags y los parches que ya no hacen falta. Una migración con restos temporales no está terminada.

## Respuesta final

Etapa actual, qué funciona en cada versión, evidencia, riesgos, cómo volver atrás, siguiente PR y qué falta borrar.
