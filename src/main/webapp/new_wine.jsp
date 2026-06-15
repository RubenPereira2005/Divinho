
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

<link
	href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">
</head>

<body>
	<!-- Header -->
	<%@ include file="header_admin.jsp"%>

	<!-- Breadcrumb -->
	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Novo Vinho</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="admin.jsp">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Vinhos</li>
				</ul>
			</div>
		</div>
	</section>

	<!-- Formulário de Vinho -->
	<section class="w3l-contact-7 pt-5" id="contact">
		<div class="contacts-9 pt-lg-5 pt-md-4">
			<div class="container">
				<div class="top-map">
					<div class="row map-content-9 d-flex justify-content-center">
						<div class="col-lg-8">
							<p class="mb-4">Preenche os dados para adicionar um novo
								vinho.</p>
							<form method="post" action="save_wine.jsp" enctype="multipart/form-data">
  <div class="form-grid vertical">
    <label for="nome_vinho"><strong>Nome do Vinho:</strong></label>
    <input type="text" name="nome_vinho" id="nome_vinho" required>

    <label for="tipo_vinho"><strong>Tipo:</strong></label>
    <input type="text" name="tipo_vinho" id="tipo_vinho" required>

    <label for="teor_alcoolico"><strong>Teor Alcoólico (%):</strong></label>
    <input type="number" step="0.1" name="teor_alcoolico" id="teor_alcoolico" required>

    <label for="volume_ml"><strong>Volume (ml):</strong></label>
    <input type="number" name="volume_ml" id="volume_ml" required>

    <label for="pais_origem"><strong>País de Origem:</strong></label>
    <input type="text" name="pais_origem" id="pais_origem" required>

    <label for="regiao_vinho"><strong>Região:</strong></label>
    <input type="text" name="regiao_vinho" id="regiao_vinho" required>

    <label for="ano_colheita"><strong>Ano da Colheita:</strong></label>
    <input type="number" name="ano_colheita" id="ano_colheita" min="1900" max="2100" required>

    <label for="preco_custo"><strong>Preço de Custo (€):</strong></label>
    <input type="number" step="0.01" name="preco_custo" id="preco_custo" required>

    <label for="preco_venda"><strong>Preço de Venda (€):</strong></label>
    <input type="number" step="0.01" name="preco_venda" id="preco_venda" required>

    <label for="stock"><strong>Stock (unidades):</strong></label>
    <input type="number" name="stock" id="stock" min="0" required>

    <label for="descricao"><strong>Descrição:</strong></label>
    <textarea name="descricao" id="descricao" rows="4"></textarea>

    <label for="imagem"><strong>Imagem:</strong></label>
    <input type="file" name="imagem" id="imagem" accept="image/*">
  </div>

  <button type="submit" class="btn btn-primary btn-style mt-3">Adicionar Vinho</button>
</form>


						</div>
					</div>
				</div>
			</div>
			<br>
			<br>
		</div>
	</section>

	<!-- Footer -->
	<%@ include file="footer.jsp"%>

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
