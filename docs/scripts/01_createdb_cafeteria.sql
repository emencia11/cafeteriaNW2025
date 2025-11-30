-- 1. Crear la base de datos
CREATE DATABASE cafeteriadb;


CREATE USER 'cafeteria'@'%' IDENTIFIED BY 'cafeteria';
GRANT SELECT, INSERT, UPDATE, DELETE ON cafeteriadb.* TO 'cafeteria'@'%';
FLUSH PRIVILEGES; -- Recarga los permisos

-- 3. Seleccionar la base de datos para trabajar
use cafeteriadb;