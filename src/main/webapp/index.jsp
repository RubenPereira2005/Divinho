<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Divinho</title>

<link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

<jsp:include page="header.jsp" />

<!-- banner section -->
<section id="home" class="w3l-banner py-5">
    <div class="container py-lg-5 mt-lg-5">
        <div class="py-lg-4 my-2">
            <div class="banner-info-grid mt-lg-5">
                <h3 class="mb-4">"Sabor em cada taça, paixão em cada gole."</h3>
            </div>
        </div>
    </div>
</section>

<!-- bottom-grids -->
<section class="w3l-bottom-grids-6 py-5" id="bottom">
    <div class="container py-lg-5 py-md-4 py-2">
      <div class="grids-area-hny main-cont-wthree-fea row">
        <div class="col-lg-4 col-md-6 grids-feature">
          <div class="area-box">
            <h4><a href="cellar.jsp" class="title-head">Compre o vinho ideal para si baseado no seu gosto</a></h4>
            <p class="text-white">Explore diferentes categorias de vinhos, adicionem ao carrinho e finalizem a compra
              online.</p>
          </div>
        </div>
        <div class="col-lg-4 col-md-6 grids-feature mt-md-0 mt-5">
          <div class="area-box">
            <h4><a href="contact.jsp" class="title-head">Não encontrou um vinho? Precisa de algo? Contacte-nos</a></h4>
            <p class="text-white">Deixe a sua avaliação, comentário, nota sobre os vinhos ou qualquer dúvida. Estamos aqui para ajudar. Obrigado!</p>
          </div>
        </div>
        <div class="col-lg-4 col-md-6 grids-feature mt-lg-0 mt-5">
          <div class="area-box">
            <h4><a href="event.jsp" class="title-head">Calendário de Eventos e Degustações</a></h4>
            <p class="text-white">Veja as datas de eventos, degustações, feiras ou visitas guiadas em vinícolas.</p>
          </div>
        </div>
      </div>
    </div>
  </section>

<!-- MAIS VENDIDOS -->
<div class="w3l-news" id="news">
    <section id="grids5-block" class="py-5">
        <div class="container py-lg-5 py-md-4 py-2">
            <h3 class="title-big text-center">Mais vendidos</h3>
            <div class="row mt-lg-5 mt-4">
                <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

                    String sql = "SELECT v.vinho_id, v.nome_vinho, v.imagem, SUM(ei.quantidade) AS total_vendido " +
                                 "FROM Encomenda_Item ei " +
                                 "JOIN Vinho v ON ei.vinho_id = v.vinho_id " +
                                 "GROUP BY v.vinho_id, v.nome_vinho, v.imagem " +
                                 "ORDER BY total_vendido DESC " +
                                 "LIMIT 3";
                    stmt = conn.prepareStatement(sql);
                    rs = stmt.executeQuery();

                    while (rs.next()) {
                        int vinhoId = rs.getInt("vinho_id");
                        String nomeVinho = rs.getString("nome_vinho");
                        String imagem = rs.getString("imagem"); // Ex: vinho1.png
                %>
                <div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4">
                    <div class="grids5-info">
                        <a href="wine_profile.jsp?id=<%=vinhoId%>" class="d-block zoom">
                            <img src="assets/images/<%=imagem != null ? imagem : "default.png"%>" alt="<%=nomeVinho%>" class="img-fluid news-image" />
                        </a>
                        <div class="blog-info">
                            <h4>
                                <a href="wine_profile.jsp?id=<%=vinhoId%>"><%=nomeVinho%></a>
                            </h4>
                            <p>Este vinho está entre os mais vendidos!</p>
                        </div>
                    </div>
                </div>
                <%
                    }
                } catch (Exception e) {
                    out.println("<p>Erro ao carregar vinhos mais vendidos: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (stmt != null) stmt.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
                %>
            </div>
        </div>
    </section>
</div>

<jsp:include page="footer.jsp" />

<!-- Scripts -->
<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/theme-change.js"></script>
<script src="assets/js/circles.js"></script>
<script src="assets/js/owl.carousel.js"></script>
<script src="assets/js/bootstrap.min.js"></script>

</body>
</html>
