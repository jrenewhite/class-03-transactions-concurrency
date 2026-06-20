# Home Activity - Diseñar una operación segura

## Operación elegida

La operación elegida es **Procesar Orden de Compra Pagada (Checkout Completo)** en la plataforma TiendaBrava.

## Regla de negocio que protege

La regla de negocio dicta que **un pedido solo puede pasar a preparación de envío si su pago ha sido completamente confirmado por el sistema, su estado se actualiza de forma transparente y el inventario físico ha sido apartado exitosamente**. No se deben preparar envíos de productos sin registrar el pago ni descontar el stock.

## Pasos propuestos

| Paso | Entidad afectada | Cambio | Riesgo si falla |
|---|---|---|---|
| 1 | pago | Confirmar pago | Que el banco cobre el dinero al cliente pero la base de datos de TiendaBrava no registre el cobro. |
| 2 | pedido | Cambiar estado | Que el pedido se quede en estado 'Pendiente' permanentemente a pesar de haber sido cobrado con éxito. |
| 3 | inventory | Descontar unidades | Que se vendan artículos que ya no existen físicamente en el almacén, generando sobreventa.|
| 4 | envío | Preparar envío | Que la orden se envíe dos veces por error o que nunca se genere la guía de entrega para el repartidor. |

## Estrategia de transacción

Toda la secuencia se ejecutará dentro de un bloque de transacción única mediante `BEGIN TRANSACTION`. 
- Si los pasos 1, 2, 3 y 4 se completan de manera perfecta y sin errores, se ejecutará un **`COMMIT`** para guardar permanentemente todos los cambios en la base de datos.
- Si ocurre algún fallo en cualquier punto (por ejemplo, si en el paso 3 se descubre que no hay suficiente stock), se disparará un **`ROLLBACK`** inmediato. Esto revertirá los pasos anteriores, devolviendo el dinero al cliente o cancelando el cobro para evitar datos parciales o inconsistentes.

## Riesgo de concurrencia

El riesgo está en que dos usuarios intenten comprar el último artículo al mismo milisegundo. Si el sistema no se protege, ambos leerán que hay '1' unidad disponible y el sistema aprobará dos envíos cuando solo existe un producto real en bodega. Para evitarlo, usaremos un bloqueo pesimista (**`SELECT FOR UPDATE`**), que funciona como si el primer usuario pusiera el producto bajo llave mientras termina de pagar, obligando al segundo usuario a esperar en fila hasta ver si el producto se libera o se agota.

## Reflexión final

Aprendí que la consistencia se diseña. Un sistema que maneja dinero y existencias reales no puede permitir que los procesos queden "a medias". Diseñar pensando en transacciones asegura que la realidad física de la bodega de cualquier tienda siempre coincida exactamente con lo que el cliente ve en la pantalla de la aplicación.
