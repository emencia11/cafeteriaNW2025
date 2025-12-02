<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{SITE_TITLE}}</title>
  <link rel="preconnect" href="https://fonts.gstatic.com">
  <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
  <!-- Bootstrap CSS (CDN) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+AMvyTG2xVbYl5nI2w1F0QKfQ2h5u" crossorigin="anonymous">
  <!-- Theme overrides to complement Bootstrap -->
  <link rel="stylesheet" href="{{BASE_DIR}}/public/css/bootstrap-theme.css" />
  <!-- Existing app styles (kept for compatibility) -->
  <link rel="stylesheet" href="{{BASE_DIR}}/public/css/appstyle.css" />
  <script src="https://kit.fontawesome.com/{{FONT_AWESOME_KIT}}.js" crossorigin="anonymous"></script>
  <!-- Bootstrap JS bundle (CDN) loaded at end of body for performance -->
  {{foreach SiteLinks}}
    <link rel="stylesheet" href="{{~BASE_DIR}}/{{this}}" />
  {{endfor SiteLinks}}
  {{foreach BeginScripts}}
    <script src="{{~BASE_DIR}}/{{this}}"></script>
  {{endfor BeginScripts}}
<!doctype html>
<html lang="es">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{SITE_TITLE}}</title>
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="{{BASE_DIR}}/public/css/bootstrap-theme.css" />
    <link rel="stylesheet" href="{{BASE_DIR}}/public/css/appstyle.css" />
    <script src="https://kit.fontawesome.com/{{FONT_AWESOME_KIT}}.js" crossorigin="anonymous"></script>
    {{foreach SiteLinks}}
      <link rel="stylesheet" href="{{~BASE_DIR}}/{{this}}" />
    {{endfor SiteLinks}}
    {{foreach BeginScripts}}
      <script src="{{~BASE_DIR}}/{{this}}"></script>
    {{endfor BeginScripts}}
  </head>
  <body class="bg-light text-dark">
    <!-- Main navigation -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom shadow-sm">
      <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.php?page={{PUBLIC_DEFAULT_CONTROLLER}}">
          <img src="{{BASE_DIR}}/public/imgs/hero/logo.png" alt="Logo" style="height:36px;margin-right:.5rem;object-fit:contain" onerror="this.style.display='none'"/>
          <span class="fw-bold">{{SITE_TITLE}}</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar" aria-controls="mainNavbar" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNavbar">
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item"><a class="nav-link" href="index.php?page={{PUBLIC_DEFAULT_CONTROLLER}}">Inicio</a></li>
            <li class="nav-item"><a class="nav-link" href="index.php?page=Mantenimientos-Roles">Roles</a></li>
            <li class="nav-item"><a class="nav-link" href="index.php?page=Mantenimientos-Usuarios">Usuarios</a></li>
            <li class="nav-item"><a class="nav-link" href="index.php?page=Mantenimientos-Funciones">Funciones</a></li>
          </ul>
          <ul class="navbar-nav ms-auto">
            {{with login}}
              <li class="nav-item d-flex align-items-center me-2"><span class="text-muted">{{userName}}</span></li>
              <li class="nav-item"><a class="nav-link" href="index.php?page=sec_logout"><i class="fas fa-sign-out-alt"></i>&nbsp;Salir</a></li>
            {{else}}
              <li class="nav-item"><a class="nav-link" href="index.php?page=Sec_Login">Ingresar</a></li>
            {{endwith login}}
          </ul>
        </div>
      </div>
    </nav>

    <main class="container my-4">
      {{{page_content}}}
    </main>

    <footer class="bg-white border-top py-3 mt-auto">
      <div class="container text-center text-muted small">&copy; {{~CURRENT_YEAR}} {{SITE_TITLE}} — Todos los derechos reservados</div>
    </footer>

    {{foreach EndScripts}}
      <script src="{{~BASE_DIR}}/{{this}}"></script>
    {{endfor EndScripts}}
    <script src="{{BASE_DIR}}/public/js/app.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
  </body>
</html>
