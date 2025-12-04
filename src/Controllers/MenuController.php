<?php
namespace Controllers;

use Utilities\View;

class MenuController
{
    
    public function getMenuData()
    {
        if (!isset($this->view)) {
            $this->view = new View();
        }

        
        $menuData = [
            "cartCount" => 2,           
            "specialOffer" => "Café del día", 
                       
        ];

        $this->view->menuData = $menuData;
    }
}
