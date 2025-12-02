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

        <form class="form-section" action="index.php?page=Mantenimientos-Funcion&mode={{mode}}&id={{fncod}}" method="POST">
            <input type="hidden" name="vlt" value="{{token}}" />
            <div class="row g-3">
                <div class="col-md-4">
                    <label for="fncod" class="form-label">Código</label>
                    <input type="text" class="form-control" name="fncod" id="fncod" value="{{fncod}}" {{idReadonly}} />
                </div>
                <div class="col-md-8">
                    <label for="fndsc" class="form-label">Descripción</label>
                    <input type="text" class="form-control" name="fndsc" id="fndsc" value="{{fndsc}}" {{readonly}} />
                </div>

                <div class="col-md-4">
                    <label for="fnest" class="form-label">Estado</label>
                    {{ifnot readonly}}
                        <select class="form-select" name="fnest" id="fnest">
                            <option value="ACT" {{selectedACT}}>Activo</option>
                            <option value="INA" {{selectedINA}}>Inactivo</option>
                            <option value="BLQ" {{selectedBLQ}}>Bloqueado</option>
                        </select>
                    {{endifnot readonly}}
                    {{if readonly}}
                        <input type="text" class="form-control" name="fnest" id="fnest" value="{{fnest}}" {{readonly}} />
                    {{endif readonly}}
                </div>

                <div class="col-md-8">
                    <label for="fntyp" class="form-label">Tipo</label>
                    <input type="text" class="form-control" name="fntyp" id="fntyp" value="{{fntyp}}" {{readonly}} />
                </div>

                <div class="col-12 form-actions">
                    <button id="btnCancelar" class="btn btn-secondary">Cancelar</button>
                    {{ifnot isDisplay}}
                        <button id="btnConfirmar" type="submit" class="btn btn-primary">Confirmar</button>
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
            window.location.assign("index.php?page=Mantenimientos-Funciones");
        });
    });
</script>