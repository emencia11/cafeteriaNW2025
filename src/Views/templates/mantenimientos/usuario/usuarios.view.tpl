<section class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="mb-0">Listado de Usuarios</h2>
        <a href="index.php?page=Mantenimientos-Usuario&mode=INS" class="btn btn-success">Nuevo</a>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Correo</th>
                        <th>Nombre</th>
                        <th>Roles</th>
                        <th>Estado</th>
                        <th>Tipo</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    {{foreach usuarios}}
                    <tr>
                        <td>{{usercod}}</td>
                        <td>{{useremail}}</td>
                        <td>{{username}}</td>
                        <td>
                            {{if userRoles}}
                                {{foreach roles}}
                                    <span class="badge bg-warning text-dark me-1">{{rolesdsc}}</span>
                                {{endfor roles}}
                            {{else}}
                                <span class="text-muted">-</span>
                            {{endif userRoles}}
                        </td>
                        <td>{{userest}}</td>
                        <td>{{usertipo}}</td>
                        <td>
                            <a class="btn btn-sm btn-primary" href="index.php?page=Mantenimientos-Usuario&mode=UPD&id={{usercod}}">Editar</a>
                            <a class="btn btn-sm btn-danger" href="index.php?page=Mantenimientos-Usuario&mode=DEL&id={{usercod}}">Eliminar</a>
                            <a class="btn btn-sm btn-outline-secondary" href="index.php?page=Mantenimientos-Usuario&mode=DSP&id={{usercod}}">Ver</a>
                        </td>
                    </tr>
                    {{endfor usuarios}}
                </tbody>
            </table>
        </div>
        <div class="card-footer text-end">
            Registros: {{total}}
        </div>
    </div>
</section>