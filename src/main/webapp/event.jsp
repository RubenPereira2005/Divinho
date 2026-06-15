<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!doctype html>
<html lang="pt">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Eventos</title>

    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
</head>

<body>

<!-- Header -->
<jsp:include page="header.jsp" />

<!-- Breadcrumb -->
<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Eventos</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.html">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Eventos</li>
            </ul>
        </div>
    </div>
</section>

<!-- Lista de Eventos -->
<div class="w3l-news" id="eventos">
    <section id="grids5-block" class="py-5">
        <div class="container py-lg-5 py-md-4 py-2">
            <h3 class="title-big text-center">Próximos Eventos</h3>
            <div class="row mt-lg-5 mt-4">
                <%
                    String url = "jdbc:mysql://localhost:3306/divinhodb";
                    String user = "root";
                    String password = "ruben05";

                    Connection conn = null;
                    PreparedStatement pstmt = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection(url, user, password);

                        String query = "SELECT * FROM evento WHERE evento_ativo = 1 ORDER BY data_ev ASC";
                        pstmt = conn.prepareStatement(query);
                        rs = pstmt.executeQuery();

                        boolean hasResults = false;

                        while (rs.next()) {
                            hasResults = true;
                            int id = rs.getInt("evento_id");
                            String nome = rs.getString("nome_ev");
                            Timestamp data = rs.getTimestamp("data_ev");
                            String local = rs.getString("local_ev");
                            String descricao = rs.getString("descricao_ev");
                            String imagem = rs.getString("imagem_ev");
                %>
                <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4 mb-4">
                    <div class="grids5-info">
                        <a href="evento_detalhes.jsp?id=<%=id%>" class="d-block zoom">
                            <img src="assets/images/<%= imagem != null ? imagem : "default-event.jpg" %>"
                                 alt="<%=nome%>" class="img-fluid news-image" />
                        </a>
                        <div class="blog-info">
                            <h4><a href="evento_detalhes.jsp?id=<%=id%>"><%=nome%></a></h4>
                            <p><i class="fa fa-calendar"></i> <%=new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(data)%></p>
                            <p><i class="fa fa-map-marker"></i> <%=local%></p>
                            <p><%=descricao%></p>
                        </div>
                    </div>
                </div>
                <%
                        }

                        if (!hasResults) {
                %>
                <div class="col-12 text-center">
                    <p>Nenhum evento ativo no momento.</p>
                </div>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<p>Erro ao acessar base de dados: " + e.getMessage() + "</p>");
                    } finally {
                        try { if (rs != null) rs.close(); } catch (Exception ignored) {}
                        try { if (pstmt != null) pstmt.close(); } catch (Exception ignored) {}
                        try { if (conn != null) conn.close(); } catch (Exception ignored) {}
                    }
                %>
            </div>
        </div>
    </section>
</div>

<!-- Footer -->
<jsp:include page="footer.jsp" />

<!-- Scripts -->
<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/theme-change.js"></script>
<script src="assets/js/owl.carousel.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
<script>
    $(function () {
        $('.navbar-toggler').click(function () {
            $('body').toggleClass('noscroll');
        });

        $(window).on("scroll", function () {
            $("#site-header").toggleClass("nav-fixed", $(window).scrollTop() >= 80);
        });

        $(".navbar-toggler").on("click", function () {
            $("header").toggleClass("active");
        });

        if ($(window).width() > 991) {
            $("header").removeClass("active");
            $(window).on("resize", function () {
                if ($(window).width() > 991)
                    $("header").removeClass("active");
            });
        }
    });
</script>

</body>
</html>
