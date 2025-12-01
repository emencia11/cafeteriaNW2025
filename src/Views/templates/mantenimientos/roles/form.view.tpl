<section class="container py-4">
    <div class="card">
        <div class="card-header">
            <h3 class="card-title">{{modeDsc}}</h3>
        </div>
        <div class="card-body">

            {{if hasErrores}}
                <div class="alert alert-danger">
                    <ul class="mb-0">
                    {{foreach errores}}
                        <li>{{this}}</li>
                    {{endfor errores}}
                    </ul>
                </div>
            {{endif hasErrores}}

            <form action="index.php?page=Mantenimientos-Rol&mode={{mode}}&id={{rolescod}}" method="POST">
                <input type="hidden" name="vlt" value="{{token}}" />
                <div class="mb-3">
                    <label for="rolescod" class="form-label">Código</label>
                    <input class="form-control" type="text" name="rolescod" id="rolescod" value="{{rolescod}}" {{idReadonly}} />
                </div>

                <div class="mb-3">
                    <label for="rolesdsc" class="form-label">Descripción</label>
                    <input class="form-control" type="text" name="rolesdsc" id="rolesdsc" value="{{rolesdsc}}" {{readonly}} />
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
                        <input class="form-control" type="text" name="rolesest" id="rolesest" value="{{rolesest}}" {{readonly}} />
                    {{endif readonly}}
                </div>

                <!-- Asignación de funciones al rol -->
                <div class="mb-3">
                    <label class="form-label">Funciones</label>
                    <div class="row">
                        {{foreach funciones}}
                            <div class="col-12 col-md-6">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="fncods[]" id="fn_{{fncod}}" value="{{fncod}}" {{checked}} {{readonly}} />
                                    <label class="form-check-label" for="fn_{{fncod}}">{{fndsc}} ({{fncod}})</label>
                                </div>
                            </div>
                        {{endfor funciones}}
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <a class="btn btn-secondary" id="btnCancelar">Cancelar</a>
                    {{ifnot isDisplay}}
                        <button class="btn btn-primary" id="btnConfirmar" type="submit">Confirmar</button>
                    {{endifnot isDisplay}}
                </div>
            </form>
        </div>
    </div>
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