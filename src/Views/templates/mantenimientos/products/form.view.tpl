<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="m-0"><i class="bi bi-box-seam"></i> {{modeDsc}}</h2>
        <a href="index.php?page=Mantenimientos-Products" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Volver al listado
        </a>
    </div>

    {{if hasErrores}}
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <strong><i class="bi bi-exclamation-triangle"></i> Errores encontrados:</strong>
            <ul class="mb-0 mt-2">
                {{foreach errores}}
                    <li>{{this}}</li>
                {{endfor errores}}
            </ul>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    {{endif hasErrores}}

    <div class="card shadow-sm">
        <div class="card-body">
            <form action="index.php?page=Mantenimientos-Product&mode={{mode}}&id_producto={{id_producto}}" 
                  method="POST" 
                  enctype="multipart/form-data"
                  id="formProducto">

                <input type="hidden" name="vlt" value="{{token}}">
                <input type="hidden" name="id_producto" value="{{id_producto}}">

                <div class="row">
                    <!-- Columna izquierda: Imagen -->
                    <div class="col-md-4">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Imagen del Producto</label>
                            
                            {{ifnot isDisplay}}
                                <input type="file" class="form-control" name="imagen_producto" 
                                       id="imagen_producto" accept="image/*" {{readonly}} 
                                       onchange="previewImage(event)" />
                                <small class="form-text text-muted">Opcional - Formatos: JPG, PNG, GIF (Máx. 2MB)</small>
                            {{endifnot isDisplay}}
                            
                            <div class="mt-3 text-center">
                                {{if imagen_producto}}
                                <img id="preview" 
                                     src="{{imagen_producto}}" 
                                     alt="Vista previa" 
                                     class="img-fluid rounded border"
                                     style="max-height: 300px;"/>
                                {{endif imagen_producto}}
                                {{ifnot imagen_producto}}
                                <div class="bg-light d-flex align-items-center justify-content-center rounded border" style="height: 300px;">
                                    <div class="text-center text-muted">
                                        <i class="bi bi-image" style="font-size: 3rem;"></i>
                                        <p class="mb-0 mt-2">Sin imagen</p>
                                    </div>
                                </div>
                                {{endifnot imagen_producto}}
                            </div>
                        </div>
                    </div>

                    <!-- Columna derecha: Datos del producto -->
                    <div class="col-md-8">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="codigo_barra_producto" class="form-label fw-bold">Código de Barras</label>
                                <input type="text" class="form-control" name="codigo_barra_producto" 
                                       id="codigo_barra_producto" value="{{codigo_barra_producto}}" 
                                       placeholder="Ej: 123456789012" {{readonly}} />
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="nombre_producto" class="form-label fw-bold">Nombre del Producto *</label>
                                <input type="text" class="form-control" name="nombre_producto" 
                                       id="nombre_producto" value="{{nombre_producto}}" 
                                       placeholder="Ej: Café Americano" {{readonly}} required />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="id_categoria_producto" class="form-label fw-bold">Categoría *</label>
                                <select class="form-select" name="id_categoria_producto" id="id_categoria_producto" {{readonly}} required>
                                    {{foreach categorias}}
                                    <option value="{{id_categoria}}" {{selected}}>{{nombre_categoria}}</option>
                                    {{endfor categorias}}
                                </select>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="id_marca" class="form-label fw-bold">Marca *</label>
                                <select class="form-select" name="id_marca" id="id_marca" {{readonly}} required>
                                    {{foreach marcas}}
                                    <option value="{{id_marca}}" {{selected}}>{{nombre_marca}}</option>
                                    {{endfor marcas}}
                                </select>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label for="precio_producto" class="form-label fw-bold">Precio (L.) *</label>
                                <input type="number" step="0.01" class="form-control" 
                                       name="precio_producto" id="precio_producto"
                                       value="{{precio_producto}}" placeholder="0.00" 
                                       min="0.01" {{readonly}} required />
                            </div>

                            <div class="col-md-4 mb-3">
                                <label for="cantidad_producto" class="form-label fw-bold">Stock *</label>
                                <input type="number" class="form-control" name="cantidad_producto" 
                                       id="cantidad_producto" value="{{cantidad_producto}}" 
                                       placeholder="0" min="0" {{readonly}} required />
                            </div>

                            <div class="col-md-4 mb-3">
                                <label for="estado_producto" class="form-label fw-bold">Estado</label>
                                <select class="form-select" name="estado_producto" id="estado_producto" {{readonly}}>
                                    <option value="1" {{selectedActivo}}>Activo</option>
                                    <option value="0" {{selectedInactivo}}>Inactivo</option>
                                </select>
                            </div>
                        </div>

                        <!-- Sección de compra (solo en modo display) -->
                        {{if isDisplay}}
                        <div class="card bg-light mt-3">
                            <div class="card-body">
                                <h5 class="card-title">Agregar al Carrito</h5>
                                <div class="row align-items-end">
                                    <div class="col-md-6">
                                        <label for="cantidad_compra" class="form-label">Cantidad a comprar:</label>
                                        <input type="number" class="form-control" name="cantidad_compra" 
                                               id="cantidad_compra" value="1" min="1" 
                                               max="{{cantidad_producto}}" required />
                                    </div>
                                    <div class="col-md-6">
                                        <button name="btn_añadir" type="submit" class="btn btn-success w-100">
                                            <i class="bi bi-cart-plus"></i> Añadir al carrito
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        {{endif isDisplay}}
                    </div>
                </div>

                <!-- Botones de acción -->
                <div class="d-flex justify-content-between mt-4 pt-3 border-top">
                    <button type="button" id="btnCancelar" class="btn btn-secondary">
                        <i class="bi bi-x-circle"></i> Cancelar
                    </button>
                    
                    {{if isIns}}
                    <button name="btn_confirmar" type="submit" class="btn btn-success">
                        <i class="bi bi-check-circle"></i> Guardar Producto
                    </button>
                    {{endif isIns}}
                    
                    {{if isUpd}}
                    <button name="btn_confirmar" type="submit" class="btn btn-primary">
                        <i class="bi bi-save"></i> Actualizar Producto
                    </button>
                    {{endif isUpd}}
                    
                    {{if isDel}}
                    <button name="btn_confirmar" type="submit" class="btn btn-danger">
                        <i class="bi bi-trash"></i> Confirmar Eliminación
                    </button>
                    {{endif isDel}}
                </div>
            </form>
        </div>
    </div>
</section>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const btn = document.getElementById("btnCancelar");
    if (btn) {
        btn.addEventListener("click", (e) => {
            e.preventDefault();
            e.stopPropagation();
            window.location.assign("index.php?page=Mantenimientos-Products");
        });
    }
});

// Vista previa de imagen
function previewImage(event) {
    const preview = document.getElementById('preview');
    const file = event.target.files[0];
    
    if (file) {
        const reader = new FileReader();
        reader.onload = function(e) {
            preview.src = e.target.result;
            preview.style.display = 'block';
        }
        reader.readAsDataURL(file);
    }
}
</script>