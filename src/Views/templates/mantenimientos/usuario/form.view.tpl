<section class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="m-0">{{modeDsc}}</h2>
    </div>

    {{if hasErrores}}
        <div class="alert alert-danger">
            <ul class="mb-0">
                {{foreach errores}}
                    <li>{{this}}</li>
                {{endfor errores}}
            </ul>
        </div>
    {{endif hasErrores}}

    <form class="form-section" action="index.php?page=Mantenimientos-Usuario&mode={{mode}}&id={{usercod}}" method="POST">
        <input type="hidden" name="vlt" value="{{token}}" />
        <div class="row g-3">
            <div class="col-md-3">
                <label for="usercod" class="form-label">Código</label>
                <input type="text" class="form-control" name="usercod" id="usercod" value="{{usercod}}" {{idReadonly}} />
            </div>
            <div class="col-md-5">
                <label for="useremail" class="form-label">Correo Electrónico</label>
                <input type="email" class="form-control" name="useremail" id="useremail" value="{{useremail}}" {{readonly}} />
            </div>
            <div class="col-md-4">
                <label for="username" class="form-label">Nombre</label>
                <input type="text" class="form-control" name="username" id="username" value="{{username}}" {{readonly}} />
            </div>

            <div class="col-md-4">
                <label for="userpswd" class="form-label">Contraseña</label>
                <input type="password" class="form-control" name="userpswd" id="userpswd" value="" {{readonly}} placeholder="Dejar vacío para mantener" />
                {{if usercod}}
                    <div class="form-text text-muted">Dejar vacío para mantener la contraseña actual.</div>
                {{endif usercod}}
            </div>
            <div class="col-md-4">
                <label for="userfching" class="form-label">Fecha de Ingreso</label>
                {{ifnot readonly}}
                    <input type="datetime-local" class="form-control" name="userfching" id="userfching" value="{{userfching}}" />
                {{endifnot readonly}}
                {{if readonly}}
                    <input type="text" class="form-control" name="userfching" id="userfching" value="{{userfching}}" {{readonly}} />
                {{endif readonly}}
            </div>

            <div class="col-md-4">
                <label for="userest" class="form-label">Estado</label>
                {{ifnot readonly}}
                    <select class="form-select" name="userest" id="userest">
                        <option value="ACT" {{selectedACT}}>Activo</option>
                        <option value="INA" {{selectedINA}}>Inactivo</option>
                        <option value="BLQ" {{selectedBLQ}}>Bloqueado</option>
                    </select>
                {{endifnot readonly}}
                {{if readonly}}
                    <input type="text" class="form-control" name="userest" id="userest" value="{{userest}}" {{readonly}} />
                {{endif readonly}}
            </div>
            <div class="col-md-4">
                <label for="usertipo" class="form-label">Tipo</label>
                {{ifnot readonly}}
                    <select class="form-select" name="usertipo" id="usertipo">
                        {{foreach usertipoOptions}}
                            <option value="{{code}}" {{selected}}>{{label}}</option>
                        {{endfor usertipoOptions}}
                    </select>
                {{endifnot readonly}}
                {{if readonly}}
                    <input type="text" class="form-control" name="usertipo" id="usertipo" value="{{usertipo}}" {{readonly}} />
                {{endif readonly}}
            </div>
            <div class="col-12">
                <label class="form-label">Roles</label>
                <div class="border rounded p-2 bg-light">
                    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-2">
                        {{foreach roles}}
                            <div class="col">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="roles[]" id="role_{{rolescod}}" value="{{rolescod}}" {{checked}} {{readonly}} />
                                    <label class="form-check-label" for="role_{{rolescod}}">{{rolesdsc}} <small class="text-muted">({{rolescod}})</small></label>
                                </div>
                            </div>
                        {{endfor roles}}
                    </div>
                </div>
            </div>

            <div class="col-12 form-actions">
                <a href="index.php?page=Mantenimientos-Usuarios" data-back="index.php?page=Mantenimientos-Usuarios" id="btnCancelar" class="btn btn-secondary">Cancelar</a>
                {{ifnot isDisplay}}
                    <button id="btnConfirmar" type="submit" class="btn btn-primary">Confirmar</button>
                {{endifnot isDisplay}}
            </div>
        </div>
    </form>
</section>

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