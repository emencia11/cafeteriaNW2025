// Global UI helpers for Proyecto Cafetería
document.addEventListener('DOMContentLoaded', function () {
  // Confirm on delete links: any link with data-confirm attribute
  document.querySelectorAll('a[data-confirm="true"]').forEach(function (el) {
    el.addEventListener('click', function (e) {
      var entity = el.getAttribute('data-entity') || 'el registro';
      var ok = confirm('¿Confirma que desea eliminar ' + entity + '? Esta acción no se puede deshacer.');
      if (!ok) {
        e.preventDefault();
      }
    });
  });

  // Simple client-side validation for forms with .form-section
  document.querySelectorAll('form.form-section').forEach(function (form) {
    form.addEventListener('submit', function (e) {
      // clear previous alerts
      var existing = form.querySelector('.form-validation-alert');
      if (existing) existing.remove();

      var errors = [];
      // required fields
      form.querySelectorAll('[name][required]').forEach(function (inp) {
        if (!inp.value || inp.value.trim() === '') {
          var label = inp.getAttribute('aria-label') || inp.name || 'Campo';
          errors.push(label + ' es obligatorio.');
        }
      });

      // email validation
      var email = form.querySelector('input[type="email"]');
      if (email && email.value.trim() !== '') {
        var re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!re.test(email.value)) {
          errors.push('Correo electrónico inválido.');
        }
      }

      if (errors.length > 0) {
        e.preventDefault();
        var alert = document.createElement('div');
        alert.className = 'alert alert-danger form-validation-alert';
        alert.innerHTML = '<ul class="mb-0">' + errors.map(function (it) { return '<li>' + it + '</li>'; }).join('') + '</ul>';
        form.insertBefore(alert, form.firstChild);
        window.scrollTo({ top: form.getBoundingClientRect().top + window.scrollY - 80, behavior: 'smooth' });
      }
    });
  });

  // Enhance cancel buttons: any element with id btnCancelar
  document.querySelectorAll('#btnCancelar').forEach(function (btn) {
    btn.addEventListener('click', function (e) {
      e.preventDefault();
      var back = btn.getAttribute('data-back') || document.referrer || 'index.php';
      window.location.assign(back);
    });
  });
});
