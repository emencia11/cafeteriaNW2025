<?php

namespace Dao\Usuario;

use Dao\Table;

class Usuario extends Table
{
    public static function obtenerUsuarios(): array
    {
        $sqlstr = "SELECT * FROM usuario;";
        return self::obtenerRegistros($sqlstr, []);
    }

    public static function obtenerUsuarioPorId(int $usercod): array
    {
        $sqlstr = "SELECT * FROM usuario WHERE usercod = :usercod;";
        return self::obtenerUnRegistro($sqlstr, ["usercod" => $usercod]);
    }

    public static function crearUsuario(
        string $useremail,
        string $username,
        string $userpswd,
        string $userfching,
        string $userpswdest,
        string $userpswdexp,
        string $userest,
        string $useractcod,
        string $userpswdchg,
        string $usertipo
    ) {
        $insSql = "INSERT INTO usuario 
                   (useremail, username, userpswd, userfching, userpswdest, userpswdexp, userest, useractcod, userpswdchg, usertipo)
                   VALUES 
                   (:useremail, :username, :userpswd, :userfching, :userpswdest, :userpswdexp, :userest, :useractcod, :userpswdchg, :usertipo);";

        $newInsertData = [
            "useremail"    => $useremail,
            "username"     => $username,
            "userpswd"     => $userpswd,
            "userfching"   => $userfching,
            "userpswdest"  => $userpswdest,
            "userpswdexp"  => $userpswdexp,
            "userest"      => $userest,
            "useractcod"   => $useractcod,
            "userpswdchg"  => $userpswdchg,
            "usertipo"     => $usertipo
        ];

        return self::executeNonQuery($insSql, $newInsertData);
    }

    public static function actualizarUsuario(
        int $usercod,
        string $useremail,
        string $username,
        string $userpswd,
        string $userfching,
        string $userpswdest,
        string $userpswdexp,
        string $userest,
        string $useractcod,
        string $userpswdchg,
        string $usertipo
    ) {
        $updSql = "UPDATE usuario SET 
                   useremail = :useremail,
                   username = :username,
                   userpswd = :userpswd,
                   userfching = :userfching,
                   userpswdest = :userpswdest,
                   userpswdexp = :userpswdexp,
                   userest = :userest,
                   useractcod = :useractcod,
                   userpswdchg = :userpswdchg,
                   usertipo = :usertipo
                   WHERE usercod = :usercod;";

        $newUpdateData = [
            "usercod"      => $usercod,
            "useremail"    => $useremail,
            "username"     => $username,
            "userpswd"     => $userpswd,
            "userfching"   => $userfching,
            "userpswdest"  => $userpswdest,
            "userpswdexp"  => $userpswdexp,
            "userest"      => $userest,
            "useractcod"   => $useractcod,
            "userpswdchg"  => $userpswdchg,
            "usertipo"     => $usertipo
        ];

        return self::executeNonQuery($updSql, $newUpdateData);
    }

    public static function eliminarUsuario(int $usercod)
    {
        $delSql = "DELETE FROM usuario WHERE usercod = :usercod;";
        $delParams = ["usercod" => $usercod];
        return self::executeNonQuery($delSql, $delParams);
    }
}
