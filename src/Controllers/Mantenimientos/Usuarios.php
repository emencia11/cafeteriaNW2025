<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Views\Renderer;
use Dao\Usuario\Usuario as UsuarioDAO;

class Usuarios extends PublicController
{
    public function run(): void
    {
        $viewData = [];
        $tmpUsuarios = UsuarioDAO::obtenerUsuarios();
        $viewData["usuarios"] = [];

        foreach ($tmpUsuarios as $usuario) {
            $usuarioNormalizado = $usuario;
            // obtener roles asignados (si existen)
            $rolesAsignados = UsuarioDAO::obtenerRolesPorUsuario(intval($usuario["usercod"]));
            $usuarioNormalizado["roles"] = [];
            foreach ($rolesAsignados as $r) {
                $usuarioNormalizado["roles"][] = $r;
            }

            $viewData["usuarios"][] = $usuarioNormalizado;
        }

        $viewData["total"] = count($viewData["usuarios"]);
        Renderer::render("mantenimientos/usuario/usuarios", $viewData);
    }
}
