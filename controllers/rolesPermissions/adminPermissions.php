<?php
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';
use plantillas\rolesPermissions\forms;

$id = $_POST['id'];
$new = new forms();

$html ='<div class="row g-4 text-success fw-bold">
                    <div class="col-md-12">
                        <div class="row g-3">';
        $html .= $new->getModuloPrincipal($id);
        $html .= '</div>
                    </div>
                </div>';

echo $html;