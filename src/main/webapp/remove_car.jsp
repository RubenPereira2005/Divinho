<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
String clienteID = (String) session.getAttribute("cliente_id");
String vinhoID = request.getParameter("id");

if (clienteID == null || vinhoID == null) {
    response.sendRedirect("login.jsp");
    return;
}

Connection conn = null;
PreparedStatement stmt = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

    // Buscar o ID do carrinho
    String sqlCarrinho = "SELECT carrinho_id FROM carrinho WHERE cliente_id = ?";
    stmt = conn.prepareStatement(sqlCarrinho);
    stmt.setString(1, clienteID);
    rs = stmt.executeQuery();

    int carrinhoID = 0;
    if (rs.next()) {
        carrinhoID = rs.getInt("carrinho_id");
    }
    rs.close();
    stmt.close();

    // Verifica se o item existe e obtém a quantidade atual
    String sqlCheck = "SELECT quantidade, preco_unitario FROM carrinho_item WHERE carrinho_id = ? AND vinho_id = ?";
    stmt = conn.prepareStatement(sqlCheck);
    stmt.setInt(1, carrinhoID);
    stmt.setInt(2, Integer.parseInt(vinhoID));
    rs = stmt.executeQuery();

    if (rs.next()) {
        int quantidadeAtual = rs.getInt("quantidade");
        double precoUnitario = rs.getDouble("preco_unitario");
        rs.close();
        stmt.close();

        if (quantidadeAtual > 1) {
            // Atualiza quantidade
            String sqlUpdate = "UPDATE carrinho_item SET quantidade = ?, subtotal = ? * ? WHERE carrinho_id = ? AND vinho_id = ?";
            stmt = conn.prepareStatement(sqlUpdate);
            stmt.setInt(1, quantidadeAtual - 1);
            stmt.setDouble(2, precoUnitario);
            stmt.setInt(3, quantidadeAtual - 1);
            stmt.setInt(4, carrinhoID);
            stmt.setInt(5, Integer.parseInt(vinhoID));
            stmt.executeUpdate();
        } else {
            // Remove o item do carrinho
            String sqlDelete = "DELETE FROM carrinho_item WHERE carrinho_id = ? AND vinho_id = ?";
            stmt = conn.prepareStatement(sqlDelete);
            stmt.setInt(1, carrinhoID);
            stmt.setInt(2, Integer.parseInt(vinhoID));
            stmt.executeUpdate();
        }
    }

    response.sendRedirect("car.jsp");

} catch (Exception e) {
    out.println("Erro: " + e.getMessage());
} finally {
    if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
    if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
    if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
}
%>
