<?php

namespace Controllers\Mantenimientos;

use Controllers\PrivateController;
use Views\Renderer;
use Dao\Ventas\Ventas as VentasDAO;

class Ventas extends PrivateController
{
    private $viewData = [];

    public function run(): void
    {
        // Obtener historial de ventas
        $tmpVentas = VentasDAO::obtenerHistorialVentas();
        $this->viewData["ventas"] = $tmpVentas ?: [];

        // Obtener estadísticas
        $estadisticas = VentasDAO::obtenerEstadisticas();
        $this->viewData["total_ventas"] = $estadisticas['total_ventas'] ?? 0;
        $this->viewData["total_ingresos"] = number_format($estadisticas['total_ingresos'] ?? 0, 2);
        $this->viewData["total_productos_vendidos"] = $estadisticas['total_productos_vendidos'] ?? 0;

        $this->viewData["total"] = count($this->viewData["ventas"]);

        Renderer::render("mantenimientos/ventas/ventas", $this->viewData);
    }
}
