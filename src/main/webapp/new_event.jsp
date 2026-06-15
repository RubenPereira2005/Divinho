<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="pt">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Divinho</title>

  <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/style-starter.css">
</head>

<body>
  <!-- Header -->
  <%@ include file="header_admin.jsp"%>

  <!-- Breadcrumb -->
  <section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
      <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
        <h2 class="title">Novo Evento</h2>
        <ul class="breadcrumbs-custom-path mt-2">
          <li><a href="admin.jsp">Home</a></li>
          <li class="mx-2">/</li>
          <li class="active">Eventos</li>
        </ul>
      </div>
    </div>
  </section>

  <!-- Formulário de Evento -->
  <section class="w3l-contact-7 pt-5" id="contact">
    <div class="contacts-9 pt-lg-5 pt-md-4">
      <div class="container">
        <div class="top-map">
          <div class="row map-content-9 d-flex justify-content-center">
            <div class="col-lg-8">
              <p class="mb-4">Preenche os dados para adicionar um novo evento.</p>
              <form method="post" action="save_event.jsp" enctype="multipart/form-data">
                <div class="form-grid vertical">
                  <label for="nome_ev"><strong>Nome:</strong></label>
                  <input type="text" name="nome_ev" id="nome_ev" required>

                  <label for="data_ev"><strong>Data e Hora:</strong></label>
                  <input type="datetime-local" name="data_ev" id="data_ev" required>

                  <label for="local_ev"><strong>Local:</strong></label>
                  <input type="text" name="local_ev" id="local_ev" required>

                  <label for="descricao_ev"><strong>Descrição:</strong></label>
                  <textarea name="descricao_ev" id="descricao_ev" rows="4"></textarea>

                  <label for="imagem_ev"><strong>Imagem:</strong></label>
                  <input type="file" name="imagem_ev" id="imagem_ev" accept="image/*">
                </div>
                <button type="submit" class="btn btn-primary btn-style mt-3">Adicionar Evento</button>
              </form>
            </div>
          </div>
        </div>
      </div>
      <br><br>
    </div>
  </section>

  <!-- Footer -->
  <section class="w3l-footer-29-main">
    <div class="footer-29 py-5">
      <div class="container py-lg-4">
        <div class="row footer-top-29">
          <div class="col-lg-4 col-md-6 col-sm-7 footer-list-29 footer-1 pr-lg-5">
            <div class="footer-logo mb-4">
              <a class="navbar-brand" href="admin.jsp">Divinho</a>
            </div>
            <p>Na Divinho, cada garrafa conta uma história...</p>
            <div class="main-social-footer-29 mt-4">
              <a href="#facebook" class="facebook"><span class="fa fa-facebook"></span></a>
              <a href="#twitter" class="twitter"><span class="fa fa-twitter"></span></a>
              <a href="#instagram" class="instagram"><span class="fa fa-instagram"></span></a>
              <a href="#linkedin" class="linkedin"><span class="fa fa-linkedin"></span></a>
            </div>
          </div>
          <div class="col-lg-2 col-md-6 col-sm-5 col-6 footer-list-29 footer-2 mt-sm-0 mt-5">
            <h6 class="footer-title-29">Páginas</h6>
            <ul>
              <li><a href="cellar.jsp">Adega</a></li>
              <li><a href="calendar.jsp">Eventos</a></li>
              <li><a href="insert_event.jsp">Novo Evento</a></li>
            </ul>
          </div>
          <div class="col-lg-4 col-md-6 col-sm-7 footer-list-29 footer-4 mt-lg-0 mt-5">
            <h6 class="footer-title-29">Informações</h6>
            <div class="post1">
              <a href="contact.jsp" class="post-title">Endereço:</a>
              <p>Rua das Vinhas, 123 Moreira - Maia</p>
            </div>
            <div class="post1 mt-4">
              <a href="contact.jsp" class="post-title">Contacto:</a>
              <p>+351 937155793</p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Copyright -->
    <section class="w3l-copyright text-center">
      <div class="container">
        <p class="copy-footer-29">© 2024 Divinho.</p>
      </div>
      <button onclick="topFunction()" id="movetop" title="Ir para o topo">&#10548;</button>
    </section>
  </section>

  <!-- Scripts -->
  <script src="assets/js/jquery-3.3.1.min.js"></script>
  <script src="assets/js/theme-change.js"></script>
  <script src="assets/js/circles.js"></script>
  <script src="assets/js/owl.carousel.js"></script>
  <script src="assets/js/bootstrap.min.js"></script>

  <script>
    // Owl Carousel
    $(document).ready(function () {
      $("#owl-demo1").owlCarousel({
        loop: true,
        nav: false,
        margin: 50,
        responsive: {
          0: { items: 1 },
          992: { items: 2 }
        }
      });
    });

    // Accordion
    const items = document.querySelectorAll(".accordion button");
    function toggleAccordion() {
      const itemToggle = this.getAttribute('aria-expanded');
      items.forEach(i => i.setAttribute('aria-expanded', 'false'));
      if (itemToggle === 'false') {
        this.setAttribute('aria-expanded', 'true');
      }
    }
    items.forEach(item => item.addEventListener('click', toggleAccordion));

    // Scroll navigation
    $(window).on("scroll", function () {
      if ($(window).scrollTop() >= 80) {
        $("#site-header").addClass("nav-fixed");
      } else {
        $("#site-header").removeClass("nav-fixed");
      }
    });

    $(".navbar-toggler").on("click", function () {
      $("header").toggleClass("active");
      $('body').toggleClass('noscroll');
    });

    $(document).ready(function () {
      if ($(window).width() > 991) $("header").removeClass("active");
      $(window).on("resize", function () {
        if ($(window).width() > 991) $("header").removeClass("active");
      });
    });

    // Move to Top
    window.onscroll = function () { scrollFunction(); };
    function scrollFunction() {
      document.getElementById("movetop").style.display =
        (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) ? "block" : "none";
    }
    function topFunction() {
      document.body.scrollTop = 0;
      document.documentElement.scrollTop = 0;
    }
  </script>
</body>

</html>
