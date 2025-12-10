<?php

namespace Dao\Products;

use Dao\Table;

class Products extends Table
{
    /**
     * Obtener todos los productos
     */
    public static function getAllProducts()
    {
        $sqlstr = "SELECT * FROM productos ORDER BY nombre_producto ASC";
        return self::obtenerRegistros($sqlstr, []);
    }

    /**
     * Obtener un producto por su ID
     */
    public static function obtenerPorId($id_producto)
    {
        $sqlstr = "SELECT * FROM productos WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto
        ];
        return self::obtenerUnRegistro($sqlstr, $params);
    }

    /**
     * Verificar si existe un código de barras
     */
    public static function existeCodigoBarras($codigo_barra, $id_producto = null)
    {
        $sqlstr = "SELECT COUNT(*) as total FROM productos WHERE codigo_barra_producto = :codigo_barra";
        $params = ['codigo_barra' => $codigo_barra];

        if ($id_producto) {
            $sqlstr .= " AND id_producto != :id_producto";
            $params['id_producto'] = $id_producto;
        }

        $result = self::obtenerUnRegistro($sqlstr, $params);
        return $result['total'] > 0;
    }

    /**
     * Crear un nuevo producto
     */
    public static function crearProducto(
        $codigo_barra_producto,
        $nombre_producto,
        $imagen_producto,
        $cantidad_producto,
        $precio_producto,
        $estado_producto = 1,
        $id_marca = 1,
        $id_categoria_producto = 1
    ) {
        $sqlstr = "INSERT INTO productos (
            codigo_barra_producto,
            nombre_producto, 
            imagen_producto, 
            cantidad_producto, 
            precio_producto,
            estado_producto,
            id_marca,
            id_categoria_producto,
            fecha_ingreso
        ) VALUES (
            :codigo_barra_producto,
            :nombre_producto, 
            :imagen_producto, 
            :cantidad_producto, 
            :precio_producto,
            :estado_producto,
            :id_marca,
            :id_categoria_producto,
            NOW()
        );";

        $params = [
            "codigo_barra_producto" => $codigo_barra_producto,
            "nombre_producto" => $nombre_producto,
            "imagen_producto" => $imagen_producto,
            "cantidad_producto" => $cantidad_producto,
            "precio_producto" => $precio_producto,
            "estado_producto" => $estado_producto,
            "id_marca" => $id_marca,
            "id_categoria_producto" => $id_categoria_producto
        ];

        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Actualizar un producto existente
     */
    public static function actualizarProducto(
        $id_producto,
        $codigo_barra_producto,
        $nombre_producto,
        $imagen_producto,
        $cantidad_producto,
        $precio_producto,
        $estado_producto,
        $id_marca = 1,
        $id_categoria_producto = 1
    ) {
        $sqlstr = "UPDATE productos SET 
            codigo_barra_producto = :codigo_barra_producto,
            nombre_producto = :nombre_producto, 
            imagen_producto = :imagen_producto, 
            cantidad_producto = :cantidad_producto, 
            precio_producto = :precio_producto,
            estado_producto = :estado_producto,
            id_marca = :id_marca,
            id_categoria_producto = :id_categoria_producto
        WHERE id_producto = :id_producto;";

        $params = [
            "id_producto" => $id_producto,
            "codigo_barra_producto" => $codigo_barra_producto,
            "nombre_producto" => $nombre_producto,
            "imagen_producto" => $imagen_producto,
            "cantidad_producto" => $cantidad_producto,
            "precio_producto" => $precio_producto,
            "estado_producto" => $estado_producto,
            "id_marca" => $id_marca,
            "id_categoria_producto" => $id_categoria_producto
        ];

        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Eliminar un producto (eliminación física)
     */
    public static function eliminarProducto($id_producto)
    {
        $sqlstr = "DELETE FROM productos WHERE id_producto = :id_producto;";
        $params = ["id_producto" => $id_producto];
        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Desactivar un producto (eliminación lógica)
     */
    public static function desactivarProducto($id_producto)
    {
        $sqlstr = "UPDATE productos SET estado_producto = 0 WHERE id_producto = :id_producto;";
        $params = ["id_producto" => $id_producto];
        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Actualizar stock de un producto
     */
    public static function actualizarStock($id_producto, $cantidad)
    {
        $sqlstr = "UPDATE productos SET cantidad_producto = :cantidad WHERE id_producto = :id_producto;";
        $params = [
            "id_producto" => $id_producto,
            "cantidad" => $cantidad
        ];
        return self::executeNonQuery($sqlstr, $params);
    }

    /**
     * Reducir stock de un producto
     */
    public static function reducirStock($id_producto, $cantidad)
    {
        $sqlstr = "UPDATE productos SET cantidad_producto = cantidad_producto - :cantidad 
                   WHERE id_producto = :id_producto AND cantidad_producto >= :cantidad;";
        $params = [
            "id_producto" => $id_producto,
            "cantidad" => $cantidad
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

    
    /**
     * Obtener productos con stock bajo (menos de 10 unidades)
     */
    public static function getProductosStockBajo($limite = 10)
    {
        $sqlstr = "SELECT * FROM productos 
                   WHERE cantidad_producto < :limite AND estado_producto = 1
                   ORDER BY cantidad_producto ASC;";
        $params = ['limite' => $limite];
        return self::obtenerRegistros($sqlstr, $params);
    }

    /**
     * Obtener productos sin stock
     */
    public static function getProductosSinStock()
    {
        $sqlstr = "SELECT * FROM productos 
                   WHERE cantidad_producto = 0 AND estado_producto = 1;";
        return self::obtenerRegistros($sqlstr, []);
    }

    /**
     * Obtener estadísticas de productos
     */
    public static function getEstadisticas()
    {
        $sqlstr = "SELECT 
            COUNT(*) as total,
            SUM(CASE WHEN estado_producto = 1 THEN 1 ELSE 0 END) as activos,
            SUM(CASE WHEN cantidad_producto < 10 AND estado_producto = 1 THEN 1 ELSE 0 END) as stock_bajo,
            SUM(CASE WHEN cantidad_producto = 0 AND estado_producto = 1 THEN 1 ELSE 0 END) as sin_stock
        FROM productos;";
        return self::obtenerUnRegistro($sqlstr, []);
    }

    /**
     * Obtener todas las categorías
     */
    public static function getCategorias()
    {
        $sqlstr = "SELECT id_categoria, nombre_categoria FROM categorias ORDER BY nombre_categoria ASC;";
        return self::obtenerRegistros($sqlstr, []);
    }

    /**
     * Obtener todas las marcas
     */
    public static function getMarcas()
    {
        $sqlstr = "SELECT id_marca, nombre_marca FROM marcas ORDER BY nombre_marca ASC;";
        return self::obtenerRegistros($sqlstr, []);
    }
}
