<?php

namespace Dao\Products;

use Dao\Table; // Necesario para la conexión y métodos base (ej: obtenerRegistros)

class Products extends Table
{
    /**
     * Obtiene los productos destacados desde la DB.
     * Utiliza la tabla highlights.
     */
    public static function getFeaturedProducts()
    {
        $sqlstr = "SELECT p.productId, p.productName, p.productDescription, p.productPrice, p.productImgUrl, p.productStatus 
                   FROM products p 
                   INNER JOIN highlights h ON p.productId = h.productId 
                   WHERE h.highlightStart <= NOW() AND h.highlightEnd >= NOW()";
        $params = [];
        // Se asume que self::obtenerRegistros() es provisto por la clase Table
        $registros = self::obtenerRegistros($sqlstr, $params);
        return $registros;
    }

    /**
     * Obtiene los productos más nuevos (por ID descendente).
     */
    public static function getNewProducts()
    {
        $sqlstr = "SELECT p.productId, p.productName, p.productDescription, p.productPrice, p.productImgUrl, p.productStatus 
                   FROM products p 
                   WHERE p.productStatus = 'ACT' 
                   ORDER BY p.productId DESC 
                   LIMIT 3";
        $params = [];
        $registros = self::obtenerRegistros($sqlstr, $params);
        return $registros;
    }

    /**
     * Obtiene las ofertas del día desde la DB.
     * Utiliza la tabla sales y sobrescribe el productPrice con salePrice.
     */
    public static function getDailyDeals()
    {
        $sqlstr = "SELECT p.productId, p.productName, p.productDescription, s.salePrice as productPrice, p.productImgUrl, p.productStatus 
                   FROM products p 
                   INNER JOIN sales s ON p.productId = s.productId 
                   WHERE s.saleStart <= NOW() AND s.saleEnd >= NOW()";
        $params = [];
        $registros = self::obtenerRegistros($sqlstr, $params);
        return $registros;
    }
}
