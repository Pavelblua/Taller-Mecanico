<?php

namespace models\Entity;

class modalStatusEntity
{
    private $title;
    private $message;
    private $color;
    private $icon;
    private $type_button;
    private $type_button_ok;
    private $text_color;
    private $functionjs_ok;
    private $id_functionJs_ok;

    public function getTitle()
    {
        return $this->title;
    }

    public function setTitle($title)
    {
        $this->title = $title;
        return $this;
    }

    public function getMessage()
    {
        return $this->message;
    }

    public function setMessage($message)
    {
        $this->message = $message;
        return $this;
    }

    public function getColor()
    {
        return $this->color;
    }

    public function setColor($color)
    {
        $this->color = $color;
        return $this;
    }

    public function getIcon()
    {
        return $this->icon;
    }

    public function setIcon($icon)
    {
        $this->icon = $icon;
        return $this;
    }

    public function getType_button()
    {
        return $this->type_button;
    }

    public function setType_button($type_button)
    {
        $this->type_button = $type_button;
        return $this;
    }

    public function getType_button_ok()
    {
        return $this->type_button_ok;
    }

    public function setType_button_ok($type_button_ok)
    {
        $this->type_button_ok = $type_button_ok;
        return $this;
    }

    public function getText_color()
    {
        return $this->text_color;
    }

    public function setText_color($text_color)
    {
        $this->text_color = $text_color;
        return $this;
    }

    public function getFunctionjs_ok()
    {
        return $this->functionjs_ok;
    }

    public function setFunctionjs_ok($functionjs_ok)
    {
        $this->functionjs_ok = $functionjs_ok;
        return $this;
    }

    public function getId_functionJs_ok()
    {
        return $this->id_functionJs_ok;
    }

    public function setId_functionJs_ok($id_functionJs_ok)
    {
        $this->id_functionJs_ok = $id_functionJs_ok;
        return $this;
    }
}