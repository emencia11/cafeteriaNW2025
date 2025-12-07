<?php

namespace Controllers\Sec;

use Controllers\PublicController;
use \Utilities\Validators;
use Exception;

class Register extends PublicController
{
    private $txtEmail = "";
    private $txtName = "";
    private $txtPswd = "";
    private $errorEmail = "";
    private $errorName = "";
    private $errorPswd = "";
    private $generalError = "";
    private $hasErrors = false;
    
    public function run() :void
    {
        if ($this->isPostBack()) {
            $this->txtEmail = isset($_POST["txtEmail"]) ? trim($_POST["txtEmail"]) : '';
            $this->txtName = isset($_POST["txtName"]) ? trim($_POST["txtName"]) : '';
            $this->txtPswd = isset($_POST["txtPswd"]) ? $_POST["txtPswd"] : '';
            
            // Validaciones
            if (!(Validators::IsValidEmail($this->txtEmail))) {
                $this->errorEmail = "El correo no tiene el formato adecuado";
                $this->hasErrors = true;
            }
            if (Validators::IsEmpty($this->txtName)) {
                $this->errorName = "El nombre de usuario es requerido";
                $this->hasErrors = true;
            }
            if (!Validators::IsValidPassword($this->txtPswd)) {
                $this->errorPswd = "La contraseña debe tener al menos 8 caracteres, una mayúscula, un número y un caracter especial.";
                $this->hasErrors = true;
            }

            if (!$this->hasErrors) {
                try {
                    if (\Dao\Security\Security::newUsuario($this->txtEmail, $this->txtPswd, $this->txtName)) {
                        \Utilities\Site::redirectToWithMsg("index.php?page=Sec_Login", "¡Usuario registrado exitosamente! Inicia sesión.");
                    }
                } catch (Exception $ex) {
                    $this->generalError = $ex->getMessage();
                    $this->hasErrors = true;
                }
            }
        }
        $viewData = get_object_vars($this);
        \Views\Renderer::render("security/sigin", $viewData);
    }
}
?>
