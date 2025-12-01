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
                <input type="hidden" name="vlt" value="{{token}}" />
                <div class="row g-3">
                    <div class="col-md-2">
                        <label for="usercod" class="form-label">Código</label>
                        <input class="form-control" type="text" name="usercod" id="usercod" value="{{usercod}}" {{idReadonly}} />
                    </div>
                    <div class="col-md-5">
                        <label for="useremail" class="form-label">Correo Electrónico</label>
                        <input class="form-control" type="email" name="useremail" id="useremail" value="{{useremail}}" {{readonly}} />
                    </div>
                    <div class="col-md-5">
                        <label for="username" class="form-label">Nombre de Usuario</label>
                        <input class="form-control" type="text" name="username" id="username" value="{{username}}" {{readonly}} />
                    </div>

                    <div class="col-md-4">
                        <label for="userpswd" class="form-label">Contraseña</label>
                        <div class="input-group">
                            <input class="form-control" type="password" name="userpswd" id="userpswd" placeholder="Ingrese contraseña" value="{{userpswd}}" {{readonly}} />
                            <button class="btn btn-outline-secondary" type="button" id="togglePwd">Mostrar</button>
                        </div>
                        <div class="form-text">La contraseña debe tener al menos 8 caracteres.</div>
                    </div>
                    <div class="col-md-4">
                        <label for="userfching" class="form-label">Fecha de Ingreso</label>
                        <input class="form-control" type="datetime-local" name="userfching" id="userfching" value="{{userfching}}" {{readonly}} />
                    </div>
                    <div class="col-md-4">
                        <label for="userest" class="form-label">Estado del Usuario</label>
                        {{ifnot readonly}}
                            <select class="form-select" name="userest" id="userest">
                                <option value="ACT" {{selectedACT}}>Activo</option>
                                <option value="INA" {{selectedINA}}>Inactivo</option>
                                <option value="BLQ" {{selectedBLQ}}>Bloqueado</option>
                            </select>
                        {{endifnot readonly}}
                        {{if readonly}}
                            <input class="form-control" type="text" name="userest" id="userest" value="{{userest}}" {{readonly}} />
                        {{endif readonly}}
                    </div>

                    <div class="col-12">
                        <label class="form-label">Roles</label>
                        <div class="row">
                            {{foreach roles}}
                                <div class="col-12 col-md-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="roles[]" id="role_{{rolescod}}" value="{{rolescod}}" {{checked}} {{readonly}} />
                                            <label class="form-check-label" for="role_{{rolescod}}">{{rolesdsc}} ({{rolescod}})</label>
                                        </div>
                                </div>
                            {{endfor roles}}
                        </div>
                    </div>

                    <div class="col-12 d-flex gap-2">
                        <a class="btn btn-secondary" id="btnCancelar">Cancelar</a>
                        {{ifnot isDisplay}}
                            <button class="btn btn-primary" id="btnConfirmar" type="submit">Confirmar</button>
                        {{endifnot isDisplay}}
                    </div>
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
        const toggle = document.getElementById('togglePwd');
        if (toggle) {
            toggle.addEventListener('click', () => {
                const pwd = document.getElementById('userpswd');
                if (pwd.type === 'password') {
                    pwd.type = 'text';
                    toggle.textContent = 'Ocultar';
                } else {
                    pwd.type = 'password';
                    toggle.textContent = 'Mostrar';
                }
            });
        }
    });
</script>