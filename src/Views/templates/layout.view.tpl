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
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" crossorigin="anonymous">
    {{foreach SiteLinks}}
      <link rel="stylesheet" href="{{~BASE_DIR}}/{{this}}" />
    {{endfor SiteLinks}}
    {{foreach BeginScripts}}
      <script src="{{~BASE_DIR}}/{{this}}"></script>
    {{endfor BeginScripts}}
  </head>
  <body class="bg-light text-dark d-flex flex-column min-vh-100">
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
          {{if login}}
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item"><a class="nav-link" href="index.php?page={{PUBLIC_DEFAULT_CONTROLLER}}">Inicio</a></li>
            {{foreach PUBLIC_NAVIGATION}}
              <li class="nav-item"><a class="nav-link" href="{{nav_url}}">{{nav_label}}</a></li>
            {{endfor PUBLIC_NAVIGATION}}
          </ul>
          {{endif login}}
          <ul class="navbar-nav ms-auto">
            {{if login}}
              <li class="nav-item d-flex align-items-center me-2"><span class="text-muted">{{userName}}</span></li>
              <li class="nav-item"><a class="nav-link" href="index.php?page=Sec_Logout"><i class="fas fa-sign-out-alt"></i>&nbsp;Salir</a></li>
            {{endif login}}
            {{ifnot login}}
              <li class="nav-item"><a class="nav-link" href="index.php?page=Sec_Login">Ingresar</a></li>
            {{endifnot login}}
          </ul>
        </div>
      </div>
    </nav>

    <main class="container my-4">
      {{{page_content}}}
    </main>

    <!-- Botón flotante FAQ -->
    <a href="index.php?page=Faq" class="faq-float-btn" title="Preguntas Frecuentes">
      <i class="fas fa-comments"></i>
    </a>

    <style>
    .faq-float-btn {
      position: fixed;
      bottom: 30px;
      right: 30px;
      width: 60px;
      height: 60px;
      background: linear-gradient(135deg, #6f4e37 0%, #8B4513 100%);
      color: white;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      box-shadow: 0 4px 15px rgba(111, 78, 55, 0.4);
      transition: all 0.3s ease;
      z-index: 1000;
      text-decoration: none;
    }
    .faq-float-btn:hover {
      transform: scale(1.1) translateY(-5px);
      box-shadow: 0 8px 25px rgba(111, 78, 55, 0.6);
      color: white;
    }
    .faq-float-btn i {
      animation: pulse 2s infinite;
    }
    @keyframes pulse {
      0%, 100% { transform: scale(1); }
      50% { transform: scale(1.1); }
    }
    </style>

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
