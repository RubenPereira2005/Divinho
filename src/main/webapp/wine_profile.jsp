<%@ page import="java.sql.*, java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Divinho</title>
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-starter.css">
    
    <style>
img.img-fluid.radius-image {
    width: 500px !important;
    height: 500px !important;
    object-fit: cover; /* ou 'contain', dependendo do efeito desejado */
    display: block;
    margin: 0 auto;
}
</style>
    
</head>
<body>

<%
String dbURL = "jdbc:mysql://localhost:3306/divinhodb";
String dbUser = "root";
String dbPass = "ruben05";

Connection conn = null;
PreparedStatement stmt = null;
ResultSet rs = null;

String vinhoNome = "Vinho não encontrado";
String vinhoImagem = "default.png";
double vinhoPreco = 0.0;
float teorAlcoolico = 0;
int volume = 0;
String pais = "", regiao = "", descricao = "";
int stock = 0;

String vinhoIdParam = request.getParameter("id");
int vinhoId = 0;

if (vinhoIdParam != null) {
    try {
        vinhoId = Integer.parseInt(vinhoIdParam);
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        String sql = "SELECT nome_vinho, imagem, preco_venda, teor_alcoolico, volume_ml, pais_origem, regiao_vinho, descricao, stock " +
                     "FROM Vinho WHERE vinho_id = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setInt(1, vinhoId);
        rs = stmt.executeQuery();

        if (rs.next()) {
            vinhoNome = rs.getString("nome_vinho");
            vinhoImagem = rs.getString("imagem");
            vinhoPreco = rs.getDouble("preco_venda");
            teorAlcoolico = rs.getFloat("teor_alcoolico");
            volume = rs.getInt("volume_ml");
            pais = rs.getString("pais_origem");
            regiao = rs.getString("regiao_vinho");
            descricao = rs.getString("descricao");
            stock = rs.getInt("stock");
        }
    } catch (Exception e) {
        out.println("<p>Erro ao acessar o banco de dados: " + e.getMessage() + "</p>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (stmt != null) stmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
}
%>

<jsp:include page="header.jsp" />

<!-- Breadcrumb -->
<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Perfil do vinho</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Adega</li>
            </ul>
        </div>
    </div>
</section>

<!-- Conteúdo do vinho -->
<section class="w3l-servicesblock py-5">
    <div class="container py-lg-5 py-md-4 py-2">
        <div class="row">
            <div class="col-lg-6 left-wthree-img mt-lg-0 mt-5">
                <img src="assets/images/<%=vinhoImagem%>" alt="<%=vinhoNome%>" class="img-fluid radius-image">
            </div>
            <div class="col-lg-6 about-right-faq align-self">
                <h3 class="title-big"><%=vinhoNome%></h3>
                <p class="mt-lg-4 mt-3 mb-lg-5 mb-4">
                    <strong>Preço:</strong> €<%=String.format("%.2f", vinhoPreco)%><br>
                    <strong>Álcool:</strong> <%=teorAlcoolico%>%<br>
                    <strong>Tamanho:</strong> <%=volume%> ml<br>
                    <strong>País:</strong> <%=pais%><br>
                    <strong>Região:</strong> <%=regiao%>
                </p>

                <%
                    String statusClasse = "dot-green";
                    String statusTexto = "Disponível";

                    if (stock == 0) {
                        statusClasse = "dot-red";
                        statusTexto = "Indisponível";
                    } else if (stock <= 10) {
                        statusClasse = "dot-orange";
                        statusTexto = "Poucas unidades restantes";
                    }
                %>
                <div class="stock-status">
                    <span class="stock-dot <%= statusClasse %>"></span> <%= statusTexto %>
                </div>

                <%
				    boolean isDisponivel = stock > 0;
				%>
				<a href="add_car.jsp?id=<%=vinhoId%>" 
				   class="btn btn-style btn-primary <%= isDisponivel ? "" : "btn-disabled" %>" 
				   <%= isDisponivel ? "" : "style='pointer-events: none; opacity: 0.5;'" %>>
				   Adicionar ao carrinho
				</a>


                <% if (descricao != null && !descricao.isEmpty()) { %>
                <div class="mt-4">
                    <p><%= descricao %></p>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</section>

<!-- Comentários dos clientes -->
<section class="w3l-testimonials" id="testimonials">
    <div class="midd-w3 py-5">
        <div class="container py-lg-5 py-md-3">
            <div id="owl-demo1" class="owl-carousel owl-theme mt-4 py-2 mb-4">
                <%
                Connection connComentarios = null;
                PreparedStatement stmtComentarios = null;
                ResultSet rsComentarios = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    connComentarios = DriverManager.getConnection(dbURL, dbUser, dbPass);

                    String sql = "SELECT cl.nome_cl AS cliente_nome, cm.comentario, cm.data_comentario " +
                                 "FROM Comentario cm " +
                                 "JOIN Cliente cl ON cm.cliente_id = cl.cliente_id " +
                                 "WHERE cm.vinho_id = ? ORDER BY cm.data_comentario DESC";

                    stmtComentarios = connComentarios.prepareStatement(sql);
                    stmtComentarios.setInt(1, vinhoId);
                    rsComentarios = stmtComentarios.executeQuery();

                    boolean temComentarios = false;

                    while (rsComentarios.next()) {
                        temComentarios = true;
                        String nomeCliente = rsComentarios.getString("cliente_nome");
                        String comentario = rsComentarios.getString("comentario");
                        Timestamp data = rsComentarios.getTimestamp("data_comentario");
                %>
                <div class="item">
                    <div class="testimonial-content">
                        <div class="testimonial">
                            <blockquote>
                                <q><%= comentario %></q>
                            </blockquote>
                            <div class="testi-des">
                                <div class="peopl align-self">
                                    <h3><%= nomeCliente %></h3>
                                    <p class="identity"><%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(data) %></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                    }

                    if (!temComentarios) {
                %>
                <div class="item">
                    <div class="testimonial-content text-center">
                        <p>Este vinho ainda não tem comentários. Seja o primeiro a comentar!</p>
                    </div>
                </div>
                <%
                    }

                } catch (Exception e) {
                    out.println("<p>Erro ao carregar os comentários: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rsComentarios != null) rsComentarios.close(); } catch (Exception e) {}
                    try { if (stmtComentarios != null) stmtComentarios.close(); } catch (Exception e) {}
                    try { if (connComentarios != null) connComentarios.close(); } catch (Exception e) {}
                }
                %>
            </div>
        </div>
    </div>
</section>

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
                0: { items: 1, nav: false },
                992: { items: 2, nav: false }
            }
        })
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
        $("#site-header").toggleClass("nav-fixed", scroll >= 80);
    });
    $(".navbar-toggler").on("click", function () {
        $("header").toggleClass("active");
    });
    $(document).on("ready", function () {
        if ($(window).width() > 991) $("header").removeClass("active");
        $(window).on("resize", function () {
            if ($(window).width() > 991) $("header").removeClass("active");
        });
    });
    $('.navbar-toggler').click(function () {
        $('body').toggleClass('noscroll');
    });
</script>
<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
