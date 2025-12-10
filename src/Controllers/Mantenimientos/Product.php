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
    private int $id_producto = 0;
    private string $nombre_producto = "";
    private string $descripcion_producto = "";
    private string|array|null $imagen_producto = null;
    private float  $precio_producto = 0.0;
    private string $cantidad_producto = '';
    private string $boton ="";

    private string $validationToken = ""; 


    private array  $errores = [];

    public function run(): void
    {
        try{
            $this->page_init();
            if($this->isPostBack()){
                if(isset($_POST["btn_añadir"])){
                    if (empty($_POST['nombre_producto']) || 
                        empty($_POST['descripcion_producto']) || 
                        empty($_FILES['imagen_producto']) ||
                        empty($_POST['cantidad_producto']) || 
                        empty($_POST['precio_producto'])) {
                        throw new Exception("Todos los campos son obligatorios.");
                    }
                    else{
                    $producto_itemp = [
                    "id_producto"=>intval($_POST["id_producto"]),
                    "nombre_producto"=>$_POST["nombre_producto"],
                    "descripcion_producto"=>$_POST["descripcion_producto"],
                    "precio_producto"=>floatval($_POST["precio_producto"]),
                    "cantidad_compra"=>intval($_POST["cantidad_compra"])
                ];
            }

                if (!isset($_SESSION["carrito_compras"])) {
                    $_SESSION["carrito_compras"] = [];
                }

                $_SESSION["carrito_compras"][] = $producto_itemp;

                Site::redirectToWithMsg(ProductsList, "Producto añadido al carrito.");

                return;
                }
                $this->errores = $this->validatePostData();
                if(count($this->errores) === 0){
                    try{
                        switch($this->mode){
                            case "INS":
                                $affectedRows = ProductosDAO::crearProducto(
                                    $this->nombre_producto,
                                    $this->descripcion_producto,
                                    $this->imagen_producto,
                                    $this->cantidad_producto,
                                    $this->precio_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto creado exitosamente.");
                                }
                                else{
                                    $this->errores[]="No se pudo ingresar el incidente.";
                                }
                                break;
                            case "UPD":
                                $affectedRows = ProductosDAO::actualizarProducto(
                                    $this->id_producto, 
                                    $this->nombre_producto,
                                    $this->descripcion_producto,
                                    $this->imagen_producto,
                                    $this->cantidad_producto,
                                    $this->precio_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto actualizado exitosamente.");
                                }else{
                                    $this->errores[]="No se pudo ingresar el incidente.";
                                }
                                break;
                            case "DEL":
                                $affectedRows = ProductosDAO::eliminarProducto(
                                    $this->id_producto
                                );
                                if($affectedRows > 0){
                                    Site::redirectToWithMsg(ProductsList, "Producto eliminado exitosamente.");
                                }
                                else{
                                    $this->errores[]="No se pudo borrar el mueble";
                                }
                                break;
                        }
                    }catch(Exception $ex){
                        error_log($ex->getMessage(), 0);
                        $this->errores[] = "Ocurrió un error al procesar su solicitud";
                    }
                }
                
            }
        }catch(Exception $ex){
           error_log($ex->getMessage());
            Site::redirectToWithMsg(ProductsList, "Sucedió un problema. Reintente nuevamente.");
        }finally{
            $viewData = $this->preparar_datos_vista();
            Renderer::render(ProductForm, $viewData);
        }
    }

    private function page_init()
    {
        if (isset($_GET["mode"]) && isset($this->modes[$_GET["mode"]])) {
            $this->mode = $_GET["mode"];

            if ($this->mode !== "INS") {
                $tmpId = '';
               if (isset($_GET["id_producto"])) {
                    $tmpId = $_GET["id_producto"];
                } else {
                    throw new Exception("Código no es Válido");
                }

                $tmpProducto = ProductosDAO::obtenerPorId($tmpId);

                if (count($tmpProducto) === 0) {
                    throw new Exception("No se encontró ningún incidente");
                }

                // Asignación
                $this->id_producto = $tmpProducto["id_producto"];
                $this->nombre_producto = $tmpProducto["nombre_producto"];
                $this->descripcion_producto = $tmpProducto["descripcion_producto"];
                $this->imagen_producto = $tmpProducto["imagen_producto"];
                $this->cantidad_producto = $tmpProducto["cantidad_producto"];
                $this->precio_producto = $tmpProducto["precio_producto"];


            }
        } else {
            throw new Exception("Valor de mode no es válido");
        }
    }
    

    private function validatePostData()
    {
        $errors = [];

        $this->validationToken = $_POST["vlt"] ?? '';
        if (
            isset($_SESSION[$this->name . "_token"]) &&
            $_SESSION[$this->name . "_token"] !== $this->validationToken
        ) {
            throw new Exception("Error de validación de Token");
        }
        $this->id_producto = isset($_POST["id_producto"]) ? (int)$_POST["id_producto"] : 0;
        $this->nombre_producto = isset($_POST["nombre_producto"]) ? trim($_POST["nombre_producto"]) : '';
        $this->descripcion_producto = isset($_POST["descripcion_producto"]) ? trim($_POST["descripcion_producto"]) : '';
        $this->imagen_producto = $_FILES["imagen_producto"] ?? null;
        $this->cantidad_producto = isset($_POST["cantidad_producto"]) ? (int)$_POST["cantidad_producto"] : 0;
        $this->precio_producto = isset($_POST["precio_producto"]) ? (float)$_POST["precio_producto"] : 0.0;

        if (Validators::IsEmpty($this->nombre_producto)) {
            $errors[] = "El nombre del producto no puede estar vacío.";
        }

        if (Validators::IsEmpty($this->descripcion_producto)) {
            $errors[] = "La descripción del producto no puede estar vacía.";
        }
        
        if ($this->precio_producto <= 0) {
            $errors[] = "El precio debe ser mayor que 0.";
        }
        
        if ($this->cantidad_producto < 0) {
            $errors[] = "La cantidad no puede ser negativa.";
        }
        
        if ($this->mode === 'INS') {
            if (empty($this->imagen_producto) || $this->imagen_producto['error'] === UPLOAD_ERR_NO_FILE) {
                $errors[] = "Debe seleccionar una imagen para el producto.";
            } elseif ($this->imagen_producto['error'] !== UPLOAD_ERR_OK) {
                $errors[] = "Error al subir la imagen. Código: " . $this->imagen_producto['error'];
            }
        }

        return $errors;
    }
        private function generarTokenDeValidacion()
    {
        $this->validationToken = md5(gettimeofday(true) . $this->name . rand(1000, 9999));
        $_SESSION[$this->name . "_token"] = $this->validationToken;
    }

    private function preparar_datos_vista()
    {
        $viewData = [];
        $this->generarTokenDeValidacion();

        $viewData["token"] = $this->validationToken;
        $viewData["mode"] = $this->mode;
        $viewData["modeDsc"] = $this->modes[$this->mode];

        if ($this->mode !== "INS") {
            $viewData["modeDsc"] = sprintf($viewData["modeDsc"], $this->nombre_producto);
        }

        $viewData["id_producto"] = $this->id_producto;
        $viewData["nombre_producto"] = $this->nombre_producto;
        $viewData["descripcion_producto"] = $this->descripcion_producto;
        $viewData["imagen_producto"] = $this->imagen_producto;
        $viewData["precio_producto"] = $this->precio_producto;
        $viewData["cantidad_producto"] = $this->cantidad_producto;
        

        $viewData["errores"] = $this->errores;
        $viewData["hasErrores"] = count($this->errores) > 0;

        $viewData["codigoReadonly"] = $this->mode !== "INS" ? "readonly" : "";

        $viewData["readonly"] = in_array($this->mode, ["DSP", "DEL"]) ? "readonly" : "";

        $viewData["isIns"] = $this->mode === "INS";
        $viewData["isDisplay"] = $this->mode === "DSP";

        $oculto_when = ["DSP","DEL"];
        $comprobando = in_array($this->mode, $oculto_when);

        $viewData["typo"] = $comprobando ? "hidden" : "file";

        $viewData["INS_MODE"]= $this->mode === "INS" ? "hidden" : "text";


        //$viewData["selected" . $this->estado] = "selected";
        return $viewData;
    }

}