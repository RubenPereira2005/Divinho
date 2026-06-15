<%@ page import="java.sql.*, java.util.Locale" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String encomendaIdStr = request.getParameter("encomenda_id");
    int encomendaId = encomendaIdStr != null ? Integer.parseInt(encomendaIdStr) : -1;
%>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Itens da Encomenda</title>
    
    <!-- Fontes -->
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
    
    <!-- CSS -->
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

<jsp:include page="header_admin.jsp" />

<!-- Breadcrumb -->
<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Itens da Encomenda</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="admin.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li><a href="show_order.jsp">Encomendas</a></li>
                <li class="mx-2">/</li>
                <li class="active">Itens</li>
            </ul>
        </div>
    </div>
</section>

<!-- Conteúdo -->
<div class="container mt-5 mb-5">
    <h4 class="mb-4">Itens da Encomenda #<%= encomendaId %></h4>
    <a href="show_order.jsp" class="btn btn-outline-secondary mb-3">← Voltar para Encomendas</a>
    <div class="table-responsive">
        <table class="table table-bordered table-striped table-hover align-middle">
            <thead class="thead-dark">
                <tr>
                    <th>#</th>
                    <th>Vinho</th>
                    <th>Quantidade</th>
                    <th>Preço Unitário (€)</th>
                    <th>Subtotal (€)</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    PreparedStatement pstmt = null;
                    ResultSet rs = null;
                    boolean temItens = false;

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

                        String sql = "SELECT ei.encomenda_item_id, v.nome_vinho, ei.quantidade, ei.preco_unitario, ei.subtotal " +
                                     "FROM Encomenda_Item ei " +
                                     "JOIN Vinho v ON ei.vinho_id = v.vinho_id " +
                                     "WHERE ei.encomenda_id = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, encomendaId);
                        rs = pstmt.executeQuery();

                        while (rs.next()) {
                            temItens = true;
                %>
                <tr>
                    <td><%= rs.getInt("encomenda_item_id") %></td>
                    <td><%= rs.getString("nome_vinho") %></td>
                    <td><%= rs.getInt("quantidade") %></td>
                    <td><%= String.format(Locale.FRANCE, "€ %.2f", rs.getFloat("preco_unitario")) %></td>
                    <td><%= String.format(Locale.FRANCE, "€ %.2f", rs.getFloat("subtotal")) %></td>
                </tr>
                <%
                        }

                        if (!temItens) {
                %>
                <tr>
                    <td colspan="5" class="text-center text-muted">Nenhum item encontrado para esta encomenda.</td>
                </tr>
                <%
                        }

                    } catch (Exception e) {
                %>
                <tr>
                    <td colspan="5" class="text-danger text-center">Erro ao carregar itens: <%= e.getMessage() %></td>
                </tr>
                <%
                    } finally {
                        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                        if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
                        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />

<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
