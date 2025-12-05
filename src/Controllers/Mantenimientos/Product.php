<?php

namespace Controllers\Mantenimientos;

use Controllers\PublicController;
use Utilities\Site;
use Utilities\Validators;
use Exception;
use Views\Renderer;
use Dao\Products\Products as ProductosDAO;

const ProductsList = "index.php?page=Mantenimientos-Products";
const ProductForm = "mantenimientos/products/form";

class Product extends PublicController
{
    private $modes =
    [
        "INS" => "Nuevo Producto",
        "UPD" => "Editando %s",
        "DSP" => "Detalle de %s",
        "DEL" => "Eliminando %s"
    ];
    private string $mode = '';
    private string $id_producto = "";
    private string $nombre_producto = "";
    private string $descripcion_producto = "";
    private string $imagen_producto = "";
    private string $marca_producto = "";
    private int $cantidad_producto = 0;
    private string $categoria_producto = "";
    private float  $precio_producto = 0.0;
    private array  $errores = [];

    public function run(): void
    {
        try{
            $this->page_init();
            if($this->isPostBack()){
                $this->errores = $this->validarPostData();
                if(count($this->errores) === 0){
                    try{
                        switch($this->mode){
                            case "INS":
                                $affectedRows = ProductosDAO::crearProducto(
                                    $this->nombre_producto,
                                    $this->descripcion_producto,
                                    $this->imagen_producto,
                                    $this->marca_producto,
                                    $this->cantidad_producto,
                                    $this->categoria_producto,
                                    $this->precio_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto creado exitosamente.");
                                }
                                break;
                            case "UPD":
                                $affectedRows = ProductosDAO::actualizarProducto(
                                    $this->id_producto,
                                    $this->nombre_producto,
                                    $this->descripcion_producto,
                                    $this->imagen_producto,
                                    $this->marca_producto,
                                    $this->cantidad_producto,
                                    $this->categoria_producto,
                                    $this->precio_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto actualizado exitosamente.");
                                }
                                break;
                            case "DEL":
                                $affectedRows = ProductosDAO::eliminarProducto(
                                    $this->id_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto eliminado exitosamente.");
                                }
                                break;
                        }
                    }catch(Exception $ex){
                        error_log($ex->getMessage());
                        Site::redirectToWithMsg(ProductsList, "Sucedió un problema. Reintente nuevamente.");
                    }
                }

            }
            Renderer::render(
                ProductForm,
                $this->preparar_datos_vista()
            );
        }catch(Exception $ex){
           error_log($ex->getMessage());
            Site::redirectToWithMsg(ProductsList, "Sucedió un problema. Reintente nuevamente.");
        }
    }

    private function page_init()
    {
        if (isset($_GET["mode"]) && isset($this->modes[$_GET["mode"]])) {
            $this->mode = $_GET["mode"];

            // Si NO es INS, entonces debe recibir ID
            if ($this->mode !== "INS") {
                if (!isset($_GET["id_producto"])) {
                    throw new Exception("Id de Producto no es válido");
                }

                $tmpId = $_GET["id_producto"];
                $tmpProducto = ProductosDAO::obtenerPorId($tmpId);

                if (!$tmpProducto) {
                    throw new Exception("No se encontró el producto solicitado");
                }

                // Asignación
                $this->id_producto = $tmpProducto["id_producto"];
                $this->nombre_producto = $tmpProducto["nombre_producto"];
                //$this->descripcion_producto = $tmpProducto["descripcion_producto"];
                $this->imagen_producto = $tmpProducto["imagen_producto"];
                $this->marca_producto = $tmpProducto["id_marca"]; // FK
                $this->cantidad_producto = $tmpProducto["cantidad_producto"];
                //$this->categoria_producto = $tmpProducto["categoria_producto"];
                $this->precio_producto = $tmpProducto["precio_producto"];

                // ✔ cargar marcas para el combobox
                $this->marcas = ProductosDAO::obtenerMarcas();

            } else {
                // Modo INS → no cargar datos
                $this->marcas = []; // no necesario pero evita warnings
            }

        } else {
            throw new Exception("Valor de mode no es válido");
        }
    }
    private function generarTokenDeValidacion()
    {
        $this->validationToken = md5(gettimeofday(true) . $this->name . rand(1000, 9999));
        $_SESSION[$this->name . "_token"] = $this->validationToken;
    }

    private function validatePostData()
    {
        $errors = [];

        // 1. Validación del Token
        $this->validationToken = $_POST["vlt"] ?? '';
        if (
            isset($_SESSION[$this->name . "_token"]) &&
            $_SESSION[$this->name . "_token"] !== $this->validationToken
        ) {
            throw new \Exception("Error de validación de Token");
        }

        // 2. Captura de datos del formulario
        $this->id_producto = $_POST["id_producto"] ?? '';
        $this->nombre_producto = $_POST["nombre_producto"] ?? '';
        $this->descripcion_producto = $_POST["descripcion_producto"] ?? '';
        $this->imagen_producto = $_POST["imagen_producto"] ?? '';       // o $_FILES si es upload
        $this->marca_producto = $_POST["marca_producto"] ?? '';         // id_marca cuando sea combo
        $this->cantidad_producto = intval($_POST["cantidad_producto"] ?? 0);
        $this->categoria_producto = $_POST["categoria_producto"] ?? '';
        $this->precio_producto = floatval($_POST["precio_producto"] ?? 0);

        // 3. Validaciones (ajústalas a tu necesidad)
        if (Validators::IsEmpty($this->nombre_producto)) {
            $errors[] = "El nombre del producto no puede estar vacío.";
        }

        if (Validators::IsEmpty($this->descripcion_producto)) {
            $errors[] = "La descripción del producto no puede estar vacía.";
        }

        if (Validators::IsEmpty($this->marca_producto)) {
            $errors[] = "Debe seleccionar una marca válida.";
        }

        if ($this->precio_producto <= 0) {
            $errors[] = "El precio debe ser mayor que 0.";
        }

        if ($this->cantidad_producto < 0) {
            $errors[] = "La cantidad no puede ser negativa.";
        }

        return $errors;
    }
     private function preparar_datos_vista()
    {
        $viewData = [];
        $viewData["mode"] = $this->mode;

        $viewData["modeDsc"] = $this->modes[$this->mode];

        if ($this->mode !== "INS") {
            $viewData["modeDsc"] = sprintf($viewData["modeDsc"], $this->nombre_producto);
        }

        $viewData["id_producto"] = $this->id_producto;
        $viewData["nombre_producto"] = $this->nombre_producto;
        $viewData["marca_producto"] = $this->marca_producto;
        $viewData["precio_producto"] = $this->precio_producto;
        $viewData["cantidad_producto"] = $this->cantidad_producto;
        
        $this->generarTokenDeValidacion();
        $viewData["token"] = $this->validationToken;

        $viewData["errores"] = $this->errores;
        $viewData["hasErrores"] = count($this->errores) > 0;

        $viewData["codigoReadonly"] = $this->mode !== "INS" ? "readonly" : "";

        $viewData["readonly"] = in_array($this->mode, ["DSP", "DEL"]) ? "readonly" : "";

        $viewData["isDisplay"] = $this->mode === "DSP";

        //$viewData["selected" . $this->estado] = "selected";
        return $viewData;
    }

}