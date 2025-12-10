CREATE TRIGGER resta_cantidad_compra
AFTER INSERT ON detalle_compra
FOR EACH ROW BEGIN
    update productos
    set cantidad_producto = cantidad_producto - NEW.cantidad_comprada
    where id_producto = NEW.id_producto;
END;