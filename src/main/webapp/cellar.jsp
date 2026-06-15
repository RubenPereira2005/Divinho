<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>Divinho</title>
  <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/style-starter.css">
</head>

<body>
  <!--header-->
  <jsp:include page="header.jsp" />

  <!-- Contact breadcrumb -->
  <section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
      <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
        <h2 class="title">Adega</h2>
        <ul class="breadcrumbs-custom-path mt-2">
          <li><a href="index.jsp">Home</a></li>
          <li class="mx-2">/</li>
          <li class="active">Adega</li>
        </ul>
      </div>
    </div>
  </section>

  <!-- Tipos de Vinhos -->
  <div class="w3l-news" id="news">
    <section id="grids5-block" class="py-5">
      <div class="container py-lg-5 py-md-4 py-2">
        <h3 class="title-big text-center">Tipos de Vinhos</h3>
        <div class="row mt-lg-5 mt-4">

          <!-- Vinho Tinto -->
          <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
            <div class="grids5-info">
              <a href="wines.jsp?tipo=Tinto" class="d-block zoom">
                <img src="assets/images/tinto1.jpg" alt="Vinho Tinto" class="img-fluid news-image" />
              </a>
              <div class="blog-info">
                <h4><a href="wines.jsp?tipo=Tinto">Vinho Tinto</a></h4>
                <p>Feito de uvas tintas com casca, tem sabores encorpados e taninos. Combina com carnes e queijos fortes.</p>
              </div>
            </div>
          </div>

          <!-- Vinho Branco -->
          <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
            <div class="grids5-info">
              <a href="wines.jsp?tipo=Branco" class="d-block zoom">
                <img src="assets/images/branco.png" alt="Vinho Branco" class="img-fluid news-image" />
              </a>
              <div class="blog-info">
                <h4><a href="wines.jsp?tipo=Branco">Vinho Branco</a></h4>
                <p>Feito sem a casca, é leve e refrescante, com notas cítricas. Ideal para frutos do mar e pratos leves.</p>
              </div>
            </div>
          </div>

          <!-- Vinho Verde -->
          <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
            <div class="grids5-info">
              <a href="wines.jsp?tipo=Verde" class="d-block zoom">
                <img src="assets/images/verde.png" alt="Vinho Verde" class="img-fluid news-image" />
              </a>
              <div class="blog-info">
                <h4><a href="wines.jsp?tipo=Verde">Vinho Verde</a></h4>
                <p>Vinho jovem, leve e ácido, com toques cítricos. Ótimo para dias quentes e pratos leves.</p>
              </div>
            </div>
          </div>
        </div>

        <div class="row mt-lg-5 mt-4">
          <!-- Vinho Rosé -->
          <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
            <div class="grids5-info">
              <a href="wines.jsp?tipo=Rosé" class="d-block zoom">
                <img src="assets/images/rose1.jpg" alt="Vinho Rosé" class="img-fluid news-image" />
              </a>
              <div class="blog-info">
                <h4><a href="wines.jsp?tipo=Rosé">Vinho Rosé</a></h4>
                <p>Feito de uvas tintas com pouca casca, combina leveza e estrutura. Versátil para entradas e pratos leves.</p>
              </div>
            </div>
          </div>

          <!-- Vinho Espumante -->
          <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
            <div class="grids5-info">
              <a href="wines.jsp?tipo=Espumante" class="d-block zoom">
                <img src="assets/images/champanhe.png" alt="Espumante" class="img-fluid news-image" />
              </a>
              <div class="blog-info">
                <h4><a href="wines.jsp?tipo=Espumante">Vinho Espumante</a></h4>
                <p>Refrescante e festivo, ideal para celebrações. Harmoniza bem com aperitivos e doces leves.</p>
              </div>
            </div>
          </div>
        </div>

      </div>
    </section>
  </div>

  <!-- footer -->
  <jsp:include page="footer.jsp" />

  <!-- Scripts -->
  <script src="assets/js/jquery-3.3.1.min.js"></script>
  <script src="assets/js/theme-change.js"></script>
  <script src="assets/js/circles.js"></script>
  <script src="assets/js/owl.carousel.js"></script>
  <script src="assets/js/bootstrap.min.js"></script>
  <script>
    // carousel, scroll, accordion, etc. mantêm-se como no original
  </script>

</body>
</html>
