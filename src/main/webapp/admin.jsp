<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.PreparedStatement, java.sql.ResultSet, java.sql.Connection" %>

<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ include file="database_connection.jsp" %>

<%
    // Buscar o nome do empregado autenticado
    String nomeEmpregado = "";
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        String sql = "SELECT nome_e FROM Empregado WHERE empregado_id = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, empregadoId);
        rs = stmt.executeQuery();

        if (rs.next()) {
            nomeEmpregado = rs.getString("nome_e");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ignored) {}
        try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
        try { if (conn != null) conn.close(); } catch (Exception ignored) {}
    }
%>

<!doctype html>
<html lang="pt">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Divinho - Área Administrativa</title>
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

    <%@ include file="header_admin.jsp" %>

    <section class="w3l-about-breadcrumb">
        <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
            <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
                <h2 class="title">Bem-vindo, <%= nomeEmpregado %></h2>
                <ul class="breadcrumbs-custom-path mt-2">
                    <li><a href="admin.jsp">Admin</a></li>
                    <li class="mx-2">/</li>
                    <li class="active">Dashboard</li>
                </ul>
            </div>
        </div>
    </section>

    <div class="w3l-news" id="news">
        <section id="grids5-block" class="py-5">
            <div class="container">
                <div class="text-end mb-4">
                    <a href="logout_admin.jsp" class="btn btn-danger btn-style">Logout</a>
                </div>
                <!-- Conteúdo adicional do dashboard aqui -->
            </div>
        </section>
    </div>

    <%@ include file="footer_admin.jsp" %>

    <script src="assets/js/jquery-3.3.1.min.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
