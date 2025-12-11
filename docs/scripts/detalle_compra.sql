CREATE TABLE detalle_compra (
    id_compra INT(11) NOT NULL AUTO_INCREMENT,
    id_producto INT(11) NOT NULL,
    cantidad_comprada VARCHAR(255) NOT NULL,
    valor BIGINT(20) NOT NULL,

    PRIMARY KEY (id_compra),

    CONSTRAINT detalle_compra_ibfk_1
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);