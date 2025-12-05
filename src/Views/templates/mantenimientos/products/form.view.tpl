<section class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">{{modeDsc}}</h2>
    </div>

    {{if hasErrores}}
        <div class="alert alert-danger">
            <ul class="mb-0">
                {{foreach errores}}
                    <li>{{this}}</li>
                {{endfor errores}}
            </ul>
        </div>
    {{endif hasErrores}}

    <form class="form-section" action="index.php?page=Mantenimientos-Productos&mode={{mode}}&id_producto={{id_producto}}" method="POST">
        <input type="hidden" name="vlt" value="{{token}}" />

        <div class="row g-3">

            <!-- ID PRODUCTO -->
            <div class="col-md-3">
                <label for="id_producto" class="form-label">ID Producto</label>
                <input type="text" class="form-control" name="id_producto" id="id_producto"
                       value="{{id_producto}}" {{codigoReadonly}} />
            </div>

            <!-- NOMBRE PRODUCTO -->
            <div class="col-md-5">
                <label for="nombre_producto" class="form-label">Nombre Producto</label>
                <input type="text" class="form-control" name="nombre_producto" id="nombre_producto"
                       value="{{nombre_producto}}" {{readonly}} />
            </div>

            <!-- DESCRIPCIÓN -->
            <div class="col-md-4">
                <label for="descripcion_producto" class="form-label">Descripción</label>
                <textarea class="form-control" name="descripcion_producto" id="descripcion_producto" {{readonly}}>{{descripcion_producto}}</textarea>
            </div>

            <!-- IMAGEN -->
            <div class="col-md-4">
                <label for="imagen_producto" class="form-label">Imagen</label>
                {{if mode == "INS"}}
                    <input type="file" class="form-control" name="imagen_producto" id="imagen_producto" />
                {{else}}
                    <div class="mb-2">
                        <img src="/public/imgs/cartas/{{imagen_producto}}" alt="{{nombre_producto}}" class="img-thumbnail" style="max-height:150px;">
                    </div>
                    <input type="file" class="form-control" name="imagen_producto" id="imagen_producto" />
                {{endif mode == "INS"}}
            </div>

            <!-- MARCA -->
            <div class="col-md-4">
                <label for="marca_producto" class="form-label">Marca</label>
                {{if mode == "INS"}}
                    <input type="text" class="form-control" name="marca_producto" id="marca_producto" value="{{marca_producto}}" />
                {{else}}
                    <select name="marca_producto" id="marca_producto" class="form-select" {{readonly}}>
                        <option value="">Seleccione Marca</option>
                        {{foreach marcas}}
                            <option value="{{id_marca}}" {{if ../marca_producto == id_marca}}selected{{endif}}>{{nombre_marca}}</option>
                        {{endfor marcas}}
                    </select>
                {{endif mode == "INS"}}
            </div>

            <!-- CANTIDAD -->
            <div class="col-md-4">
                <label for="cantidad_producto" class="form-label">Cantidad</label>
                <input type="number" class="form-control" name="cantidad_producto" id="cantidad_producto"
                       value="{{cantidad_producto}}" {{readonly}} />
            </div>

            <!-- CATEGORÍA -->
            <div class="col-md-4">
                <label for="categoria_producto" class="form-label">Categoría</label>
                <input type="text" class="form-control" name="categoria_producto" id="categoria_producto"
                       value="{{categoria_producto}}" {{readonly}} />
            </div>

            <!-- PRECIO -->
            <div class="col-md-4">
                <label for="precio_producto" class="form-label">Precio</label>
                <input type="number" step="0.01" class="form-control" name="precio_producto" id="precio_producto"
                       value="{{precio_producto}}" {{readonly}} />
            </div>

            <!-- BOTONES -->
            <div class="col-12 form-actions mt-3">
                <button id="btnCancelar" class="btn btn-secondary">Cancelar</button>
                {{ifnot isDisplay}}
                    <button type="submit" class="btn btn-primary">Confirmar</button>
                {{endifnot isDisplay}}
            </div>
        </div>
    </form>
</section>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const btn = document.getElementById("btnCancelar");
    if (btn) {
        btn.addEventListener("click", (e) => {
            e.preventDefault();
            e.stopPropagation();
            window.location.assign("index.php?page=Mantenimientos-Productos");
        });
    }
});
</script>
