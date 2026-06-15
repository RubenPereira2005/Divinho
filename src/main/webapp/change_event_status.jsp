<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>
<%@ page import="java.sql.*" %>


<%
    int id = Integer.parseInt(request.getParameter("id"));
    boolean novoEstado = Boolean.parseBoolean(request.getParameter("novo_estado"));

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

        String sql = "UPDATE evento SET evento_ativo = ? WHERE evento_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setBoolean(1, novoEstado);
        pstmt.setInt(2, id);
        pstmt.executeUpdate();

        response.sendRedirect("show_event.jsp"); // Redireciona de volta à tabela
    } catch (Exception e) {
        out.println("Erro ao atualizar estado: " + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
