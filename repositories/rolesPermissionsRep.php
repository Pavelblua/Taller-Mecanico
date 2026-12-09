<?php

namespace repositories;

require_once $_SERVER[ 'DOCUMENT_ROOT'] . '/tallerWeb/autoload.php';
use models\Entity\rolesEntity;
use models\DTO\rolesDTO;
use security\conn\conection;


class rolesPermissionsRep
{
    public function searchRol($idRol)
    {
        $conn = null;
        $conect = null;
        $stmt = null;

        try {
            $conn = new conection();
            $conect = $conn->connectDatabase();

            $query = "CALL searchRol(?)";
            $stmt = $conect->prepare($query);
            $stmt->bind_param("i", $idRol);
            $stmt->execute();

            $result = $stmt->get_result();
            $found = $result && $result->fetch_assoc() !== null;

            if ($result) {
                $result->free();
            }

            return $found;
        } catch (\Throwable $e) {
            return false;
        } finally {
            if ($stmt) {
                $stmt->close();
            }
            if ($conect) {
                $conect->close();
            }
        }
    }

    public function listRols(){

    $conn = new conection();
    $conect = $conn->connectDatabase();

    $query = "CALL listRols()";
    $stmt = $conect->prepare($query);
    $stmt->execute();

    $result = $stmt->get_result();
    $data = [];

    while ($row = $result->fetch_assoc()) {
        $rol = new rolesDTO();
        $rol->id = $row['id_rol'];
        $rol->name = $row['nombre'];
        $data[] = $rol;
    }

    $result->free();
    $stmt->close();
    $conect->close();

    return $data;
}

public function updateUser(rolesEntity $rols)
    {
        $estadoUpdate=null;

        try {
            $conn = new conection();
            $conect = $conn->connectDatabase();

            $id = $rols->getId();
            $name = $rols->getName();
            $id_status = $rols->getId_status();
            
            $query = "CALL actualiza_rol(?,?,?)";
            $stmt = $conect->prepare($query);
            $stmt->bind_param(
                "sii",
                $name,
                $id_status,
                $id

            );
            $stmt->execute();
            $result = $stmt->get_result();
            
            $estadoUpdate="Error Desconocido";
            
            if ($result && $row = $result->fetch_assoc()) {
                $estadoUpdate= $row['mensaje'];
            }
            
            $stmt->close();
            $conect->close();
            
            
        } catch (\Exception $e) {
            $estadoUpdate = "Error codigo: ".$e->getCode()." Mensaje: ".$e->getMessage();
        }

        return $estadoUpdate;
    }

    public function InsertUser(rolesEntity $rols){
        $estadoInsert = [];
        $conect = null;
        $stmt = null;

        try {
            $conn = new conection();
            $conect = $conn->connectDatabase();

            $name = $rols->getName();
            $id_status = $rols->getId_status();

            $query = "CALL InsertRol(?,?)";
            $stmt = $conect->prepare($query);
            $stmt->bind_param("si", $name, $id_status);
            $stmt->execute();

            $estadoInsert[0]=1;
            $estadoInsert[1] = "Rol insertado correctamente";
        } catch (\Exception $e) {
            $estadoInsert[0]=0;
            $estadoInsert[1] = "Error codigo: ".$e->getCode()." Mensaje: ".$e->getMessage();
        } finally {
            if ($stmt) {
                $stmt->close();
            }
            if ($conect) {
                $conect->close();
            }
        }

        return $estadoInsert;
    }
}