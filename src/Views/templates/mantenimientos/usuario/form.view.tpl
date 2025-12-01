<section class="py-4 px-4 depth-2">
    <h2>{{modeDsc}}</h2>
</section>

{{if hasErrores}}
    <ul class="error">
    {{foreach errores}}
        <li>{{this}}</li>
    {{endfor errores}}
    </ul>
{{endif hasErrores}}

<form action="index.php?page=Mantenimientos-Usuario&mode={{mode}}&id={{usercod}}" method="POST">
    <input type="hidden" name="vlt" value="{{token}}" />
    <section class="WWForm">
        <div>
            <label for="usercod">Código</label>
            <input type="text" name="usercod" id="usercod" value="{{usercod}}" {{idReadonly}} />
        </div>
        <div>
            <label for="useremail">Correo Electrónico</label>
            <input type="email" name="useremail" id="useremail" value="{{useremail}}" {{readonly}} />
        </div>
        <div>
            <label for="username">Nombre de Usuario</label>
            <input type="text" name="username" id="username" value="{{username}}" {{readonly}} />
        </div>
        <div>
            <label for="userpswd">Contraseña</label>
            <input type="password" name="userpswd" id="userpswd" value="{{userpswd}}" {{readonly}} />
        </div>
        <div>
            <label for="userfching">Fecha de Ingreso</label>
            {{ifnot readonly}}
                <input type="datetime-local" name="userfching" id="userfching" value="{{userfching}}" />
            {{endifnot readonly}}
            {{if readonly}}
                <input type="text" name="userfching" id="userfching" value="{{userfching}}" {{readonly}} />
            {{endif readonly}}
        </div>
        <div>
            <label for="userest">Estado</label>
            {{ifnot readonly}}
                <select name="userest" id="userest">
                    <option value="ACT" {{selectedACT}}>Activo</option>
                    <option value="INA" {{selectedINA}}>Inactivo</option>
                    <option value="BLQ" {{selectedBLQ}}>Bloqueado</option>
                </select>
            {{endifnot readonly}}
            {{if readonly}}
                <input type="text" name="userest" id="userest" value="{{userest}}" {{readonly}} />
            {{endif readonly}}
        </div>

        <div>
            <label>Roles</label>
            <div>
                {{foreach roles}}
                    <div>
                        <input type="checkbox" name="roles[]" id="role_{{rolescod}}" value="{{rolescod}}" {{checked}} {{readonly}} />
                        <label for="role_{{rolescod}}">{{rolesdsc}} ({{rolescod}})</label>
                    </div>
                {{endfor roles}}
            </div>
        </div>

        <div>
            <a id="btnCancelar">Cancelar</a>
            {{ifnot isDisplay}}
                <button id="btnConfirmar" type="submit">Confirmar</button>
            {{endifnot isDisplay}}
        </div>
    </section>
</form>

<script>
    document.addEventListener("DOMContentLoaded", () => {
        const btn = document.getElementById("btnCancelar");
        if (btn) {
            btn.addEventListener("click", (e) => {
                e.preventDefault();
                e.stopPropagation();
                window.location.assign("index.php?page=Mantenimientos-Usuarios");
            });
        }
    });
</script>