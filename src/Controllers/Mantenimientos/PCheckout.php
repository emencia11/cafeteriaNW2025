<?php
namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Utilities\Paypal\PayPalOrder;
use Utilities\Paypal\PayPalRestApi;
use Utilities\Context;
use Utilities\Site;

class PCheckout extends PublicController
{
    public function run(): void
    {
        if ($this->isPostBack()) {

            if (!isset($_SESSION["carrito_compras"]) || count($_SESSION["carrito_compras"]) == 0) {
                Site::redirectTo("index.php?page=Mantenimientos-PCarrito");
                return;
            }

            $carrito = $_SESSION["carrito_compras"];

            $PayPalOrder = new PayPalOrder(
                "orden_" . time(),
                "http://127.0.0.1/cafeteriaNW2025/index.php?page=Checkout_Error",
                "http://127.0.0.1/cafeteriaNW2025/index.php?page=Mantenimientos-PConfirm",
                
            );

            foreach ($carrito as $prod) {
                $PayPalOrder->addItem(
                    $prod["nombre_producto"],
                    $prod["descripcion_producto"],
                    "PRD" . $prod["id_producto"],
                    floatval($prod["precio_producto"]),
                    0,
                    intval($prod["cantidad_compra"]),
                    "PHYSICAL_GOODS"
                );
            }

            $PayPalRestApi = new PayPalRestApi(
                Context::getContextByKey("PAYPAL_CLIENT_ID"),
                Context::getContextByKey("PAYPAL_CLIENT_SECRET")
            );

            $PayPalRestApi->getAccessToken();
            $response = $PayPalRestApi->createOrder($PayPalOrder);

            $_SESSION["orderid"] = $response->id;

            // Redireccionar a PayPal
            foreach ($response->links as $link) {
                if ($link->rel == "approve") {
                    Site::redirectTo($link->href);
                    return;
                }
            }

            echo "Error al redirigir a PayPal";
        }

        Site::redirectTo("index.php?page=Mantenimientos-Products");
        
    }
}