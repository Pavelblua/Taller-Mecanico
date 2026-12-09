<?php
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';

use plantillas\rolesPermissions\forms;
use repositories\moduloRep;

$id_rol = filter_input(INPUT_POST, 'id_rol', FILTER_VALIDATE_INT);
$id_modulo = filter_input(INPUT_POST, 'id_modulo', FILTER_VALIDATE_INT);

if ($id_rol === false || $id_rol === null || $id_rol < 1 ||
    $id_modulo === false || $id_modulo === null || $id_modulo < 1) {
    http_response_code(400);
    echo 'Se requiere un rol y un módulo válidos.';
    exit;
}

$rep = new moduloRep();
$response = $rep->DeletePermission($id_rol, $id_modulo);
