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
                <a href="index.php?page=Mantenimientos-Funciones" data-back="index.php?page=Mantenimientos-Funciones" id="btnCancelar" class="btn btn-secondary">Cancelar</a>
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