# Class Activity 02 - Riesgo de concurrencia

## Recurso compartido

El recurso compartido es la tabla **inventory** (específicamente la columna de stock o cantidad disponible del ID del producto que ambos quieren comprar).

## Operaciones simultáneas

| Operación | Qué intenta hacer | Riesgo |
|---|---|---|
| Usuario A | Comprar la última unidad | Leer el stock en '1', proceder al pago y restar inventario al mismo tiempo que el Usuario B, causando sobreventa. |
| Usuario B | Comprar la última unidad | Leer el mismo stock en '1' antes de que el Usuario A actualice la base de datos, duplicando la venta. |

## Posible inconsistencia

La base de datos recibiria una venta duplicada. Al permitir que ambas operaciones lean el stock disponible antes de que la otra actualice, el sistema procesará ambos pagos, dejando el inventario final en un estado inconsistente de **-1 unidades** y vendiendo un producto físico inexistente.

## Mitigación conceptual

Implementar un mecanismo de **LOCK** (Bloqueo Pesimista / `SELECT FOR UPDATE`). Al momento de leer el stock, la transacción del Usuario A "bloquea" esa fila. La transacción del Usuario B se pone en espera obligatoria. Cuando el Usuario A termina y hace `COMMIT`, el stock baja a 0, la fila se libera, y la transacción del Usuario B se cancela limpiamente por falta de inventario.