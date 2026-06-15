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
    // Buscar ou criar carrinho
	String sqlCarrinho = "SELECT carrinho_id FROM carrinho WHERE cliente_id = ?";
	stmt = conn.prepareStatement(sqlCarrinho);
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	
	int carrinhoID = 0;
	if (rs.next()) {
	    carrinhoID = rs.getInt("carrinho_id");
	    rs.close();
	    stmt.close();
	} else {
	    rs.close();
	    stmt.close();
	
	    // Cria novo carrinho
	    String sqlNovoCarrinho = "INSERT INTO carrinho (cliente_id, total, criado_em) VALUES (?, 0.0, NOW())";
	    stmt = conn.prepareStatement(sqlNovoCarrinho, Statement.RETURN_GENERATED_KEYS);
	    stmt.setString(1, clienteID);
	    stmt.executeUpdate();
	    rs = stmt.getGeneratedKeys();
	    if (rs.next()) {
	        carrinhoID = rs.getInt(1);
	    }
	    rs.close();
	    stmt.close();
	}


    // Verifica se o vinho já está no carrinho
    String sqlCheck = "SELECT quantidade FROM carrinho_item WHERE carrinho_id = ? AND vinho_id = ?";
    stmt = conn.prepareStatement(sqlCheck);
    stmt.setInt(1, carrinhoID);
    stmt.setInt(2, Integer.parseInt(vinhoID));
    rs = stmt.executeQuery();

    if (rs.next()) {
        int quantidadeAtual = rs.getInt("quantidade");
        rs.close();
        stmt.close();

        // Atualiza quantidade
        String sqlUpdate = "UPDATE carrinho_item SET quantidade = ?, subtotal = ? * quantidade WHERE carrinho_id = ? AND vinho_id = ?";
        stmt = conn.prepareStatement(sqlUpdate);
        stmt.setInt(1, quantidadeAtual + 1);
        stmt.setInt(2, Integer.parseInt(vinhoID)); // Ajusta conforme a lógica de preço
        stmt.setInt(3, carrinhoID);
        stmt.setInt(4, Integer.parseInt(vinhoID));
        stmt.executeUpdate();
    } else {
        rs.close();
        stmt.close();

        // Insere novo item
        String sqlPreco = "SELECT preco_venda FROM vinho WHERE vinho_id = ?";
        stmt = conn.prepareStatement(sqlPreco);
        stmt.setInt(1, Integer.parseInt(vinhoID));
        rs = stmt.executeQuery();
        double preco = 0;
        if (rs.next()) {
            preco = rs.getDouble("preco_venda");
        }
        rs.close();
        stmt.close();

        String sqlInsert = "INSERT INTO carrinho_item (carrinho_id, vinho_id, quantidade, preco_unitario, subtotal) VALUES (?, ?, 1, ?, ?)";
        stmt = conn.prepareStatement(sqlInsert);
        stmt.setInt(1, carrinhoID);
        stmt.setInt(2, Integer.parseInt(vinhoID));
        stmt.setDouble(3, preco);
        stmt.setDouble(4, preco);
        stmt.executeUpdate();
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
add_car.jsp