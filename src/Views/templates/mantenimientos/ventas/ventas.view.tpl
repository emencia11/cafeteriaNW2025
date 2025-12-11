<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Historial de Ventas</h2>
    </div>

    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card bg-success text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Total Ventas</h6>
                    <h3>{{total_ventas}}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card bg-primary text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Total Ingresos</h6>
                    <h3>L {{total_ingresos}}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card bg-info text-white shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">Productos Vendidos</h6>
                    <h3>{{total_productos_vendidos}}</h3>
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
                            <th scope="col">ID Compra</th>
                            <th scope="col">Producto</th>
                            <th scope="col">Cantidad</th>
                            <th scope="col">Precio Unitario</th>
                            <th scope="col">Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        {{foreach ventas}}
                        <tr>
                            <td class="align-middle">{{id_compra}}</td>
                            <td class="align-middle">{{nombre_producto}}</td>
                            <td class="align-middle">{{cantidad_comprada}}</td>
                            <td class="align-middle">L {{valor}}</td>
                            <td class="align-middle"><strong>L {{total}}</strong></td>
                        </tr>
                        {{endfor ventas}}
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <small class="text-muted">Registros: {{total}}</small>
        </div>
    </div>
</section>
