CREATE TABLE bitacora (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    accion VARCHAR(255) NOT NULL,
    descripcion TEXT,
    fecha DATETIME DEFAULT NOW(),

    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
);
