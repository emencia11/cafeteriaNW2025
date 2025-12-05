<?php
namespace Dao\Bitacora;

use Dao\Table;

class BitacoraDao extends Table {

    public static function getAll() {
        $sql = "SELECT b.*, u.usuarioNombre 
                FROM bitacora b 
                INNER JOIN usuarios u ON u.usuario_id = b.usuario_id
                ORDER BY fecha DESC;";
        return self::obtenerRegistros($sql, []);
    }

    public static function insert($usuario_id, $accion, $descripcion) {
        $sql = "INSERT INTO bitacora(usuario_id, accion, descripcion) 
                VALUES (:usuario_id, :accion, :descripcion);";
        return self::executeNonQuery($sql, [
            "usuario_id" => $usuario_id,
            "accion" => $accion,
            "descripcion" => $descripcion
        ]);
    }
}
