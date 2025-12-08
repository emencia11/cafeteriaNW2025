<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Views\Renderer;
use Utilities\Site;
use Dao\Products\Products as Dao_Products;

class Products extends PublicController
{
    public function run(): void
    {
        
        $viewData = [];
        $tmpProducts = Dao_Products::getAllProducts();
        $viewData["productos"] = [];
        error_log("PRODUCTOS: " . json_encode($tmpProducts));
        
        foreach ($tmpProducts as $product) {
            // obtener detalles adicionales si es necesario
            $viewData["productos"][] = $product;
        }
        
        $carrito = isset($_SESSION["carrito_compras"])?$_SESSION["carrito_compras"]:array();
        $viewData["carrito_cantidad"] = count($carrito);

        $viewData["total"] = count($viewData["productos"]);

        Renderer::render("mantenimientos/products/products", $viewData);

       
    }
}