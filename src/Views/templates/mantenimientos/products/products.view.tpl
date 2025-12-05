<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Listado de Productos</h2>
    <!--<a class="btn btn-primary" href="index.php?page=Mantenimientos-Funcion&mode=INS">Nueva Función</a>-->
    </div>
    <div class="container mt-4">
    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-5 g-4">
        
        {{foreach productos}}
        <div class="col">
            <div class="card h-100 shadow-sm">
                
                <img src="{{imagen_producto}}" 
                     alt="{{nombre_producto}}" 
                     class="card-img-top"
                     style="height: 200px; object-fit: cover;">
                
                <div class="card-body">
                    <h4class="card-title">{{id_producto}}</h4>
                    <h5 class="card-title">{{nombre_producto}}</h5>

                    <h6 class="text-muted">{{nombre_marca}}</h6>
                    <p class="card-text" style="font-size: 0.9rem;">
                        {{precio_producto}} &nbsp; LPS</br>
                        {{cantidad_producto}} unidades disponibles
                    </p>
                    <button class="btn btn-sm btn-outline-primary w-100" 
                            onclick="location.href='index.php?page=Mantenimientos-Product&mode=DSP&id_producto={{id_producto}}'">
                        Ver Detalles</button>
                </div>

            </div>
        </div>
        {{endfor productos}}

    </div>
</div>
</section>