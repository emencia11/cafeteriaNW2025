<style>
.fade-in {
  animation: fadeIn 1s ease-in;
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}
.hover-zoom {
  overflow: hidden;
  border-radius: 0.5rem;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.hover-zoom:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 25px rgba(111, 78, 55, 0.3) !important;
}
.hover-zoom img {
  transition: transform 0.5s ease;
}
.hover-zoom:hover img {
  transform: scale(1.1);
}
</style>

<div class="text-center mb-4 fade-in">
  <h1 class="display-3 fw-bold mb-2" style="color: #6f4e37;">Café del Pueblo</h1>
  <p class="lead text-muted">Santa Lucía, Honduras</p>
</div>

<div class="row g-3">
  <div class="col-md-6 hover-zoom">
    <img src="{{BASE_DIR}}public/imgs/hero/imagen1.jpg" class="img-fluid rounded shadow" alt="Café" style="width: 100%; height: 450px; object-fit: cover;">
  </div>
  <div class="col-md-6 hover-zoom">
    <img src="{{BASE_DIR}}public/imgs/hero/semitaConPan.jpg" class="img-fluid rounded shadow" alt="Especialidades" style="width: 100%; height: 450px; object-fit: cover;">
  </div>
</div>