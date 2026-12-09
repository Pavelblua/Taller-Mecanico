<?php
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';

use modal\modal_status\modalStatus;
use models\Entity\modalStatusEntity;
use transformers\toolsModal;

$entity = new modalStatusEntity();
$modal = new modalStatus();
$tools = new toolsModal();

$status = 'warning';
$entity->setFunctionjs_ok($_POST['functionjs_ok']);
$entity->setTitle($_POST['title']);
$entity->setMessage($_POST['message']);
$entity->setId_functionJs_ok($_POST['Id_functionJs_ok']);

$entity->setColor($tools->typeModal($status));
$entity->setIcon($tools->iconModal($status));
$entity->setType_Button($tools->buttonModal('error'));
$entity->settype_Button_ok($tools->buttonModal('success'));
$entity->setText_color($tools->textColorModal($status));



echo $modal->confirm($entity);