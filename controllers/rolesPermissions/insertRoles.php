<?php

require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';
use transformers\toolsModal;
use models\Entity\rolesEntity;
use repositories\rolesPermissionsRep;
use plantillas\rolesPermissions\forms;

$entity = new rolesEntity();
$tools = new toolsModal();
$rep = new rolesPermissionsRep();
$plant_table = new forms();

$entity->setName(strtoupper($_POST['rol']));
$entity->setId_status(1);

$status = $rep->InsertUser($entity);
if($status[0]==1){
echo $plant_table->tableRols();
} else {
    echo $status[1];
}



