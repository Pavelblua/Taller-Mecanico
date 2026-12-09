<?php

namespace models\Entity;

class rolesEntity
{
    private $id;
    private $name;
    private $id_status;

    public function getId()
    {
        return $this->id;
    }

    public function setId($id)
    {
        $this->id = $id;
        return $this;
    }

    public function getName()
    {
        return $this->name;
    }

    public function setName($name)
    {
        $this->name = $name;
        return $this;
    }

    public function getId_status()
    {
        return $this->id_status;
    }

    public function setId_status($id_status)
    {
        $this->id_status = $id_status;
        return $this;
    }
}