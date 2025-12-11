<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Views\Renderer;
use Utilities\Site;

class PConfirm extends PublicController
{
    public function run(): void
    {
        $viewData = [];
        $carrito = isset($_SESSION["carrito_compras"]) ? $_SESSION["carrito_compras"] : array();

        Renderer::render("mantenimientos/products/PConfirm", $viewData);

        // Limpiar solo el carrito, mantener la sesión activa
        unset($_SESSION["carrito_compras"]);
        unset($_SESSION["orderid"]);
    }
}
