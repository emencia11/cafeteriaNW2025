CREATE TABLE detalle_compra(  
    id_compra int NOT NULL PRIMARY KEY AUTO_INCREMENT COMMENT 'Primary Key',
    id_producto int COMMENT 'Product ID',
    cantidad_compra int COMMENT 'Cantidad',
    fecha_compra DATETIME COMMENT 'Create Time',
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto);
) COMMENT '';