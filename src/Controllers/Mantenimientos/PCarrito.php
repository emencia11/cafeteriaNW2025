<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Views\Renderer;
use Utilities\Site;

class PCarrito extends PublicController
{
    public function run(): void
    {
        $viewData = [];
        $carrito = isset($_SESSION["carrito_compras"])?$_SESSION["carrito_compras"]:array();

        $total = 0;
        $items = [];


        foreach ($carrito as $key => $producto){
            $subtotal = ($producto["precio_producto"] * $producto["cantidad_compra"] );


            $total += $subtotal;

            $producto["subtotal"] = number_format($subtotal, 2);
            $producto["precio_producto"] = number_format($producto["precio_producto"], 2);

            $producto["linea"] = $key; 
            
            $items[] = $producto;

        }
        
        $viewData["items"] = $items;
        $viewData["total"] = number_format($total, 2);
        
        $viewData["hasItems"] = count($items) > 0;
        

        Renderer::render("mantenimientos/products/carrito", $viewData);
        /*
        usar esto cuando se agregue la pasarela de pago
        
        */
    }
}