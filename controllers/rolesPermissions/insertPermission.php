<?php
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';

use modal\modal_status\modalStatus;
use models\Entity\modalStatusEntity;
use repositories\moduloRep;
use transformers\toolsModal;

$id_rol = $_POST['id_rol'];
$id_modulo = $_POST['id_modulo'];

if ($id_rol !== false && $id_rol !== null && $id_rol > 0 &&
    $id_modulo !== false && $id_modulo !== null && $id_modulo > 0) {
    try {
        $rep = new moduloRep();
        $response = $rep->InsertPermission($id_rol, $id_modulo);
    } catch (\RuntimeException $exception) {
        error_log($exception->getMessage());
        $response['message'] = 'No se pudo registrar el permiso. Revise el log del servidor.';
    }
}

$success = (int) ($response['success'] ?? 0) === 1;
$message = htmlspecialchars(
    (string) ($response['message'] ?? 'El procedimiento no devolvió un mensaje.'),
    ENT_QUOTES | ENT_SUBSTITUTE,
    'UTF-8'
);

$entity = new modalStatusEntity();
$modal = new modalStatus();
$tools = new toolsModal();
$status = $success ? 'success' : 'error';

$entity->setTitle('Gestión de permisos');
$entity->setMessage($message);
$entity->setColor($tools->typeModal($status));
$entity->setIcon($tools->iconModal($status));
$entity->setType_Button($tools->buttonModal($status));
$entity->setText_color($tools->textColorModal($status));

echo $modal->status($entity);
