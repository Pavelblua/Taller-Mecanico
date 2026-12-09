<?php

namespace plantillas\rolesPermissions;
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';
use repositories\rolesPermissionsRep;
use transformers\toolsGrid;
use models\Entity\rolesEntity;
use models\DTO\rolesDTO;
use models\Entity\moduloEntity;
use transformers\toolsModal;
use repositories\moduloRep;
use controllers\comboCont;
class forms
{
    public function administratorRols($title)
    {
        $html = '<div class="card p-4">
    <div class="mb-3 text-success fw-bold row g-4">
        <div class="col-12">
            <h2 class="mb-1">
                <i class="bi bi-menu-up fs-2"></i>
                ' . $title . '
            </h2>
        </div>
    </div>

    <div class="mb-4 row g-3">
        <div class="col-12 col-md-6 col-lg-4">
            <label for="rol" class="form-label text-success fw-bold">
                <i class="bi bi-menu-up"></i>
                Rol:
            </label>
            <div class="input-group">
                <input type="text"
                       class="form-control"
                       id="rol"
                       name="rol"
                       maxlength="200"
                       placeholder="Ingrese Nuevo Rol"
                       aria-describedby="basic-addon1"
                       onkeyup="searchUserRols(this.value)">
                <button type="button" class="btn btn-primary" onclick="insertNewRol()">
                    <i class="bi bi-floppy2-fill"></i>
                    Agregar Rol
                </button>
            </div>
        </div>
    </div>

    <div class="table-responsive table-scroll" id="table">
    ' . $this->tableRols() . '
    </div>
</div>';

        return $html;
    }

    public function tableRols()
    {
        $tools = new toolsModal();
        $rep = new rolesPermissionsRep();
        $dto = $rep->listRols();
        $grid = new toolsGrid();
        $col = ['ID', 'Rol', '', ''];

        foreach ($dto as $rol) {
            $value = is_array($rol) ? reset($rol) : $rol;

            if (!is_object($value)) {
                continue;
            }

            $rows[] = [
                $value->id,
                $value->name,
                '<button class="btn btn-outline-danger btn-sm" onclick="deleteRol(' . "'" . $value->id . "','" . $tools->transformSpaces($value->name) . "'" . ')"><i class="bi bi-trash fs-5"></i></button>'
            ];
        }

        $colBold = 1;
        return $grid->getTable($col, $rows, $colBold);

    }

    public function administratorPermissions($title)
    {
        $combo = new comboCont();
        $html = '<div class="card p-4 ">

            <div class="mb-4 text-success fw-bold">
                <h2 class="mb-1">
                    <i class="bi bi-person-fill-gear"></i>
                    ' . $title . '
                </h2>
            </div>
            <form id="frmUsuario" method="POST" action="#">
            <div class="col-md-4">
                <label for="rol" class="form-label">
                    <i class="bi bi-menu-up"></i>
                    Roles
                </label>

                <select class="form-select" id="rol" name="rol" required onchange="changeRol(this.value)">
                                    '.$combo->cboRoles('').'
                </select>
            </div>
            <div id="permissions">
                <div class="row g-4 text-success fw-bold">
                    <div class="col-md-12">

                        <div class="row g-3">
                        ';
        $html .= $this->getModuloPrincipal();
        $html .= '</div>

                    </div>
                    </div>
                </div>
            </form>
        </div>';
        return $html;
    }

    public function getModuloPrincipal($id_rol = null)
    {
        $checked = false;
        $che = '';
        $rep = new moduloRep();
        $entitys = $rep->getModuloPrincipal();
        $html_modulo = '<div class="col-md-6">';
        foreach ($entitys as $entity) {
            if($id_rol != null){
                $checked = $rep->GetRolTrue($id_rol, $entity->getId_modulo());
            }
            if($checked){
                $che = 'checked';
            }
            
            $html_modulo .= '<div class="form-check form-switch">
            <input class="form-check-input" type="checkbox" role="switch" id="Check_' . $entity->getId_modulo() . '" ' . $che . ' onchange="insertPermission(this.checked, ' . $id_rol . ', ' . $entity->getId_modulo() . ')">
            <label class="form-check-label" for="Check_' . $entity->getId_modulo() . '">' . $entity->getNombre() . '</label>'
            .$this->getSubModulo($entity->getId_modulo(), $id_rol).
            '</div>';
            $modulos[] = [
                'id' => $entity->getId_modulo(),
                'nombre' => $entity->getNombre(),
                'icono' => $entity->getIcono()
            ];
        }
        $html_modulo .= '</div>';

        return $html_modulo;

    }

    public function getSubModulo($id_modulo_padre, $id_rol = null)
    {
        $checked = false;
        $che = '';
        $rep = new moduloRep();
        $entitys = $rep->getSubModulo($id_modulo_padre);
        $html_modulo = '<div class="border col-md-10">';
        foreach ($entitys as $entity) {
            if($id_rol != null){
                $checked = $rep->GetRolTrue($id_rol, $entity->getId_modulo());
            }
            if($checked){
                $che = 'checked';
            }

            $html_modulo .= '<div class="form-check form-switch">
            <input class="form-check-input" type="checkbox" role="switch" id="Check_' . $entity->getId_modulo() . '" ' . $che . ' onchange="insertPermission(this.checked, ' . $id_rol . ', ' . $entity->getId_modulo() . ')">
            <label class="form-check-label" for="Check_' . $entity->getId_modulo() . '">' . $entity->getNombre() . '</label>
            '.$this->getSubModuloHijo($entity->getId_modulo(), $id_rol).'
            </div>';
            $modulos[] = [
                'id' => $entity->getId_modulo(),
                'nombre' => $entity->getNombre(),
                'icono' => $entity->getIcono()
            ];
        }
        $html_modulo .= '</div>';

        return $html_modulo;

    }

    public function getSubModuloHijo($id_subModulo, $id_rol = null)
    {
        $checked = false;
        $che = '';
        $rep = new moduloRep();
        $entitys = $rep->getSubModuloHijo($id_subModulo);
        $html_modulo = '<div class="border col-md-10">';
        foreach ($entitys as $entity) {
            if($id_rol != null){
                $checked = $rep->GetRolTrue($id_rol, $entity->getId_modulo());
            }
            if($checked){
                $che = 'checked';
            }

            $html_modulo .= '<div class="form-check form-switch">
            <input class="form-check-input" type="checkbox" role="switch" id="Check_' . $entity->getId_modulo() . '" ' . $che . ' onchange="insertPermission(this.checked, ' . $id_rol . ', ' . $entity->getId_modulo() . ')">
            <label class="form-check-label" for="Check_' . $entity->getId_modulo() . '">' . $entity->getNombre() . '</label>
            </div>';
            $modulos[] = [
                'id' => $entity->getId_modulo(),
                'nombre' => $entity->getNombre(),
                'icono' => $entity->getIcono()
            ];
        }
        $html_modulo .= '</div>';

        return $html_modulo;

    }
}
