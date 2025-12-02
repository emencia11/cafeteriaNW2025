<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">Listado de Usuarios</h2>
        <a class="btn btn-primary" href="index.php?page=Mantenimientos-Usuario&mode=INS">Nuevo Usuario</a>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Correo</th>
                            <th>Nombre</th>
                            <th>Roles</th>
                            <th>Estado</th>
                            <th>Tipo</th>
                            <th class="text-end">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        {{foreach usuarios}}
                        <tr>
                            <td class="align-middle">{{usercod}}</td>
                            <td class="align-middle">{{useremail}}</td>
                            <td class="align-middle">{{username}}</td>
                            <td class="align-middle">
                                {{if roles}}
                                    {{foreach roles}}
                                        <span class="badge-role">{{rolesdsc}}</span>
                                    {{endfor roles}}
                                {{endif roles}}
                                {{ifnot roles}}-    
                                {{endifnot roles}}
                            </td>
                            <td class="align-middle"><span class="badge-role">{{userest}}</td>
                            <td class="align-middle"><span class="badge-role">
                                {{if usertipoLabel}}{{usertipoLabel}}{{endif usertipoLabel}}
                                {{ifnot usertipoLabel}}-{{endifnot usertipoLabel}}
                            </td>
                            <td class="align-middle text-end">
                                <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Usuario&mode=UPD&id={{usercod}}">Editar</a>
                                <a class="btn btn-sm btn-outline-danger" data-confirm="true" data-entity="el usuario {{username}}" href="index.php?page=Mantenimientos-Usuario&mode=DEL&id={{usercod}}">Eliminar</a>
                                <a class="btn btn-sm btn-outline-info" href="index.php?page=Mantenimientos-Usuario&mode=DSP&id={{usercod}}">Ver</a>
                            </td>
                        </tr>
                        {{endfor usuarios}}
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer text-end">
            <small class="text-muted">Registros: {{total}}</small>
        </div>
    </div>
</section>