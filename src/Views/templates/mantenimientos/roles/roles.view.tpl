<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Listado de Roles</h2>
        <a class="btn btn-primary" href="index.php?page=Mantenimientos-Rol&mode=INS">Nuevo Rol</a>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col">Código</th>
                            <th scope="col">Descripción</th>
                            <th scope="col">Funciones</th>
                            <th scope="col">Estado</th>
                            <th scope="col" class="text-end">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        {{foreach roles}}
                        <tr>
                            <td class="align-middle">{{rolescod}}</td>
                            <td class="align-middle">{{rolesdsc}}</td>
                            <td class="align-middle">
                                {{if funciones}}
                                    {{foreach funciones}}
                                        <span class="badge-role">{{fndsc}}</span>
                                    {{endfor funciones}}
                                {{endif funciones}}
                                {{ifnot funciones}}-
                                {{endifnot funciones}}
                            </td>
                            <td class="align-middle"><span class="badge-role">{{rolesest}}</span></td>
                            <td class="align-middle text-end">
                                <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Rol&mode=UPD&id={{rolescod}}">Editar</a>
                                <a class="btn btn-sm btn-outline-danger" data-confirm="true" data-entity="el rol {{rolesdsc}}" href="index.php?page=Mantenimientos-Rol&mode=DEL&id={{rolescod}}">Eliminar</a>
                                <a class="btn btn-sm btn-outline-info" href="index.php?page=Mantenimientos-Rol&mode=DSP&id={{rolescod}}">Ver</a>
                            </td>
                        </tr>
                        {{endfor roles}}
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <small class="text-muted">Registros: {{total}}</small>
        </div>
    </div>
</section>