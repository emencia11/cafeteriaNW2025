<?php

namespace Controllers\Mantenimientos;

use Controllers\PrivateController;
use Views\Renderer;
use Utilities\Site;
use Dao\Products\Products as Dao_Products;

class Products extends PrivateController
{
    private $product_DSP = false;
    private $product_UPD = false;
    private $product_DEL = false;
    private $product_INS = false;
    private $carrito_access = false;

    private $viewData = [];

    public function run(): void
    {
        $this->getParamsFromContext();

        // Obtener todos los productos
        $tmpProducts = Dao_Products::getAllProducts();
        $this->viewData["productos"] = [];

        foreach ($tmpProducts as $product) {
            // Determinar clase de badge según el stock
            if ($product['cantidad_producto'] == 0) {
                $product['cantidad_producto_class'] = 'bg-danger';
            } elseif ($product['cantidad_producto'] < 10) {
                $product['cantidad_producto_class'] = 'bg-warning';
            } else {
                $product['cantidad_producto_class'] = 'bg-success';
            }

            // Asegurar que el código de barras no esté vacío
            if (empty($product['codigo_barra_producto'])) {
                $product['codigo_barra_producto'] = 'N/A';
            }

            $this->viewData["productos"][] = $product;
        }

        // Total de registros
        $this->viewData["total"] = count($this->viewData["productos"]);

        // Obtener estadísticas para las cards
        $estadisticas = Dao_Products::getEstadisticas();
        $this->viewData["total_activos"] = $estadisticas['activos'] ?? 0;
        $this->viewData["stock_bajo"] = $estadisticas['stock_bajo'] ?? 0;
        $this->viewData["sin_stock"] = $estadisticas['sin_stock'] ?? 0;

        // Información del carrito
        $carrito = isset($_SESSION["carrito_compras"]) ? $_SESSION["carrito_compras"] : array();
        $this->viewData["carrito_cantidad"] = count($carrito);

        $this->setParamsToDataView();

        Renderer::render("mantenimientos/products/products", $this->viewData);
    }

    private function getParamsFromContext(): void
    {
        $this->product_DSP = $this->isFeatureAutorized("Products_DSP");
        $this->product_UPD = $this->isFeatureAutorized("Products_UPD");
        $this->product_DEL = $this->isFeatureAutorized("Products_DEL");
        $this->product_INS = $this->isFeatureAutorized("Products_INS");
        $this->carrito_access = $this->isFeatureAutorized("Menu_PaymentCheckout");
    }

    private function setParamsToDataView(): void
    {
        // Authorization flags
        $this->viewData["product_DSP"] = $this->product_DSP;
        $this->viewData["product_UPD"] = $this->product_UPD;
        $this->viewData["product_DEL"] = $this->product_DEL;
        $this->viewData["product_INS"] = $this->product_INS;
        $this->viewData["carrito_access"] = $this->carrito_access;
    }
}
