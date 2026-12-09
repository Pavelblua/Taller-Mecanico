<?php

namespace models\Entity;

class moduloEntity
{
    private $id_modulo;
    private $nombre;
    private $icono;
    private $url;
    private $id_modulo_padre;
    private $id_modulo_hijo;
    private $orden;
    private $id_estado;

    public function getId_modulo()
    {
        return $this->id_modulo;
    }

    public function setId_modulo($id_modulo)
    {
        $this->id_modulo = $id_modulo;
        return $this;
    }

    public function getNombre()
    {
        return $this->nombre;
    }

    public function setNombre($nombre)
    {
        $this->nombre = $nombre;
        return $this;
    }

    public function getIcono()
    {
        return $this->icono;
    }

    public function setIcono($icono)
    {
        $this->icono = $icono;
        return $this;
    }

    public function getUrl()
    {
        return $this->url;
    }

    public function setUrl($url)
    {
        $this->url = $url;
        return $this;
    }

    public function getId_modulo_padre()
    {
        return $this->id_modulo_padre;
    }

    public function setId_modulo_padre($id_modulo_padre)
    {
        $this->id_modulo_padre = $id_modulo_padre;
        return $this;
    }

    public function getId_modulo_hijo()
    {
        return $this->id_modulo_hijo;
    }

    public function setId_modulo_hijo($id_modulo_hijo)
    {
        $this->id_modulo_hijo = $id_modulo_hijo;
        return $this;
    }

    public function getOrden()
    {
        return $this->orden;
    }

    public function setOrden($orden)
    {
        $this->orden = $orden;
        return $this;
    }

    public function getId_estado()
    {
        return $this->id_estado;
    }

    public function setId_estado($id_estado)
    {
        $this->id_estado = $id_estado;
        return $this;
    }
}