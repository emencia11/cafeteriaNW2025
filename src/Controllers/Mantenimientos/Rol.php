<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Utilities\Site;
use Utilities\Validators;
use Views\Renderer;
use Dao\Roles\Roles as DAORoles;
use Exception;

const RolList = "index.php?page=Mantenimientos-Roles";
const RolView = "mantenimientos/roles/form";

class Rol extends PublicController
{
    private $modes = [
        "INS" => "Nuevo Rol",
        "UPD" => "Editando rol %s",
        "DSP" => "Detalle del rol %s",
        "DEL" => "Eliminando rol %s"
    ];

    private string $mode = '';
    private string $rolescod = '';
    private string $rolesdsc = '';
    private string $rolesest = '';

    private string $validationToken = '';
    private array $errores = [];

    public function run(): void
    {
        try {
            $this->page_init();
            if ($this->isPostBack()) {
                $this->errores = $this->validarPostData();
                if (count($this->errores) === 0) {
                    try {
                        switch ($this->mode) {
                            case "INS":
                                $affectedRows = DAORoles::crearRol(
                                    $this->rolescod,
                                    $this->rolesdsc,
                                    $this->rolesest
                                );
                                if ($affectedRows > 0) {
                                    // procesar asignación de funciones si vienen en POST
                                    $this->procesarFuncionesPost();
                                    Site::redirectToWithMsg(RolList, "Rol creado satisfactoriamente.");
                                }
                                break;
                            case "UPD":
                                $affectedRows = DAORoles::actualizarRol(
                                    $this->rolescod,
                                    $this->rolesdsc,
                                    $this->rolesest
                                );
                                if ($affectedRows > 0) {
                                    $this->procesarFuncionesPost();
                                    Site::redirectToWithMsg(RolList, "Rol actualizado satisfactoriamente.");
                                }
                                break;
                            case "DEL":
                                $affectedRows = DAORoles::eliminarRol($this->rolescod);
                                if ($affectedRows > 0) {
                                    Site::redirectToWithMsg(RolList, "Rol eliminado satisfactoriamente.");
                                }
                                break;
                        }
                    } catch (Exception $err) {
                        error_log($err, 0);
                        $this->errores[] = $err;
                    }
                }
            }
            Renderer::render(RolView, $this->preparar_datos_vista());
        } catch (Exception $ex) {
            error_log($ex->getMessage());
            Site::redirectToWithMsg(RolList, "Sucedió un problema. Reintente nuevamente.");
        }
    }

    private function page_init()
    {
        if (isset($_GET["mode"]) && isset($this->modes[$_GET["mode"]])) {
            $this->mode = $_GET["mode"];
            if ($this->mode !== "INS") {
                if (!isset($_GET["id"])) {
                    throw new Exception("Código no es válido");
                }
                $tmpId = $_GET["id"];
                $tmpRol = DAORoles::obtenerRolPorCodigo($tmpId);
                if (count($tmpRol) === 0) {
                    throw new Exception("No se encontró el registro");
                }
                $this->rolescod = $tmpRol["rolescod"];
                $this->rolesdsc = $tmpRol["rolesdsc"];
                $this->rolesest = $tmpRol["rolesest"];
            }
        } else {
            throw new Exception("Valor de Mode no es válido");
        }
    }

    private function validarPostData(): array
    {
        $errors = [];

        $this->validationToken = $_POST["vlt"] ?? '';
        if (isset($_SESSION[$this->name . "_token"]) && $_SESSION[$this->name . "_token"] !== $this->validationToken) {
            throw new Exception("Error de validación de Token");
        }

        $this->rolescod = $_POST["rolescod"] ?? '';
        $this->rolesdsc = $_POST["rolesdsc"] ?? '';
        $this->rolesest = $_POST["rolesest"] ?? '';

        if (Validators::IsEmpty($this->rolescod)) {
            $errors[] = "El código del rol no puede ir vacío.";
        }

        if (!in_array($this->rolesest, ["ACT", "INA", "BLQ"])) {
            $errors[] = "Estado inválido.";
        }

        return $errors;
    }

    private function generarTokenDeValidacion()
    {
        $this->validationToken = md5(gettimeofday(true) . $this->name . rand(1000, 9999));
        $_SESSION[$this->name . "_token"] = $this->validationToken;
    }

    private function preparar_datos_vista()
    {
        $viewData = [];
        $viewData["mode"] = $this->mode;
        $viewData["modeDsc"] = $this->modes[$this->mode];

        if ($this->mode !== "INS") {
            $viewData["modeDsc"] = sprintf($viewData["modeDsc"], $this->rolescod);
        }

        $viewData["rolescod"] = $this->rolescod;
        $viewData["rolesdsc"] = $this->rolesdsc;
        $viewData["rolesest"] = $this->rolesest;

        $this->generarTokenDeValidacion();
        $viewData["token"] = $this->validationToken;

        $viewData["errores"] = $this->errores;
        $viewData["hasErrores"] = count($this->errores) > 0;

        $viewData["idReadonly"] = $this->mode !== "INS" ? "readonly" : "";
        $viewData["readonly"] = in_array($this->mode, ["DSP", "DEL"]) ? "readonly" : "";
        $viewData["isDisplay"] = $this->mode === "DSP";
        $viewData["selected" . $this->rolesest] = "selected";
        // funciones disponibles y asignadas
        $allFunciones = \Dao\Funciones\Funciones::obtenerFunciones();
        // marcar funciones asignadas
        $assigned = [];
        if ($this->mode !== "INS") {
            $asig = DAORoles::obtenerFuncionesPorRol($this->rolescod);
            foreach ($asig as $a) {
                $assigned[] = $a["fncod"];
            }
        }
        $funcionesMarked = [];
        foreach ($allFunciones as $f) {
            $f["checked"] = in_array($f["fncod"], $assigned) ? "checked" : "";
            $funcionesMarked[] = $f;
        }
        $viewData["funciones"] = $funcionesMarked;
        $viewData["rolFunciones"] = $assigned;

        return $viewData;
    }

    private function procesarFuncionesPost()
    {
        // recibe array fncods[] del formulario
        $fncods = $_POST["fncods"] ?? [];
        // eliminar existentes
        DAORoles::eliminarFuncionesPorRol($this->rolescod);
        // asignar nuevas
        if (is_array($fncods) && count($fncods) > 0) {
            foreach ($fncods as $fn) {
                DAORoles::asignarFuncionARol($this->rolescod, $fn);
            }
        }
    }
}
