<?php

namespace Controllers;

use Views\Renderer;

class Faq extends PublicController
{
    public function run(): void
    {
        $viewData = [
            "faqs" => $this->obtenerFaqs(),
            "SiteLinks" => ["public/css/faq.css"]
        ];
        
        Renderer::render('faq', $viewData);
    }

    private function obtenerFaqs(): array
    {
        return [
            [
                "pregunta" => "¿Cuál es el horario de atención?",
                "respuesta" => "Estamos abiertos de lunes a viernes de 2:00 PM a 8:00 PM, los sábados de 2:00 PM a 10:00 PM y los domingos de 2:00 PM a 8:00 PM."
            ],
            [
                "pregunta" => "¿Dónde están ubicados?",
                "respuesta" => "Nos encontramos en Santa Lucía, Francisco Morazán, específicamente en el Boulevard el centro, una cuadra abajo del parque central."
            ],
            [
                "pregunta" => "¿Qué tipo de café utilizan?",
                "respuesta" => "Utilizamos café 100% hondureño premium, proveniente de las mejores fincas del país. Nuestro café es de altura y tostado artesanalmente."
            ],
            [
                "pregunta" => "¿Ofrecen servicio de Latte Art?",
                "respuesta" => "Sí, todos nuestros baristas están capacitados en Latte Art. Cada bebida es una obra de arte única preparada especialmente para ti."
            ],
            [
                "pregunta" => "¿Qué productos ofrecen además de café?",
                "respuesta" => "Tenemos una amplia variedad que incluye postres, burritas, pancakes, baleadas, waffles, almuerzos, hamburguesas, bebidas frías, pasteles, crepas y paninis."
            ],
            [
                "pregunta" => "¿Tienen espacio al aire libre?",
                "respuesta" => "Sí, contamos con espacios interiores y exteriores con un estilo rústico y acogedor, perfectos para disfrutar con familia y amigos."
            ],
            [
                "pregunta" => "¿Tienen Wi-Fi disponible?",
                "respuesta" => "Sí, ofrecemos Wi-Fi gratuito para todos nuestros clientes. Es un lugar ideal para trabajar o estudiar mientras disfrutas de un buen café."
            ],
            [
                "pregunta" => "¿Aceptan reservaciones?",
                "respuesta" => "Para grupos grandes, recomendamos contactarnos con anticipación. Puedes escribirnos por nuestras redes sociales en Facebook e Instagram."
            ],
            [
                "pregunta" => "¿Tienen opciones vegetarianas o veganas?",
                "respuesta" => "Sí, contamos con opciones para diferentes preferencias alimenticias. Consulta con nuestro personal sobre el menú del día."
            ],
            [
                "pregunta" => "¿Cómo puedo seguir sus redes sociales?",
                "respuesta" => "Encuéntranos en Facebook como 'Café del Pueblo Hn' y en Instagram como '@cafedelpueblohn'. Publicamos nuestras promociones y novedades regularmente."
            ]
        ];
    }
}
