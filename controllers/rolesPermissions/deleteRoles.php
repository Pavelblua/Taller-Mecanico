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

$entity->setId($_POST['id']);
$entity->setName($tools->returnSpaces($_POST['name']));
$entity->setId_status(3);

$status = $rep->updateUser($entity);
echo $plant_table->tableRols();


