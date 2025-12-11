<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Listado de Productos</h2>
        <div class="d-flex gap-2">
            {{if product_INS}}
            <a class="btn btn-primary" href="index.php?page=Mantenimientos-Product&mode=INS">
                <i class="bi bi-plus-circle"></i> Nuevo Producto
            </a>
            {{endif product_INS}}
            {{if carrito_access}}
            <a class="btn btn-success" href="index.php?page=Mantenimientos-PCarrito">
                <i class="bi bi-cart"></i> Carrito ({{carrito_cantidad}})
            </a>
            {{endif carrito_access}}
        </div>
    </div>

    <!-- Estadísticas -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card bg-primary text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Total Productos</h6>
                    <h3>{{total}}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-success text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Productos Activos</h6>
                    <h3>{{total_activos}}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-warning text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Stock Bajo</h6>
                    <h3>{{stock_bajo}}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card bg-danger text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Sin Stock</h6>
                    <h3>{{sin_stock}}</h3>
                </div>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col">Código</th>
                            <th scope="col">Nombre</th>
                            <th scope="col">Precio</th>
                            <th scope="col">Stock</th>
                            <th scope="col">Estado</th>
                            <th scope="col" class="text-end">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        {{foreach productos}}
                        <tr>
                            <td class="align-middle"><small>{{codigo_barra_producto}}</small></td>
                            <td class="align-middle"><strong>{{nombre_producto}}</strong></td>
                            <td class="align-middle"><span class="badge bg-success">L. {{precio_producto}}</span></td>
                            <td class="align-middle">
                                {{if cantidad_producto_class}}
                                    <span class="badge {{cantidad_producto_class}}">{{cantidad_producto}}</span>
                                {{endif cantidad_producto_class}}
                            </td>
                            <td class="align-middle">
                                {{if estado_producto}}
                                    <span class="badge bg-success">Activo</span>
                                {{endif estado_producto}}
                                {{ifnot estado_producto}}
                                    <span class="badge bg-secondary">Inactivo</span>
                                {{endifnot estado_producto}}
                            </td>
                            <td class="align-middle text-end">
                                {{if ~product_UPD}}
                                <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Product&mode=UPD&id_producto={{id_producto}}">Editar</a>
                                {{endif ~product_UPD}}
                                {{if ~product_DEL}}
                                <a class="btn btn-sm btn-outline-danger" href="index.php?page=Mantenimientos-Product&mode=DEL&id_producto={{id_producto}}">Eliminar</a>
                                {{endif ~product_DEL}}
                                {{if ~product_DSP}}
                                <a class="btn btn-sm btn-outline-info" href="index.php?page=Mantenimientos-Product&mode=DSP&id_producto={{id_producto}}">Ver</a>
                                {{endif ~product_DSP}}
                            </td>
                        </tr>
                        {{endfor productos}}
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <small class="text-muted">Registros: {{total}}</small>
        </div>
    </div>
</section>