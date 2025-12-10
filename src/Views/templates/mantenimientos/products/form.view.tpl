<section class="container py-4">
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

    <form action="index.php?page=Mantenimientos-Product&mode={{mode}}&id_producto={{id_producto}}" 
          method="POST" 
          enctype="multipart/form-data">
        <input type="hidden" name="vlt" value="{{token}}">
        <div class="row g-3">
            <input type="text" value="{{codigoReadonly}}" style="display:none;"/>
            <input type="hidden" name="id_producto" value="{{id_producto}}">

            <div class="row align-items-start mt-3 pt-2">
                
                <div class="col-md-5 mb-3">
                        <div class="mb-2">
                            <img src="{{imagen_producto}}" 
                                 alt="{{nombre_producto}}" 
                                 class="img-fluid rounded" style="width:70%;"/>
                        </div>
                </div>

                <div class="col-md-7">
                    <div class="mb-3">
                        <label for="nombre_producto" class="form-label">Nombre Producto</label>
                        <input type="text" class="form-control" name="nombre_producto" id="nombre_producto"
                               value="{{nombre_producto}}" {{readonly}} />
                    </div>

                    <div class="mb-3">
                        <label for="imagen_producto"{{typo}} class="form-label">Ingrese la imagen del producto</label> </br>
                        <input type="file" class="form-img" name="imagen_producto" accept="image/*" id="imagen_producto" {{typo}}/>
                    </div>

                    <div class="mb-3">
                        <label for="descripcion_producto" class="form-label">Descripción</label>
                        <textarea class="form-control" name="descripcion_producto" 
                                  id="descripcion_producto" {{readonly}}>{{descripcion_producto}}</textarea>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="cantidad_producto" class="form-label">Cantidad Stock</label>
                            <input type="text" class="form-control" name="cantidad_producto" id="cantidad_producto"
                                   value="{{cantidad_producto}}" {{readonly}} />
                        </div>

                        <div class="col-md-6">
                            <label for="precio_producto" class="form-label">Precio</label>
                            <input type="number" step="0.01" class="form-control" name="precio_producto" id="precio_producto"
                                   value="{{precio_producto}}" {{readonly}} />
                        </div>
                    <div class="row g-4">
                        <div class="col-md-6">
                            <label for="cantidad_compra" class="form-label" {{INS_MODE}}>Cantidad a comprar:</label>
                            <input type="number" class="form-control" name="cantidad_compra" id="cantidad_producto"
                                   value="1" {{INS_MODE}}/>
                        </div>
                    </div>
                </div>
            </div>

            <div class="d-flex gap-3 mt-4">
                <button id="btnCancelar" class="btn btn-secondary">Cancelar</button>
                
                {{if isDisplay}}
                <button name="btn_añadir" type="submit" class="btn btn-primary">Añadir al carrito</button>
                {{endif isDisplay}}
                
                {{if isIns}}
                <button name="btn_confirmar" type="submit" class="btn btn-primary">Guardar</button>
                {{endif isIns}}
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
            window.location.assign("index.php?page=Mantenimientos-Products");
        });
    }
});
</script>