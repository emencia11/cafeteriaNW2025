<section class="d-flex align-items-center justify-content-center" style="min-height:70vh;">
  <div class="card shadow-sm w-100" style="max-width:420px;">
    <div class="card-body">
      <h3 class="card-title mb-3 text-center">Iniciar Sesión</h3>

      {{if generalError}}
        <div class="alert alert-danger" role="alert">{{generalError}}</div>
      {{endif generalError}}

      <form id="frmLogin" method="post" action="index.php?page=Sec_Login{{if redirto}}&redirto={{redirto}}{{endif redirto}}" novalidate>
        <div class="mb-3">
          <label for="txtUser" class="form-label">Usuario</label>
          <input type="text" class="form-control {{if errorUser}}is-invalid{{endif errorUser}}" id="txtUser" name="txtUser" value="{{txtUser}}" required autocomplete="username">
          {{if errorUser}}<div class="invalid-feedback">{{errorUser}}</div>{{endif errorUser}}
        </div>

        <div class="mb-3">
          <label for="txtPswd" class="form-label">Contraseña</label>
          <input type="password" class="form-control {{if errorPswd}}is-invalid{{endif errorPswd}}" id="txtPswd" name="txtPswd" value="{{txtPswd}}" required>
          {{if errorPswd}}<div class="invalid-feedback">{{errorPswd}}</div>{{endif errorPswd}}
        </div>

        <div class="mb-3 form-check">
          <input type="checkbox" class="form-check-input" id="chkRemember" name="chkRemember">
          <label class="form-check-label" for="chkRemember">Recordarme</label>
        </div>

        <div class="d-grid">
          <button id="btnLogin" class="btn btn-primary" type="submit">Iniciar Sesión</button>
        </div>
      </form>

      <div class="mt-3 text-center small text-muted">
        <a href="index.php?page=Sec_Register">Crear cuenta</a>
      </div>
    </div>
  </div>
</section>

<script>
(function(){
  'use strict'
  const form = document.getElementById('frmLogin');
  form.addEventListener('submit', function(event){
    if (!form.checkValidity()) {
      event.preventDefault();
      event.stopPropagation();
      form.classList.add('was-validated');
      return false;
    }
  }, false);
})();
</script>
