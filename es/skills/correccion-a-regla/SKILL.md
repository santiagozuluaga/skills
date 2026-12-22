---
name: correccion-a-regla
description: "Convierte una corrección en un chequeo que impide repetir el error. Usar cuando el usuario corrige código, dice \"otra vez\" o \"no vuelvas a hacer esto\", o pide revisar errores repetidos. Cubre un error concreto; auditar todo el repo es blindar-repo."
---

# Corrección a regla

Una instrucción escrita se puede ignorar. Un chequeo que falla, no. Corrige el caso actual y luego evita la clase de error.

## Pasos

1. **Arregla la causa raíz** del caso señalado, no el síntoma.
2. **Nombra la clase de error** en una frase. Busca y cuenta otros casos en el repo y en el historial reciente.
3. **Decide si merece regla.** Sí, si ocurrió dos veces, si el daño es alto o si el usuario lo pide. Si fue una preferencia puntual, arregla solo el caso y dilo.
4. **Elige el nivel más alto que funcione:**
   1. Diseño: cambiar la API o la estructura para que el error no se pueda cometer.
   2. Tipos, esquemas o restricciones de la base de datos: que el estado inválido no se pueda representar.
   3. Lint, regla de dependencias o chequeo de CI.
   4. Test de comportamiento.
   5. Regla escrita, solo para decisiones que requieren criterio.
5. **Escribe un error que enseñe:** qué está prohibido, por qué y qué usar en su lugar, con el nombre exacto.
6. **Pruébalo.** Debe fallar con el error original, pasar con el arreglo y correr igual en local y en CI.
7. **Trata los casos viejos.** Pocos: arréglalos. Muchos: congela la cuenta y falla solo si aumenta.

## Ejemplos

| Corrección | Regla posible |
|---|---|
| Frontend: "otra vez un `setTimeout` para quitar el parpadeo" | Lint que lo prohíbe en código de producto y señala la API correcta |
| Backend: "esta consulta no filtra por organización" | Un acceso a datos que exige la organización como parámetro, más un test entre dos organizaciones |
| Datos: "se duplicaron los registros al reintentar" | Restricción única y escritura idempotente |
| CLI: "falló y devolvió código 0" | Test del código de salida |
| Infraestructura: "quedó público" | Política de CI que rechaza recursos públicos |

## Límites

- Si el nivel elegido exige un rediseño grande o una dependencia nueva, propónlo y espera aprobación. Mientras tanto, pon el chequeo más barato.
- No hagas pasar el chequeo con una supresión. Una excepción necesita motivo y aprobación del usuario.
- No dejes comentarios que justifiquen un atajo. Conserva los que explican una restricción externa, una licencia o una directiva de herramientas.
- No crees documentos que nadie pidió.

## Modo retrospectiva

Si el usuario pide revisar errores repetidos, lee reverts, commits de arreglo y comentarios de revisión. Agrupa por clase, descarta las que ocurrieron una vez y propón reglas para las 3 más frecuentes.

## Respuesta final

Caso arreglado, clase de error y número de casos, nivel elegido y por qué no uno más alto, y la salida del chequeo fallando y pasando.
