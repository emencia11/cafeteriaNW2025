CREATE TABLE productos(  
    id_producto int NOT NULL PRIMARY KEY AUTO_INCREMENT COMMENT 'Primary Key',
    codigo_barra_producto VARCHAR(50),
    id_marca INT not null,
    id_categoria_producto INT not null ,
    fecha_ingreso DATETIME COMMENT 'Create Time',
    nombre_producto VARCHAR(255),
    precio_producto DECIMAL(10,2),
    cantidad_producto INT,
    estado_producto BOOLEAN DEFAULT TRUE,
    imagen_producto varchar(255),
    FOREIGN KEY (id_marca) REFERENCES marcas(id_marca),
    FOREIGN KEY (id_categoria_producto) REFERENCES categorias(id_categoria)
) COMMENT 'tabla de productos';

create table marcas(
    id_marca int NOT NULL PRIMARY KEY AUTO_INCREMENT COMMENT 'Primary Key',
    nombre_marca VARCHAR(100) NOT NULL,
    descripcion_marca TEXT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT 'tabla de marcas';

create table categorias(
    id_categoria int NOT NULL PRIMARY KEY AUTO_INCREMENT COMMENT 'Primary Key',
    nombre_categoria VARCHAR(100) NOT NULL,
    descripcion_categoria TEXT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT 'tabla de categorias';