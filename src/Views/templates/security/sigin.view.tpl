<section class="d-flex align-items-center justify-content-center" style="min-height:70vh;">
  <div class="card shadow-sm w-100" style="max-width:420px;">
    <div class="card-body">
      <h3 class="card-title mb-3 text-center">Crear Cuenta</h3>

      {{if generalError}}
        <div class="alert alert-danger" role="alert">{{generalError}}</div>
      {{endif generalError}}

      <form id="frmRegister" method="post" action="index.php?page=Sec_Register" novalidate>
        <div class="mb-3">
          <label for="txtEmail" class="form-label">Correo Electrónico</label>
          <input type="email" class="form-control {{if errorEmail}}is-invalid{{endif errorEmail}}" id="txtEmail" name="txtEmail" value="{{txtEmail}}" required>
          {{if errorEmail}}<div class="invalid-feedback">{{errorEmail}}</div>{{endif errorEmail}}
        </div>

        <div class="mb-3">
          <label for="txtName" class="form-label">Nombre de Usuario</label>
          <input type="text" class="form-control {{if errorName}}is-invalid{{endif errorName}}" id="txtName" name="txtName" value="{{txtName}}" required>
          {{if errorName}}<div class="invalid-feedback">{{errorName}}</div>{{endif errorName}}
        </div>

        <div class="mb-3">
          <label for="txtPswd" class="form-label">Contraseña</label>
          <input type="password" class="form-control {{if errorPswd}}is-invalid{{endif errorPswd}}" id="txtPswd" name="txtPswd" value="{{txtPswd}}" required>
          {{if errorPswd}}<div class="invalid-feedback">{{errorPswd}}</div>{{endif errorPswd}}
          <div class="form-text">Mínimo 8 caracteres, 1 mayúscula, 1 número y 1 símbolo especial.</div>
        </div>

        <div class="d-grid">
          <button id="btnRegister" class="btn btn-primary" type="submit">Crear Cuenta</button>
        </div>
      </form>

      <div class="mt-3 text-center small text-muted">
        <a href="index.php?page=Sec_Login">¿Ya tienes cuenta? Inicia sesión</a>
      </div>
    </div>
  </div>
</section>

<script>
// Simple client-side validation to improve UX
(function(){
  'use strict'
  const form = document.getElementById('frmRegister');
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
