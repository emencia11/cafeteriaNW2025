<div class="text-center mb-5">
  <h1 class="fw-bold mb-2 faq-title">
    <i class="fas fa-question-circle me-2"></i>Preguntas Frecuentes
  </h1>
  <p class="text-muted">Todo lo que necesitas saber sobre Café del Pueblo</p>
</div>

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8">
      {{foreach faqs}}
      <div class="faq-simple-item">
        <h5><i class="fas fa-circle" style="font-size: 0.4rem; color: #6f4e37; margin-right: 0.5rem;"></i>{{pregunta}}</h5>
        <p>{{respuesta}}</p>
      </div>
      {{endfor faqs}}

      <div class="text-center mt-5 p-4 rounded faq-contact-box">
        <h5 class="mb-3 faq-contact-title">¿Necesitas más información?</h5>
        <p class="text-muted mb-3">Síguenos en redes sociales</p>
        <a href="https://www.facebook.com/CafedelPuebloHn" target="_blank" class="btn btn-faq btn-sm me-2">
          <i class="fab fa-facebook-f me-1"></i>Facebook
        </a>
        <a href="https://www.instagram.com/cafedelpueblohn" target="_blank" class="btn btn-faq btn-sm me-2">
          <i class="fab fa-instagram me-1"></i>Instagram
        </a>
        <a href="index.php" class="btn btn-outline-secondary btn-sm">
          <i class="fas fa-home me-1"></i>Inicio
        </a>
      </div>
    </div>
  </div>
</div>
