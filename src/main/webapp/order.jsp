<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    // Verificar se o cliente está autenticado
    String clienteId = (String) session.getAttribute("cliente_id");
    if (clienteId == null) {
        response.sendRedirect("login_cliente.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>As Minhas Encomendas</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

<jsp:include page="header.jsp" />

<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">As Minhas Encomendas</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Encomendas</li>
            </ul>
        </div>
    </div>
</section>

<div class="container py-5">
<%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    ResultSet rsItems = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

        // Buscar todas as encomendas do cliente
        String encomendasSql = "SELECT * FROM Encomenda WHERE cliente_id = ? ORDER BY data_encomenda DESC";
        pstmt = conn.prepareStatement(encomendasSql);
        pstmt.setString(1, clienteId);
        rs = pstmt.executeQuery();

        boolean encontrouEncomendas = false;

        while (rs.next()) {
            encontrouEncomendas = true;
            int encomendaId = rs.getInt("encomenda_id");
            String dataEncomenda = rs.getString("data_encomenda");
            float custoEnvio = 12.0f; // Definir custo de envio fixo como €12
            float totalEncomenda = 0.0f;

            // Buscar itens dessa encomenda e calcular o total dinamicamente
            String itemsSql = "SELECT Vinho.vinho_id, Vinho.nome_vinho, Vinho.imagem, Encomenda_Item.preco_unitario, Encomenda_Item.quantidade, Encomenda_Item.subtotal " +
                             "FROM Encomenda_Item " +
                             "INNER JOIN Vinho ON Encomenda_Item.vinho_id = Vinho.vinho_id " +
                             "WHERE Encomenda_Item.encomenda_id = ?";
            PreparedStatement pstmtItems = conn.prepareStatement(itemsSql);
            pstmtItems.setInt(1, encomendaId);
            rsItems = pstmtItems.executeQuery();

            float totalItens = 0.0f;
%>
    <!-- Bloco de uma encomenda -->
    <div class="mb-5 p-4 border rounded shadow-sm">
        <h3 class="mb-4">Encomenda #<%= encomendaId %></h3>

        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead class="thead-dark">
                    <tr>
                        <th>Imagem</th>
                        <th>Nome do Produto</th>
                        <th>Preço Unitário (€)</th>
                        <th>Quantidade</th>
                        <th>Subtotal (€)</th>
                    </tr>
                </thead>
                <tbody>
<%
            while (rsItems.next()) {
                int vinhoId = rsItems.getInt("vinho_id");
                String nomeVinho = rsItems.getString("nome_vinho");
                String imagem = rsItems.getString("imagem");
                float precoUnitario = rsItems.getFloat("preco_unitario");
                int quantidade = rsItems.getInt("quantidade");
                float subtotal = rsItems.getFloat("subtotal");
                totalItens += subtotal; // Somar subtotal dos itens
%>
                    <tr>
                        <td><img src="assets/images/<%= imagem %>" alt="<%= nomeVinho %>" style="width: 100px;"></td>
                        <td><a href="wine_profile.jsp?id=<%= vinhoId %>"><%= nomeVinho %></a></td>
                        <td><%= String.format("%.2f", precoUnitario) %></td>
                        <td><%= quantidade %></td>
                        <td><%= String.format("%.2f", subtotal) %></td>
                    </tr>
<%
            }
            totalEncomenda = totalItens + custoEnvio; // Total = soma dos subtotais + custo de envio
            rsItems.close();
            pstmtItems.close();
%>
                </tbody>
            </table>
        </div>

        <!-- Informações adicionais da encomenda -->
        <div class="mt-3">
            <p><strong>Data da Encomenda:</strong> <%= dataEncomenda %></p>
            <p><strong>Entrega Prevista:</strong> 3 a 5 dias úteis após <%= dataEncomenda.substring(0,10) %></p>
            <p><strong>Custo de Envio:</strong> €<%= String.format("%.2f", custoEnvio) %></p>
            <p><strong>Valor Total:</strong> €<%= String.format("%.2f", totalEncomenda) %></p>
        </div>
    </div>
<%
        }

        if (!encontrouEncomendas) {
%>
    <h4>Não existem encomendas ainda.</h4>
<%
        }
    } catch (Exception e) {
        out.println("<p>Erro: " + e.getMessage() + "</p>");
    } finally {
        if (rsItems != null) try { rsItems.close(); } catch (Exception ignored) {}
        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
        if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
</div>

<jsp:include page="footer.jsp" />

<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>