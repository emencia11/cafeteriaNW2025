<?php

namespace Controllers\Sec;

class Login extends \Controllers\PublicController
{
    private $txtUser = "";
    private $txtPswd = "";
    private $errorUser = "";
    private $errorPswd = "";
    private $generalError = "";
    private $hasError = false;

    public function run(): void
    {
        if ($this->isPostBack()) {
            $this->txtUser = isset($_POST["txtUser"]) ? trim($_POST["txtUser"]) : '';
            $this->txtPswd = isset($_POST["txtPswd"]) ? $_POST["txtPswd"] : '';

            if (\Utilities\Validators::IsEmpty($this->txtUser)) {
                $this->errorUser = "¡Debe ingresar su usuario!";
                $this->hasError = true;
            }
            if (\Utilities\Validators::IsEmpty($this->txtPswd)) {
                $this->errorPswd = "¡Debe ingresar una contraseña!";
                $this->hasError = true;
            }
            if (! $this->hasError) {
                $dbUser = \Dao\Security\Security::getUsuarioByUsername($this->txtUser);
                if (!$dbUser) {
                    //permitir que ingrese el email en el mismo campo usuario
                    $dbUser = \Dao\Security\Security::getUsuarioByEmail(strtolower($this->txtUser));
                }
                if ($dbUser) {
                    if ($dbUser["userest"] != \Dao\Security\Estados::ACTIVO) {
                        $this->generalError = "¡Cuenta no está activa!";
                        $this->hasError = true;
                        error_log(
                            sprintf(
                                "ERROR: %d %s tiene cuenta con estado %s",
                                $dbUser["usercod"],
                                $dbUser["username"],
                                $dbUser["userest"]
                            )
                        );
                    }
                    if (!\Dao\Security\Security::verifyPassword($this->txtPswd, $dbUser["userpswd"])) {
                        $this->generalError = "¡Credenciales son incorrectas!";
                        $this->hasError = true;
                        error_log(
                            sprintf(
                                "ERROR: %d %s contraseña incorrecta",
                                $dbUser["usercod"],
                                $dbUser["username"]
                            )
                        );
                    }
                    if (! $this->hasError) {
                        \Utilities\Security::login(
                            $dbUser["usercod"],
                            $dbUser["username"],
                            $dbUser["useremail"],
                            $dbUser["usertipo"]
                        );
                        \Utilities\Nav::invalidateNavData();
                        \Utilities\Nav::setNavContext();
                        if (\Utilities\Context::getContextByKey("redirto") !== "") {
                            \Utilities\Site::redirectTo(
                                \Utilities\Context::getContextByKey("redirto")
                            );
                        } else {
                            \Utilities\Site::redirectTo("index.php");
                        }
                    }
                } else {
                    if (\Utilities\Context::getContextByKey("DEVELOPMENT") == "1") {
                        $this->generalError = "Usuario no encontrado (DEV)";
                    } else {
                        $this->generalError = "¡Credenciales son incorrectas!";
                    }
                    error_log(sprintf("ERROR: %s trato de ingresar (no encontrado)", $this->txtUser));
                }
            }
        }
        $dataView = get_object_vars($this);
        \Views\Renderer::render("security/login", $dataView);
    }
}
