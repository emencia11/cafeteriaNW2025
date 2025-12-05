<?php

namespace Dao\Products;

use Dao\Table; // Necesario para la conexión y métodos base (ej: obtenerRegistros)

class Products extends Table
{
    /*
    * Obteniendo todos los productos: 
    */

    public static function getAllProducts()
    {
        $sqlstr = "
                SELECT
                    p.*,
                    m.nombre_marca
                FROM productos p
                INNER JOIN marcas m
                    ON p.id_marca = m.id_marca;
            ";        
        return self::obtenerRegistros($sqlstr, []);
    }

    /**obtener solo los activos */

    public static function ObtenerActivos()
    {
        $sqlstr = "SELECT * FROM productos WHERE estado_producto = 1;";
        return self::ObtenerRegistros($sqlstr, []);
    }

    public static function obtenerPorId($id_producto)
    {
        $sqlstr = "SELECT * FROM productos WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto
        ];
        return self::obtenerUnRegistro($sqlstr, $params);
    }
    public static function obtenerMarcas()
{
    $sqlstr = "SELECT id_marca, nombre_marca FROM marcas;";
    return self::obtenerRegistros($sqlstr, []);
}


    public static function crearProducto($nombre_producto, $descripcion_producto, $imagen_producto, $marca_producto, $cantidad_producto, $categoria_producto, $precio_producto)
    {
        $sqlstr = "INSERT INTO productos (nombre_producto, descripcion_producto, imagen_producto, id_marca, cantidad_producto, categoria_producto, precio_producto) VALUES (:nombre_producto, :descripcion_producto, :imagen_producto, :id_marca, :cantidad_producto, :categoria_producto, :precio_producto);";
        $params = [
            "nombre_producto" => $nombre_producto,
            "descripcion_producto" => $descripcion_producto,
            "imagen_producto" => $imagen_producto,
            "id_marca" => $marca_producto,
            "cantidad_producto" => $cantidad_producto,
            "categoria_producto" => $categoria_producto,
            "precio_producto" => $precio_producto
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    public static function actualizarProducto($id_producto, $nombre_producto, $descripcion_producto, $imagen_producto, $marca_producto, $cantidad_producto, $categoria_producto, $precio_producto)
    {
        $sqlstr = "UPDATE productos SET nombre_producto = :nombre_producto, descripcion_producto = :descripcion_producto, imagen_producto = :imagen_producto, id_marca = :id_marca, cantidad_producto = :cantidad_producto, categoria_producto = :categoria_producto, precio_producto = :precio_producto WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto,
            "nombre_producto" => $nombre_producto,
            "descripcion_producto" => $descripcion_producto,
            "imagen_producto" => $imagen_producto,
            "id_marca" => $marca_producto,
            "cantidad_producto" => $cantidad_producto,
            "categoria_producto" => $categoria_producto,
            "precio_producto" => $precio_producto
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    public static function eliminarProducto($id_producto)
    {
        $sqlstr = "DELETE FROM productos WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

}
