<?php

namespace Controllers\Mantenimientos;

use Controllers\AdminController;
use Views\Renderer;
use Dao\Funciones\Funciones as FuncionesDAO;

class Funciones extends AdminController
{
    public function run(): void
    {
        $viewData = [];
        $tmpFunciones = FuncionesDAO::obtenerFunciones();
        $viewData["funciones"] = [];

        foreach ($tmpFunciones as $fn) {
            $viewData["funciones"][] = $fn;
        }

        $viewData["total"] = count($viewData["funciones"]);
        Renderer::render("mantenimientos/funciones/funciones", $viewData);
    }
}
