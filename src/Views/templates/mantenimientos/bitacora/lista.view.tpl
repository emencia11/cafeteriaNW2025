<h2>Bitácora de Transacciones</h2>

<table class="table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Usuario</th>
            <th>Acción</th>
            <th>Descripción</th>
            <th>Fecha</th>
        </tr>
    </thead>
    <tbody>
        {{foreach items}}
        <tr>
            <td>{{id}}</td>
            <td>{{usuarioNombre}}</td>
            <td>{{accion}}</td>
            <td>{{descripcion}}</td>
            <td>{{fecha}}</td>
        </tr>
        {{endfor items}}
    </tbody>
</table>
