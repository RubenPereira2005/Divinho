<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*, org.mindrot.jbcrypt.BCrypt" %>
<%
request.setCharacterEncoding("UTF-8");

String email = request.getParameter("email");
String password = request.getParameter("password");
String mensagem = "";

if (email != null && password != null) {
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbURL = "jdbc:mysql://localhost:3306/divinhodb";
        String dbUser = "root";
        String dbPass = "ruben05";

        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        String sql = "SELECT empregado_id, password_e, cargo_e FROM Empregado WHERE email_e = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, email);
        rs = stmt.executeQuery();

        if (rs.next()) {
            String hashedPassword = rs.getString("password_e");

            if (BCrypt.checkpw(password, hashedPassword)) {
                String empregadoId = rs.getString("empregado_id");
                String cargo = rs.getString("cargo_e");

                session.setAttribute("empregado_id", empregadoId);
                session.setAttribute("cargo", cargo);

                response.sendRedirect("admin.jsp");
                return;
            } else {
                mensagem = "Password incorreta.";
            }
        } else {
            mensagem = "Email não encontrado.";
        }

    } catch (Exception e) {
        mensagem = "Erro: " + e.getMessage();
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ignored) {}
        try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
        try { if (conn != null) conn.close(); } catch (Exception ignored) {}
    }
}
%>

<!DOCTYPE html>
<html lang="pt">

<head>
    <meta charset="UTF-8">
    <title>Login Administrativo - Divinho</title>

    <!-- ✅ FONTE Pacifico e Kumbh Sans -->
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">

    <!-- ✅ CSS principal -->
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>

<body>

<%@ include file="header_admin.jsp" %>

<!-- Breadcrumb -->
<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Login Administrativo</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Área Administrativa</li>
            </ul>
        </div>
    </div>
</section>

<!-- Login Form -->
<section class="w3l-contact-7 pt-5" id="contact">
    <div class="contacts-9 pt-lg-5 pt-md-4">
        <div class="container">
            <div class="top-map">
                <div class="row map-content-9">
                    <div class="col-lg-8">
                        <p class="mb-4">Acesso reservado a funcionários autorizados.</p>
                        <% if (!mensagem.isEmpty()) { %>
                            <div style="color: red;"><%= mensagem %></div>
                        <% } %>
                        <form method="post" action="login_admin.jsp" class="center">
                            <div class="form-grid vertical">
                                <strong>Email:</strong>
                                <input type="email" name="email" required>

                                <strong>Password:</strong>
                                <input type="password" name="password" required>
                            </div>
                            <button type="submit" class="btn btn-primary btn-style mt-3">Entrar</button>
                        </form>
                    </div>
                </div>
            </div>
            <br><br>
        </div>
    </div>
</section>

<%@ include file="footer_admin.jsp" %>

<!-- Scripts JS -->
<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>

</body>
</html>
