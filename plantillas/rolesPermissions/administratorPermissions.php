<?php
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';
use plantillas\rolesPermissions\forms;

$new = new forms();

$js = '<script src="js/rols/administratorRols.js"></script>';

$title ='Administracion de Permisos por Rol';

echo $new->administratorPermissions($title)."<br>".$js;