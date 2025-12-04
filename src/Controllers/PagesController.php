<?php
namespace Controllers;

use Utilities\View;

class PagesController
{
    public function faq()
    {
    
        $menuController = new \Controllers\MenuController();
        $menuController->getMenuData(); 

       
        $faqList = [
            ["question" => "¿Cuál es el horario de atención?", "answer" => "Lunes a viernes 8:00-18:00, sábados 9:00-14:00."],
            ["question" => "¿Hacen envíos a domicilio?", "answer" => "Sí, dentro de la ciudad."],
            ["question" => "¿Puedo personalizar mi pedido?", "answer" => "Sí, elige tipo de leche, azúcar y tamaño."],
            ["question" => "¿Qué métodos de pago aceptan?", "answer" => "Tarjeta de crédito, débito y efectivo."],
            ["question" => "¿Tienen promociones especiales?", "answer" => "Revisa la sección de productos destacados y ofertas del día."]
        ];
        $this->view->faqList = $faqList;

        
        $this->render("pages/faq.tpl");
    }

    private function render(string $tpl)
    {
        if (!isset($this->view)) {
            $this->view = new View();
        }
        $this->view->render($tpl);
    }
}