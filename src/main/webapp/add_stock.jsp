<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    int id = Integer.parseInt(request.getParameter("id"));
    int quantidade = Integer.parseInt(request.getParameter("quantidade"));

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

        String sql = "UPDATE vinho SET stock = stock + ? WHERE vinho_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, quantidade);
        pstmt.setInt(2, id);
        pstmt.executeUpdate();

        response.sendRedirect("show_wine.jsp"); // Voltar para a lista
    } catch (Exception e) {
        out.println("Erro ao adicionar stock: " + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
