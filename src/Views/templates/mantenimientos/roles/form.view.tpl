<section class="container">
    <section class="depth-2">
        <h2>{{modeDsc}}</h2>
    </section>

    {{if hasErrores}}
        <div class="alert alert-danger">
            <ul class="mb-0"></ul>
        {{foreach errores}}
            <li>{{this}}</li>
        {{endfor errores}}
            </ul>
        </div>
    {{endif hasErrores}}

        <form class="form-section" action="index.php?page=Mantenimientos-Rol&mode={{mode}}&id={{rolescod}}" method="POST">
            <input type="hidden" name="vlt" value="{{token}}" />
            <div class="mb-3">
                <label for="rolescod" class="form-label">Código</label>
                <input type="text" class="form-control" name="rolescod" id="rolescod" value="{{rolescod}}" {{idReadonly}} />
            </div>

            <div class="mb-3">
                <label for="rolesdsc" class="form-label">Descripción</label>
                <input type="text" class="form-control" name="rolesdsc" id="rolesdsc" value="{{rolesdsc}}" {{readonly}} />
            </div>

            <div class="mb-3">
                <label class="form-label">Funciones asignables</label>
                {{ifnot readonly}}
                    <div class="roles-funciones border rounded p-2 bg-light">
                        {{foreach funciones}}
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" name="funciones[]" id="fn{{fncod}}" value="{{fncod}}" {{checked}} />
                                <label class="form-check-label" for="fn{{fncod}}">{{fndsc}}</label>
                            </div>
                        {{endfor funciones}}
                    </div>
                {{endifnot readonly}}
                {{if readonly}}
                    <div>
                        {{foreach funciones}}
                            {{if checked}}
                                <div class="badge-role">{{fndsc}}</div>
                            {{endif checked}}
                        {{endfor funciones}}
                    </div>
                {{endif readonly}}
            </div>

            <div class="mb-3">
                <label for="rolesest" class="form-label">Estado</label>
                {{ifnot readonly}}
                    <select class="form-select" name="rolesest" id="rolesest">
                        <option value="ACT" {{selectedACT}}>Activo</option>
                        <option value="INA" {{selectedINA}}>Inactivo</option>
                        <option value="BLQ" {{selectedBLQ}}>Bloqueado</option>
                    </select>
                {{endifnot readonly}}
                {{if readonly}}
                    <input type="text" class="form-control" name="rolesest" id="rolesest" value="{{rolesest}}" {{readonly}} />
                {{endif readonly}}
            </div>

            <div class="form-actions">
                <a href="index.php?page=Mantenimientos-Roles" data-back="index.php?page=Mantenimientos-Roles" id="btnCancelar" class="btn btn-secondary">Cancelar</a>
                {{ifnot isDisplay}}
                    <button id="btnConfirmar" type="submit" class="btn btn-primary">Confirmar</button>
                {{endifnot isDisplay}}
            </div>
        </form>
</section>

<script>
    document.addEventListener("DOMContentLoaded", () => {
        document.getElementById("btnCancelar").addEventListener("click", (e) => {
            e.preventDefault();
            e.stopPropagation();
            window.location.assign("index.php?page=Mantenimientos-Roles");
        });
    });
</script>