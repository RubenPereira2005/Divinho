<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!doctype html>
<html lang="pt">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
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

	<jsp:include page="header.jsp" />

	<!-- Contact breadcrumb -->
	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Contactos</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="index.jsp">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Contactos</li>
				</ul>
			</div>
		</div>
	</section>
	<!-- //Contact breadcrumb -->

	<!-- contacts -->
	<section class="w3l-contact-7 pt-5" id="contact">
		<div class="contacts-9 pt-lg-5 pt-md-4">
			<div class="container">
				<div class="top-map">
					<div class="row map-content-9">
						<div class="col-lg-8 cont-details">
						<br>
							<h5 class="">Precisa de ajuda?</h5>
							<p class="mb-4">A nossa inteligência artificial está sempre
								pronta para responder às suas dúvidas de forma rápida e precisa.</p>
							<p>Se, por algum motivo, não obtiver resposta automática ou
								tiver uma questão mais específica, não hesite em contactar-nos
								diretamente pelos meios disponíveis.</p>
							<p>Estamos sempre disponíveis para ajudar. Obrigado por
								confiar na Divinho!</p>
						</div>
						<div class="col-lg-4 cont-details">
							<address>
								<h5 class="">Informações:</h5>
								<p>
									<span class="fa fa-map-marker"></span>Rua das Vinhas, 123
									Moreira - Maia
								</p>
								<p>
									<span class="fa fa-phone"></span><a href="tel:+351937155793">+351
										937 155 793</a>
								</p>
								<p>
									<a href="mailto:Divinho@gmail.com"><span
										class="fa fa-envelope"></span>Divinho@gmail.com</a>
								</p>

								<h5 class="mt-4 mb-3">Siga-nos nas redes sociais</h5>
								<div class="main-social-footer-29">
									<a href="#facebook" class="facebook"><span
										class="fa fa-facebook m-0"></span></a> <a href="#twitter"
										class="twitter"><span class="fa fa-twitter m-0"></span></a> <a
										href="#instagram" class="instagram"><span
										class="fa fa-instagram m-0"></span></a> <a href="#linkedin"
										class="linkedin"><span class="fa fa-linkedin m-0"></span></a>
								</div>
							</address>
						</div>
					</div>
				</div>
			</div>

			<div class="map mt-5">
				<iframe
					src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2999.6639662463003!2d-8.643443924429132!3d41.25087710445225!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xd2467c727d6888d%3A0x71a39c3f05277906!2sRua%20das%20Vinhas%2C%204470-605%20Moreira!5e0!3m2!1spt-PT!2spt!4v1735125569138!5m2!1spt-PT!2spt"
					width="600" height="450" style="border: 0;" allowfullscreen=""
					loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
			</div>
		</div>
	</section>
	<!-- //contacts -->

	<jsp:include page="footer.jsp" />

	<!-- Scripts -->
	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/theme-change.js"></script>
	<script src="assets/js/circles.js"></script>
	<script src="assets/js/owl.carousel.js"></script>
	<script>
    $(document).ready(function () {
        $("#owl-demo1").owlCarousel({
            loop: true,
            nav: false,
            margin: 50,
            responsiveClass: true,
            responsive: {
                0: {items: 1, nav: false},
                992: {items: 2, nav: false}
            }
        });
    });
</script>
	<script>
    const items = document.querySelectorAll(".accordion button");
    function toggleAccordion() {
        const itemToggle = this.getAttribute('aria-expanded');
        for (i = 0; i < items.length; i++) {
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
</body>
</html>