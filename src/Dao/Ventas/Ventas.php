<?php

namespace Dao\Ventas;

use Dao\Table;

class Ventas extends Table
{
    public static function obtenerHistorialVentas()
    {
        $sqlstr = "SELECT 
                    dc.id_compra,
                    dc.id_producto,
                    p.nombre_producto,
                    dc.cantidad_comprada,
                    p.precio_producto as valor,
                    (dc.cantidad_comprada * p.precio_producto) as total
                   FROM detalle_compra dc
                   INNER JOIN productos p ON dc.id_producto = p.id_producto
                   ORDER BY dc.id_compra DESC";

        return self::obtenerRegistros($sqlstr, []);
    }

    public static function obtenerEstadisticas()
    {
        $sqlstr = "SELECT 
                    COUNT(*) as total_ventas,
                    SUM(cantidad_comprada * valor) as total_ingresos,
                    SUM(cantidad_comprada) as total_productos_vendidos
                   FROM detalle_compra";

        $result = self::obtenerUnRegistro($sqlstr, []);
        return $result ?: [
            'total_ventas' => 0,
            'total_ingresos' => 0,
            'total_productos_vendidos' => 0
        ];
    }
}
