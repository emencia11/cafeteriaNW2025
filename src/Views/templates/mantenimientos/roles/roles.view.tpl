<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="mb-0">Listado de Roles</h2>
        <a href="index.php?page=Mantenimientos-Rol&mode=INS" class="btn btn-success">Nuevo</a>
    </div>
    <div class="card">
        <div class="card-body p-0">
            <table class="table table-striped mb-0">
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Descripción</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    {{foreach roles}}
                    <tr>
                        <td>{{rolescod}}</td>
                        <td>{{rolesdsc}}</td>
                        <td>{{rolesest}}</td>
                        <td>
                            <a class="btn btn-sm btn-primary" href="index.php?page=Mantenimientos-Rol&mode=UPD&id={{rolescod}}">Editar</a>
                            <a class="btn btn-sm btn-danger" href="index.php?page=Mantenimientos-Rol&mode=DEL&id={{rolescod}}">Eliminar</a>
                            <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Rol&mode=DSP&id={{rolescod}}">Ver</a>
                        </td>
                    </tr>
                    {{endfor roles}}
                </tbody>
            </table>
        </div>
        <div class="card-footer text-end">
            Registros: {{total}}
        </div>
    </div>
</section>