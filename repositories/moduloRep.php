<?php

namespace repositories;
require_once $_SERVER['DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';

use security\conn\conection;
use models\Entity\moduloEntity;

class moduloRep
{
    public function getModuloPrincipal()
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();

        $query = "CALL moduloPrincipal()";
        $stmt = $conect->prepare($query);
        $stmt->execute();

        $result = $stmt->get_result();
        $modulos = [];

        while ($row = $result->fetch_assoc()) {
            $modulo = new moduloEntity();
            $modulo->setId_modulo($row['id_modulo']);
            $modulo->setNombre($row['nombre']);
            $modulo->setIcono($row['icono']);
            $modulo->setUrl($row['url']);
            $modulo->setId_modulo_padre($row['id_modulo_padre']);
            $modulo->setId_modulo_hijo($row['id_modulo_hijo']);
            $modulo->setOrden($row['orden']);
            $modulo->setId_estado($row['id_estado']);
            $modulos[] = $modulo;
        }
        $stmt->close();
        $conect->close();

        return $modulos;
    }

    public function getSubModulo($id_modulo_padre)
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();

        $query = "CALL subModulo(?)";
        $stmt = $conect->prepare($query);
        $stmt->bind_param("i", $id_modulo_padre);
        $stmt->execute();

        $result = $stmt->get_result();
        $modulos = [];

        while ($row = $result->fetch_assoc()) {
            $modulo = new moduloEntity();
            $modulo->setId_modulo($row['id_modulo']);
            $modulo->setNombre($row['nombre']);
            $modulo->setIcono($row['icono']);
            $modulo->setUrl($row['url']);
            $modulo->setId_modulo_padre($row['id_modulo_padre']);
            $modulo->setId_modulo_hijo($row['id_modulo_hijo']);
            $modulo->setOrden($row['orden']);
            $modulo->setId_estado($row['id_estado']);
            $modulos[] = $modulo;
        }
        $stmt->close();
        $conect->close();

        return $modulos;
    }

    public function getSubModuloHijo($id_modulo)
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();

        $query = "CALL subModuloHijo(?)";
        $stmt = $conect->prepare($query);
        $stmt->bind_param("i", $id_modulo);
        $stmt->execute();

        $result = $stmt->get_result();
        $modulos = [];

        while ($row = $result->fetch_assoc()) {
            $modulo = new moduloEntity();
            $modulo->setId_modulo($row['id_modulo']);
            $modulo->setNombre($row['nombre']);
            $modulo->setIcono($row['icono']);
            $modulo->setUrl($row['url']);
            $modulo->setId_modulo_padre($row['id_modulo_padre']);
            $modulo->setId_modulo_hijo($row['id_modulo_hijo']);
            $modulo->setOrden($row['orden']);
            $modulo->setId_estado($row['id_estado']);
            $modulos[] = $modulo;
        }
        $stmt->close();
        $conect->close();

        return $modulos;
    }

    public function GetRolTrue($id_rol, $id_modulo)
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();

        $query = "CALL searchRol(?,?)";
        $stmt = $conect->prepare($query);
        $stmt->bind_param("ii", $id_rol, $id_modulo);
        $stmt->execute();

        $result = $stmt->get_result();
        $existe = $result->num_rows > 0;

        $result->free();
        $stmt->close();
        $conect->close();

        return $existe;
    }


    public function InsertPermission($id_rol, $id_modulo)
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();
        $stmt = null;

        try {
            $query = "CALL insertPermission(?, ?)";
            $stmt = $conect->prepare($query);
            $stmt->bind_param("ii", $id_rol, $id_modulo);
            $stmt->execute();

            $result = $stmt->get_result();
            if ($result === false) {
                throw new \RuntimeException("El procedimiento insertPermission no devolvió un resultado.");
            }

            $response = $result->fetch_assoc();
            $result->free();

            if ($response === null) {
                throw new \RuntimeException("El procedimiento insertPermission devolvió una respuesta vacía.");
            }

            return $response;
        } finally {
            if ($stmt !== null) {
                $stmt->close();
            }
            $conect->close();
        }
    }

    public function DeletePermission($id_rol, $id_modulo)
    {
        $conn = new conection();
        $conect = $conn->connectDatabase();
        $stmt = null;

        try {
            $query = "CALL deletePermission(?, ?)";
            $stmt = $conect->prepare($query);
            $stmt->bind_param("ii", $id_rol, $id_modulo);
            $stmt->execute();

            $result = $stmt->get_result();
            if ($result === false) {
                throw new \RuntimeException("El procedimiento deletePermission no devolvió un resultado.");
            }

            $response = $result->fetch_assoc();
            $result->free();

            if ($response === null) {
                throw new \RuntimeException("El procedimiento deletePermission devolvió una respuesta vacía.");
            }

            return $response;
        } finally {
            if ($stmt !== null) {
                $stmt->close();
            }
            $conect->close();
        }
    }
}
