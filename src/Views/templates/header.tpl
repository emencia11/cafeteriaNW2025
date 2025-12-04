<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Café del Pueblo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
    <div class="container">
      
        <a class="navbar-brand d-flex align-items-center" href="index.php">
            <span class="fs-3 me-2">{$menuData.logo}</span>
            Café del Pueblo
        </a>

       
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMenu" aria-controls="navbarMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

       
        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="index.php?page=sec.home">Inicio</a></li>
                <li class="nav-item"><a class="nav-link" href="index.php?page=sec.about">Sobre Nosotros</a></li>
                <li class="nav-item"><a class="nav-link" href="index.php?page=sec.products">Productos</a></li>
                <li class="nav-item"><a class="nav-link" href="index.php?page=sec.cart">Carrito ({$menuData.cartCount})</a></li>
                <li class="nav-item"><a class="nav-link" href="index.php?page=sec.faq">FAQ</a></li>
                <li class="nav-item"><a class="nav-link btn btn-outline-primary ms-2" href="index.php?page=sec.checkout">Pagar</a></li>
            </ul>
        </div>
    </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
