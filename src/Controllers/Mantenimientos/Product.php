<?php

namespace Controllers\Mantenimientos;

use Controllers\PrivateController;
use Utilities\Site;
use Utilities\Validators;
use Exception;
use Views\Renderer;
use Dao\Products\Products as ProductosDAO;

const ProductsList = "index.php?page=Mantenimientos-Products";
const ProductForm = "mantenimientos/products/form";

class Product extends PrivateController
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
    private string $codigo_barra_producto = "";
    private string $nombre_producto = "";
    private string $imagen_producto = "";
    private float  $precio_producto = 0.0;
    private int $cantidad_producto = 0;
    private int $estado_producto = 1;
    private int $id_marca = 1;
    private int $id_categoria_producto = 1;

    private string $validationToken = "";

    private array  $errores = [];

    public function run(): void
    {
        try {
            $this->page_init();
            if ($this->isPostBack()) {
                if (isset($_POST["btn_añadir"])) {
                    $producto_itemp = [
                        "id_producto" => $_POST["id_producto"],
                        "nombre_producto" => $_POST["nombre_producto"],
                        "precio_producto" => floatval($_POST["precio_producto"]),
                        "cantidad_compra" => intval($_POST["cantidad_compra"])
                    ];

                    if (!isset($_SESSION["carrito_compras"])) {
                        $_SESSION["carrito_compras"] = array();
                    }

                    $_SESSION["carrito_compras"][] = $producto_itemp;

                    Site::redirectToWithMsg(ProductsList, "Producto añadido al carrito.");

                    return;
                }
                $this->errores = $this->validatePostData();
                if (count($this->errores) === 0) {
                    try {
                        switch ($this->mode) {
                            case "INS":
                                $affectedRows = ProductosDAO::crearProducto(
                                    $this->codigo_barra_producto,
                                    $this->nombre_producto,
                                    $this->imagen_producto,
                                    $this->cantidad_producto,
                                    $this->precio_producto,
                                    $this->estado_producto,
                                    $this->id_marca,
                                    $this->id_categoria_producto
                                );
                                if ($affectedRows > 0) {
                                    Site::redirectToWithMsg(ProductsList, "Producto creado exitosamente.");
                                } else {
                                    $this->errores[] = "No se pudo crear el producto.";
                                }
                                break;
                            case "UPD":
                                $affectedRows = ProductosDAO::actualizarProducto(
                                    $this->id_producto,
                                    $this->codigo_barra_producto,
                                    $this->nombre_producto,
                                    $this->imagen_producto,
                                    $this->cantidad_producto,
                                    $this->precio_producto,
                                    $this->estado_producto,
                                    $this->id_marca,
                                    $this->id_categoria_producto
                                );
                                if ($affectedRows > 0) {
                                    Site::redirectToWithMsg(ProductsList, "Producto actualizado exitosamente.");
                                } else {
                                    $this->errores[] = "No se pudo actualizar el producto.";
                                }
                                break;
                            case "DEL":
                                $affectedRows = ProductosDAO::eliminarProducto(
                                    $this->id_producto
                                );
                                if ($affectedRows > 0) {
                                    Site::redirectToWithMsg(ProductsList, "Producto eliminado exitosamente.");
                                } else {
                                    $this->errores[] = "No se pudo eliminar el producto.";
                                }
                                break;
                        }
                    } catch (Exception $ex) {
                        error_log("Error en Product: " . $ex->getMessage());
                        error_log("Stack trace: " . $ex->getTraceAsString());
                        $this->errores[] = "Error: " . $ex->getMessage();
                    }
                }
            }
        } catch (Exception $ex) {
            error_log($ex->getMessage());
            Site::redirectToWithMsg(ProductsList, "Sucedió un problema. Reintente nuevamente.");
        } finally {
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
                $this->codigo_barra_producto = $tmpProducto["codigo_barra_producto"] ?? "";
                $this->nombre_producto = $tmpProducto["nombre_producto"];
                $this->imagen_producto = $tmpProducto["imagen_producto"];
                $this->cantidad_producto = $tmpProducto["cantidad_producto"];
                $this->precio_producto = $tmpProducto["precio_producto"];
                $this->estado_producto = $tmpProducto["estado_producto"] ?? 1;
                $this->id_marca = $tmpProducto["id_marca"] ?? 1;
                $this->id_categoria_producto = $tmpProducto["id_categoria_producto"] ?? 1;
            }
        } else {
            throw new Exception("Valor de mode no es válido");
        }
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
            throw new Exception("Error de validación de Token");
        }

        $this->id_producto = $_POST["id_producto"] ?? 0;
        $this->codigo_barra_producto = $_POST["codigo_barra_producto"] ?? '';
        $this->nombre_producto = $_POST["nombre_producto"] ?? '';
        $this->cantidad_producto = intval($_POST["cantidad_producto"] ?? 0);
        $this->precio_producto = floatval($_POST["precio_producto"] ?? 0);
        $this->estado_producto = intval($_POST["estado_producto"] ?? 1);
        $this->id_marca = intval($_POST["id_marca"] ?? 1);
        $this->id_categoria_producto = intval($_POST["id_categoria_producto"] ?? 1);

        // Procesamiento de la imagen
        if ($this->mode === "INS") {
            if (isset($_FILES["imagen_producto"]) && $_FILES["imagen_producto"]["error"] === UPLOAD_ERR_OK) {
                $imagen = $_FILES["imagen_producto"];
                $nombreArchivo = $imagen["name"];
                $tipoArchivo = $imagen["type"];
                $rutaTemporal = $imagen["tmp_name"];

                // Validar tipo de archivo
                $tiposPermitidos = ["image/jpeg", "image/jpg", "image/png", "image/gif"];
                if (!in_array($tipoArchivo, $tiposPermitidos)) {
                    $errors[] = "El tipo de archivo no es válido. Solo se permiten imágenes JPG, PNG o GIF.";
                } else {
                    // Crear directorio si no existe
                    $directorioDestino = __DIR__ . "/../../../public/imgs/cartas/";
                    if (!file_exists($directorioDestino)) {
                        mkdir($directorioDestino, 0777, true);
                    }

                    // Generar nombre único para evitar sobrescritura
                    $extension = pathinfo($nombreArchivo, PATHINFO_EXTENSION);
                    $nombreUnico = uniqid("producto_", true) . "." . $extension;
                    $rutaAbsoluta = $directorioDestino . $nombreUnico;
                    $rutaRelativa = "public/imgs/cartas/" . $nombreUnico;

                    // Mover archivo
                    if (move_uploaded_file($rutaTemporal, $rutaAbsoluta)) {
                        $this->imagen_producto = $rutaRelativa;
                    } else {
                        $errors[] = "Error al subir la imagen del producto. Verifique los permisos de la carpeta.";
                    }
                }
            }
            // La imagen es opcional, si no se sube, queda vacía
        } else {
            // Para UPD o DEL, mantener la imagen existente si no se sube una nueva
            if (isset($_FILES["imagen_producto"]) && $_FILES["imagen_producto"]["error"] === UPLOAD_ERR_OK) {
                $imagen = $_FILES["imagen_producto"];
                $nombreArchivo = $imagen["name"];
                $tipoArchivo = $imagen["type"];
                $rutaTemporal = $imagen["tmp_name"];

                $tiposPermitidos = ["image/jpeg", "image/jpg", "image/png", "image/gif"];
                if (!in_array($tipoArchivo, $tiposPermitidos)) {
                    $errors[] = "El tipo de archivo no es válido. Solo se permiten imágenes JPG, PNG o GIF.";
                } else {
                    // Crear directorio si no existe
                    $directorioDestino = __DIR__ . "/../../../public/imgs/cartas/";
                    if (!file_exists($directorioDestino)) {
                        mkdir($directorioDestino, 0777, true);
                    }

                    $extension = pathinfo($nombreArchivo, PATHINFO_EXTENSION);
                    $nombreUnico = uniqid("producto_", true) . "." . $extension;
                    $rutaAbsoluta = $directorioDestino . $nombreUnico;
                    $rutaRelativa = "public/imgs/cartas/" . $nombreUnico;

                    if (move_uploaded_file($rutaTemporal, $rutaAbsoluta)) {
                        $this->imagen_producto = $rutaRelativa;
                    } else {
                        $errors[] = "Error al subir la imagen del producto. Verifique los permisos de la carpeta.";
                    }
                }
            }
            // Si no hay nueva imagen, mantener la existente (ya está cargada en page_init)
        }

        if (Validators::IsEmpty($this->nombre_producto)) {
            $errors[] = "El nombre del producto no puede estar vacío.";
        }

        if ($this->precio_producto <= 0) {
            $errors[] = "El precio debe ser mayor que 0.";
        }
        if ($this->cantidad_producto < 0) {
            $errors[] = "La cantidad no puede ser negativa.";
        }

        // Validar código de barras único (solo si se proporciona)
        if (!empty($this->codigo_barra_producto) && $this->mode === "INS") {
            if (ProductosDAO::existeCodigoBarras($this->codigo_barra_producto)) {
                $errors[] = "El código de barras ya existe en el sistema.";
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
        $viewData["codigo_barra_producto"] = $this->codigo_barra_producto;
        $viewData["nombre_producto"] = $this->nombre_producto;
        $viewData["imagen_producto"] = $this->imagen_producto ?: '';
        $viewData["precio_producto"] = $this->precio_producto;
        $viewData["cantidad_producto"] = $this->cantidad_producto;
        $viewData["estado_producto"] = $this->estado_producto;
        $viewData["id_marca"] = $this->id_marca;
        $viewData["id_categoria_producto"] = $this->id_categoria_producto;

        $categorias = ProductosDAO::getCategorias();
        foreach ($categorias as &$cat) {
            $cat['selected'] = ($cat['id_categoria'] == $this->id_categoria_producto) ? 'selected' : '';
        }
        $viewData["categorias"] = $categorias;

        $marcas = ProductosDAO::getMarcas();
        foreach ($marcas as &$marca) {
            $marca['selected'] = ($marca['id_marca'] == $this->id_marca) ? 'selected' : '';
        }
        $viewData["marcas"] = $marcas;

        $viewData["errores"] = $this->errores;
        $viewData["hasErrores"] = count($this->errores) > 0;

        $viewData["codigoReadonly"] = $this->mode !== "INS" ? "readonly" : "";
        $viewData["readonly"] = in_array($this->mode, ["DSP", "DEL"]) ? "readonly" : "";

        $viewData["isIns"] = $this->mode === "INS";
        $viewData["isUpd"] = $this->mode === "UPD";
        $viewData["isDisplay"] = $this->mode === "DSP";
        $viewData["isDel"] = $this->mode === "DEL";
        $viewData["selectedActivo"] = $this->estado_producto == 1 ? "selected" : "";
        $viewData["selectedInactivo"] = $this->estado_producto == 0 ? "selected" : "";

        $viewData["product_UPD"] = $this->isFeatureAutorized("Products_UPD");
        $viewData["product_DEL"] = $this->isFeatureAutorized("Products_DEL");

        return $viewData;
    }
}
