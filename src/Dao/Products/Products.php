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
         if (empty($imagen_producto) || !isset($imagen_producto['tmp_name']) || $imagen_producto['error'] === UPLOAD_ERR_NO_FILE) {
        throw new Exception("No se ha seleccionado ninguna imagen.");
        }

        $imagenGuardada = self::guardarImagen($imagen_producto);
        if ($imagenGuardada === null) {
            throw new Exception("Error al guardar la imagen.");
        }

        $sqlstr = "INSERT INTO productos (nombre_producto, descripcion_producto, imagen_producto, cantidad_producto, precio_producto) VALUES (:nombre_producto, :descripcion_producto, :imagen_producto, :cantidad_producto, :precio_producto);";


        $params = [
            "nombre_producto" => $nombre_producto,
            "descripcion_producto" => $descripcion_producto,
            "imagen_producto" => $imagenGuardada,
            "cantidad_producto" => $cantidad_producto,
            "precio_producto" => $precio_producto
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    private static function guardarImagen($archivo)
    {
        if ($archivo['error'] !== UPLOAD_ERR_OK) {
            return null;
        }

        $carpeta = "public/imgs/cartas/";

        if (!is_dir($carpeta)) {
            mkdir($carpeta, 0777, true);
        }
        $nombreArchivo = uniqid("prod") . "_" . basename($archivo["name"]);

        $rutaFinal = $carpeta . $nombreArchivo;

        if (move_uploaded_file($archivo["tmp_name"], $rutaFinal)) {
            return $rutaFinal; 
        }

        return null;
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

    public static function Guardar_compra($id_producto, $cantidad_comprada, $valor){
        $sqlstr = "INSERT INTO detalle_compra (id_producto, cantidad_comprada,valor) VALUES(:id_producto, :cantidad_comprada, :valor);";

        $params = [
            "id_producto" => $id_producto,
            "cantidad_comprada" => $cantidad_comprada,
            "valor" => $valor
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    
}
