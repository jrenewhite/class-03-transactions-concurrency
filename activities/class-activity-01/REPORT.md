# Reporte - Class Activity 01

## 1. ¿Por qué esta operación no debe quedar a medias?

Porque quedar a medias significa corromper la base de datos del negocio, generando datos con incongruencia graves como cobrarle dinero real al usuario sin garantizarle la entrega del producto o alterar el inventario físico con transacciones sin datos del cliente.

## 2. ¿Qué regla de negocio protege?

Protege las reglas de consistencia de TiendaBrava que buscan evitar pagos confirmados con pedidos todavía pendientes, inventario descontado con pedidos sin confirmar y envíos preparados para órdenes que no quedaron validas.

## 3. ¿Qué dato quedaría inconsistente si falla?

Quedaría inconsistente el estado del `pedido` (aparecería como pendiente o no válido cuando en realidad el cliente ya lo pagó) y el stock de la entidad `inventory` (se restarían productos del almacén por una compra que se canceló a mitad del proceso).

## 4. ¿Qué explicarías a un usuario no técnico?

Le explicaría que es como ir a un cajero automático a retirar dinero: metes tu tarjeta, el sistema procesa el retiro y descuenta el saldo de tu cuenta, pero justo antes de entregarte los billetes, el cajero se apaga. Si el banco no cancela toda la operación, te quedarías sin tu dinero en la mano y con menos saldo en tu cuenta. En las bases de datos pasa igual: o te descuentan el dinero y te dan el producto, o no se te descuenta nada y todo vuelve al inicio.