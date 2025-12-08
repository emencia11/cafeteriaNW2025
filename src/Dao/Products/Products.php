<?php

namespace Dao\Products;

use Dao\Table; 
class Products extends Table
{

    public static function getAllProducts()
    {
        $sqlstr = "SELECT * FROM productos;";        
        return self::obtenerRegistros($sqlstr, []);
    }

    public static function obtenerPorId($id_producto)
    {
        $sqlstr = "SELECT * FROM productos WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto
        ];
        return self::obtenerUnRegistro($sqlstr, $params);
    }

    public static function crearProducto($nombre_producto, $descripcion_producto, $imagen_producto,  $cantidad_producto, $precio_producto)
    {
        $sqlstr = "INSERT INTO productos (nombre_producto, descripcion_producto, imagen_producto, cantidad_producto, precio_producto) VALUES (:nombre_producto, :descripcion_producto, :imagen_producto, :cantidad_producto, :precio_producto);";
        $params = [
            "nombre_producto" => $nombre_producto,
            "descripcion_producto" => $descripcion_producto,
            "imagen_producto" => $imagen_producto,
            "cantidad_producto" => $cantidad_producto,
            "precio_producto" => $precio_producto
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    public static function actualizarProducto($id_producto, $nombre_producto, $descripcion_producto, $imagen_producto, $cantidad_producto, $precio_producto)
    {
        $sqlstr = "UPDATE productos SET nombre_producto = :nombre_producto, descripcion_producto = :descripcion_producto, imagen_producto = :imagen_producto, cantidad_producto = :cantidad_producto, precio_producto = :precio_producto WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto,
            "nombre_producto" => $nombre_producto,
            "descripcion_producto" => $descripcion_producto,
            "imagen_producto" => $imagen_producto,
            "cantidad_producto" => $cantidad_producto,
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
