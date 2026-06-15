
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">

<title>Divinho</title>
<style>
/* Para abrir o dropdown ao passar o rato */
.nav-item.dropdown:hover .dropdown-menu {
    display: block;
    margin-top: 0; /* Remove o espaço extra que Bootstrap normalmente mete */
}
</style>

<link
	href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

	<!--header-->
	<header id="site-header" class="fixed-top">
		<div class="container">
			<nav class="navbar navbar-expand-lg navbar-dark stroke">
				<h1>
					<a class="navbar-brand" href="index.jsp">Divinho</a>
				</h1>

				<button class="navbar-toggler collapsed bg-gradient" type="button"
					data-toggle="collapse" data-target="#navbarTogglerDemo02"
					aria-controls="navbarTogglerDemo02" aria-expanded="false"
					aria-label="Toggle navigation">
					<span class="navbar-toggler-icon fa icon-expand fa-bars"></span> <span
						class="navbar-toggler-icon fa icon-close fa-times"></span>
				</button>

				<div class="collapse navbar-collapse" id="navbarTogglerDemo02">
					<ul class="navbar-nav ml-auto mr-5">
						<li class="nav-item active"><a class="nav-link"
							href="index.jsp">Home <span class="sr-only">(current)</span></a>
						</li>
						<li class="nav-item"><a class="nav-link" href="cellar.jsp">Adega</a>
						</li>
						<li class="nav-item"><a class="nav-link" href="event.jsp">Eventos</a>
						</li>
						<li class="nav-item"><a class="nav-link" href="contact.jsp">Contactos</a>
							<% if (session.getAttribute("cliente_id") != null) { %>

						<li class="nav-item dropdown"><a
							class="nav-link dropdown-toggle" href="#" id="navbarDropdown"
							role="button"> Área Pessoal <span class="fa fa-angle-down"></span>
						</a>
							<div class="dropdown-menu" id="pagesDropdown"
								aria-labelledby="navbarDropdown">
								<a class="dropdown-item" href="profile.jsp">Perfil</a> <a
									class="dropdown-item" href="car.jsp">Carrinho</a> <a
									class="dropdown-item" href="order.jsp">Encomendas</a> <a
									class="dropdown-item" href="logout.jsp">Logout</a>
							</div></li>
						<%
						} else {
						%>
						<li class="nav-item"><a class="nav-link" href="login.jsp">Login
								/ Registo</a></li>
						<%
						}
						%>


						<nav class="ml-lg-3">
							<div class="search-bar">
								<form action="wines.jsp" method="GET" class="search">
									<input type="search" class="search__input" name="search"
										placeholder="Pesquisa aqui..." required>
									<button type="submit" class="fa fa-search search__icon"
										style="background: none; border: none;"></button>
								</form>
							</div>
						</nav>
					</ul>
				</div>
			</nav>
		</div>
	</header>
	<!--/header-->

	<!-- Scripts JS -->
	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/theme-change.js"></script>
	<script src="assets/js/circles.js"></script>
	<script src="assets/js/owl.carousel.js"></script>

	<script>
  document.addEventListener("DOMContentLoaded", function () {
    const dropdownToggle = document.getElementById("navbarDropdown");
    const dropdownMenu = document.getElementById("pagesDropdown");

    dropdownToggle.addEventListener("click", function (e) {
      e.preventDefault();
      dropdownMenu.classList.toggle("show");
    });

    // Fecha a dropdown se clicares fora
    window.addEventListener("click", function (e) {
      if (!dropdownToggle.contains(e.target) && !dropdownMenu.contains(e.target)) {
        dropdownMenu.classList.remove("show");
      }
    });
  });
</script>

	<script>
  $(document).ready(function () {
    $("#owl-demo1").owlCarousel({
      loop: true,
      nav: false,
      margin: 50,
      responsiveClass: true,
      responsive: {
        0: { items: 1, nav: false },
        992: { items: 2, nav: false }
      }
    });
  });
</script>

	<script>
  const items = document.querySelectorAll(".accordion button");

  function toggleAccordion() {
    const itemToggle = this.getAttribute('aria-expanded');

    for (let i = 0; i < items.length; i++) {
      items[i].setAttribute('aria-expanded', 'false');
    }

    if (itemToggle == 'false') {
      this.setAttribute('aria-expanded', 'true');
    }
  }

  items.forEach(item => item.addEventListener('click', toggleAccordion));
</script>

	<script>
  $(window).on("scroll", function () {
    var scroll = $(window).scrollTop();
    if (scroll >= 80) {
      $("#site-header").addClass("nav-fixed");
    } else {
      $("#site-header").removeClass("nav-fixed");
    }
  });

  $(".navbar-toggler").on("click", function () {
    $("header").toggleClass("active");
  });

  $(document).on("ready", function () {
    if ($(window).width() > 991) {
      $("header").removeClass("active");
    }
    $(window).on("resize", function () {
      if ($(window).width() > 991) {
        $("header").removeClass("active");
      }
    });
  });
</script>

	<script>
  $(function () {
    $('.navbar-toggler').click(function () {
      $('body').toggleClass('noscroll');
    });
  });
</script>

	<script src="assets/js/bootstrap.min.js"></script>