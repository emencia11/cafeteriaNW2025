<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Listado de Funciones</h2>
        <a class="btn btn-primary" href="index.php?page=Mantenimientos-Funcion&mode=INS">Nueva Función</a>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Código</th>
                            <th>Descripción</th>
                            <th>Estado</th>
                            <th>Tipo</th>
                            <th class="text-end">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        {{foreach funciones}}
                        <tr>
                            <td class="align-middle">{{fncod}}</td>
                            <td class="align-middle">{{fndsc}}</td>
                            <td class="align-middle"> <span class="badge-role">{{fnest}}</span></td>
                            <td class="align-middle"><span class="badge-role">{{fntyp}}</span></td>
                            <td class="align-middle text-end">
                                <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Funcion&mode=UPD&id={{fncod}}">Editar</a>
                                <a class="btn btn-sm btn-outline-danger" data-confirm="true" data-entity="la función {{fndsc}}" href="index.php?page=Mantenimientos-Funcion&mode=DEL&id={{fncod}}">Eliminar</a>
                                <a class="btn btn-sm btn-outline-info" href="index.php?page=Mantenimientos-Funcion&mode=DSP&id={{fncod}}">Ver</a>
                            </td>
                        </tr>
                        {{endfor funciones}}
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <small class="text-muted">Registros: {{total}}</small>
        </div>
    </div>
</section>