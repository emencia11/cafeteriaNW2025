<section class="container">
    <section class="depth-2">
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
        <div>
            <label for="usercod">Código</label>
            <input type="text" name="usercod" id="usercod" value="{{usercod}}" {{idReadonly}} />
            <input type="hidden" name="vlt" value="{{token}}" />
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
            <input type="datetime-local" name="userfching" id="userfching" value="{{userfching}}" {{readonly}} />
        </div>
        <div>
            <label for="userpswdest">Estado de Contraseña</label>
            <input type="text" name="userpswdest" id="userpswdest" value="{{userpswdest}}" {{readonly}} />
        </div>
        <div>
            <label for="userpswdexp">Expira Contraseña</label>
            <input type="datetime-local" name="userpswdexp" id="userpswdexp" value="{{userpswdexp}}" {{readonly}} />
        </div>
        <div>
            <label for="userest">Estado del Usuario</label>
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
            <label for="useractcod">Código de Activación</label>
            <input type="text" name="useractcod" id="useractcod" value="{{useractcod}}" {{readonly}} />
        </div>
        <div>
            <label for="userpswdchg">Código de Cambio de Contraseña</label>
            <input type="text" name="userpswdchg" id="userpswdchg" value="{{userpswdchg}}" {{readonly}} />
        </div>
        <div>
            <label for="usertipo">Tipo de Usuario</label>
            {{ifnot readonly}}
                <select name="usertipo" id="usertipo">
                    <option value="NOR" {{selectedNOR}}>Normal</option>
                    <option value="CON" {{selectedCON}}>Consultor</option>
                    <option value="CLI" {{selectedCLI}}>Cliente</option>
                </select>
            {{endifnot readonly}}
            {{if readonly}}
                <input type="text" name="usertipo" id="usertipo" value="{{usertipo}}" {{readonly}} />
            {{endif readonly}}
        </div>
        <div>
            <button id="btnCancelar">Cancelar</button>
            {{ifnot isDisplay}}
                <button id="btnConfirmar" type="submit">Confirmar</button>
            {{endifnot isDisplay}}
        </div>
    </form>
</section>

<script>
    document.addEventListener("DOMContentLoaded", () => {
        document.getElementById("btnCancelar").addEventListener("click", (e) => {
            e.preventDefault();
            e.stopPropagation();
            window.location.assign("index.php?page=Mantenimientos-Usuarios");
        });
    });
</script>