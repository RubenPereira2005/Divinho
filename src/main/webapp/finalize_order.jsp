<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    String clienteID = (String) session.getAttribute("cliente_id");
    if (clienteID == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");
        conn.setAutoCommit(false); // Iniciar transação

        // 1. Obter carrinho do cliente
        String sqlCarrinho = "SELECT carrinho_id, total FROM carrinho WHERE cliente_id = ?";
        stmt = conn.prepareStatement(sqlCarrinho);
        stmt.setString(1, clienteID);
        rs = stmt.executeQuery();

        String carrinhoID = null;
        float totalCarrinho = 0;
        if (rs.next()) {
            carrinhoID = rs.getString("carrinho_id");
            totalCarrinho = rs.getFloat("total");
        } else {
            throw new Exception("Carrinho não encontrado.");
        }
        rs.close();
        stmt.close();

        // 2. Definir custo de envio (pode ser fixo ou baseado em regras)
        float custoEnvio = 5.0f; // Exemplo: custo fixo de envio (ajuste conforme necessário)

        // 3. Criar encomenda com total e custo de envio
        String sqlEncomenda = "INSERT INTO encomenda (cliente_id, data_encomenda, custo_envio, total_encomenda, estado) VALUES (?, NOW(), ?, ?, 'Pendente')";
        stmt = conn.prepareStatement(sqlEncomenda, Statement.RETURN_GENERATED_KEYS);
        stmt.setString(1, clienteID);
        stmt.setFloat(2, custoEnvio);
        stmt.setFloat(3, totalCarrinho + custoEnvio); // Total = soma dos itens + envio
        stmt.executeUpdate();

        rs = stmt.getGeneratedKeys();
        int encomendaID = -1;
        if (rs.next()) {
            encomendaID = rs.getInt(1);
        } else {
            throw new Exception("Erro ao obter ID da encomenda.");
        }
        rs.close();
        stmt.close();

        // 4. Obter itens do carrinho com preço unitário e subtotal
        String sqlItens = "SELECT vinho_id, quantidade, preco_unitario, subtotal FROM carrinho_item WHERE carrinho_id = ?";
        stmt = conn.prepareStatement(sqlItens);
        stmt.setString(1, carrinhoID);
        rs = stmt.executeQuery();

        while (rs.next()) {
            int vinhoId = rs.getInt("vinho_id");
            int quantidade = rs.getInt("quantidade");
            float precoUnitario = rs.getFloat("preco_unitario");
            float subtotal = rs.getFloat("subtotal");

            // 5. Inserir na encomenda_item com preço e subtotal
            String sqlInsertItem = "INSERT INTO encomenda_item (encomenda_id, vinho_id, quantidade, preco_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmtItem = conn.prepareStatement(sqlInsertItem);
            stmtItem.setInt(1, encomendaID);
            stmtItem.setInt(2, vinhoId);
            stmtItem.setInt(3, quantidade);
            stmtItem.setFloat(4, precoUnitario);
            stmtItem.setFloat(5, subtotal);
            stmtItem.executeUpdate();
            stmtItem.close();

            // 6. Atualizar stock
            String sqlUpdateStock = "UPDATE vinho SET stock = stock - ? WHERE vinho_id = ?";
            PreparedStatement stmtStock = conn.prepareStatement(sqlUpdateStock);
            stmtStock.setInt(1, quantidade);
            stmtStock.setInt(2, vinhoId);
            stmtStock.executeUpdate();
            stmtStock.close();
        }
        rs.close();
        stmt.close();

        // 7. Esvaziar o carrinho
        String sqlClearCarrinho = "DELETE FROM carrinho_item WHERE carrinho_id = ?";
        stmt = conn.prepareStatement(sqlClearCarrinho);
        stmt.setString(1, carrinhoID);
        stmt.executeUpdate();
        stmt.close();

        // 8. Atualizar o total do carrinho para 0
        String sqlUpdateCarrinho = "UPDATE carrinho SET total = 0 WHERE carrinho_id = ?";
        stmt = conn.prepareStatement(sqlUpdateCarrinho);
        stmt.setString(1, carrinhoID);
        stmt.executeUpdate();
        stmt.close();

        conn.commit();
        
        // Mensagem de sucesso
        session.setAttribute("mensagem_sucesso", "Encomenda finalizada com sucesso!");
        response.sendRedirect("car.jsp");

    } catch (Exception e) {
        if (conn != null) conn.rollback();
        session.setAttribute("mensagem_erro", "Erro ao finalizar encomenda: " + e.getMessage());
        response.sendRedirect("car.jsp");
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException ignored) {}
        if (conn != null) try { conn.close(); } catch (SQLException ignored) {}
    }
%>