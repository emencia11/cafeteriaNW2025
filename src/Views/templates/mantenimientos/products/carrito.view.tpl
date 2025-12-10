<section class="container py-5">
    <h2 class="mb-4">Mi Carrito de Compras</h2>

    {{if hasItems}}
    <div class="row">
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Producto</th>
                                <th class="text-center">Cant</th>
                                <th class="text-end">Precio</th>
                                <th class="text-end">Subtotal</th>
                                <th></th> </tr>
                        </thead>
                        <tbody>
                            {{foreach items}}
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <span class="fw-bold">{{nombre_producto}}</span>
                                    </div>
                                </td>
                                <td class="text-center">{{cantidad_compra}}</td>
                                <td class="text-end">L. {{precio_producto}}</td>
                                <td class="text-end fw-bold">L. {{subtotal}}</td>
                            </tr>
                            {{endfor items}}
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="m-0">Resumen del Pedido</h5>
                </div>
                <div class="card-body">
                    <div class="d-flex justify-content-between mb-3">
                        <span>Total a Pagar:</span>
                        <strong class="text-primary fs-4">L. {{total}}</strong>
                    </div>
                    <hr>
                    <form action="index.php?page=Mantenimientos-PCheckout" method="POST">
                        <button type="submit" class="btn btn-success w-100 py-2">
                            Proceder al Pago
                        </button>
                    </form>
                    <a href="index.php?page=Mantenimientos-Products" class="btn btn-outline-secondary w-100 py-2 mt-2">
                        Seguir Comprando
                    </a>
                </div>
            </div>
        </div>
    </div>
    {{endif hasItems}}

    {{ifnot hasItems}}
    <div class="text-center py-5">
        <div class="mb-3">
            <i class="fas fa-shopping-cart fa-4x text-muted"></i>
        </div>
        <h3>Tu carrito está vacío</h3>
        <p class="text-muted">Parece que aún no has agregado productos.</p>
        <a href="index.php?page=Mantenimientos-Products" class="btn btn-primary mt-3">
            Ir a la Tienda
        </a>
    </div>
    {{endifnot hasItems}}

</section>