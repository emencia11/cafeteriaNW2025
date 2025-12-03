<?php 
namespace Controllers\Mantenimientos;

use Controllers\PrivateController;
use Dao\Bitacora\BitacoraDao;

class Bitacora extends PrivateController {

    public function run(): void {
        $viewData = [];
        $viewData["items"] = BitacoraDao::getAll();

        $this->render("mantenimientos/bitacora/lista", $viewData);
    }
}
