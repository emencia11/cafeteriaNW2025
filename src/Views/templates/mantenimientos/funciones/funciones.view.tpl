<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="mb-0">Listado de Funciones</h2>
        <a href="index.php?page=Mantenimientos-Funcion&mode=INS" class="btn btn-success">Nuevo</a>
    </div>
    <div class="card">
        <div class="card-body p-0">
            <table class="table table-striped mb-0">
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Descripción</th>
                        <th>Estado</th>
                        <th>Tipo</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    {{foreach funciones}}
                    <tr>
                        <td>{{fncod}}</td>
                        <td>{{fndsc}}</td>
                        <td>{{fnest}}</td>
                        <td>{{fntyp}}</td>
                        <td>
                            <a class="btn btn-sm btn-primary" href="index.php?page=Mantenimientos-Funcion&mode=UPD&id={{fncod}}">Editar</a>
                            <a class="btn btn-sm btn-danger" href="index.php?page=Mantenimientos-Funcion&mode=DEL&id={{fncod}}">Eliminar</a>
                            <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Funcion&mode=DSP&id={{fncod}}">Ver</a>
                        </td>
                    </tr>
                    {{endfor funciones}}
                </tbody>
            </table>
        </div>
        <div class="card-footer text-end">
            Registros: {{total}}
        </div>
    </div>
</section>