# Class Activity 01 - Operación completa o nada

## Operación crítica

La operación crítica es la **Confirmación del Pedido, Pago y Reserva de Inventario**. Es el proceso indivisible que asegura que no se cobre dinero sin apartar mercancía, ni se congele stock sin recibir el pago.

## Pasos de la transacción

| Paso | Cambio esperado | Entidad afectada | Qué pasa si falla |
|---|---|---|---|
| 1 | Registrar pago confirmado | pago | Se cancela todo el proceso; no se genera pedido ni se toca el stock de la tienda. |
| 2 | Actualizar estado del pedido | pedido | Se deshace el cobro registrado en el paso 1 para evitar tener pagos confirmados con pedidos todavía pendientes. |
| 3 | Descontar inventario | inventory | Se revierte el pago y el estado del pedido a sus valores iniciales para evitar inventario descontado con un pedido sin confirmar. |

## Qué debe pasar si falla

Si llega a fallar en uno de los pasos anteriores a mitad del flujo, el sistema debe ejecutar obligatoriamente un **ROLLBACK**. No se debe permitir bajo ninguna circunstancia un COMMIT, ya que esto dejaría datos guardados de forma parcial y un estado completamente roto. El ROLLBACK garantizará que la base de datos se limpie de los intentos inconclusos, devolviendo todas las entidades afectadas a su último punto válido.
