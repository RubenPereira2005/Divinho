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

        String sql = "SELECT cliente_id, password_cl FROM Cliente WHERE email_cl = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, email);
        rs = stmt.executeQuery();

        if (rs.next()) {
            String hashedPassword = rs.getString("password_cl");

            System.out.println("Hash do banco: " + hashedPassword); // DEBUG
            System.out.println("Senha digitada: " + password);      // DEBUG

            if (BCrypt.checkpw(password, hashedPassword)) {
                String clienteId = rs.getString("cliente_id");
                session.setAttribute("cliente_id", clienteId);

                System.out.println("Login bem-sucedido! cliente_id: " + clienteId); // DEBUG

                // Alternativa: usar JS redirecionamento em vez de sendRedirect para testar
                out.println("<script>window.location.href='profile.jsp';</script>");
                return;
            } else {
                mensagem = "Password incorreta.";
                System.out.println("Password incorreta."); // DEBUG
            }
        } else {
            mensagem = "Email não encontrado.";
            System.out.println("Email não encontrado."); // DEBUG
        }

    } catch (Exception e) {
        mensagem = "Erro: " + e.getMessage();
        e.printStackTrace(); // DEBUG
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
    <title>Login - Divinho</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>
<%@ include file="header.jsp" %>

<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Login</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Login</li>
            </ul>
        </div>
    </div>
</section>

<section class="w3l-contact-7 pt-5" id="contact">
    <div class="contacts-9 pt-lg-5 pt-md-4">
        <div class="container">
            <div class="top-map">
                <div class="row map-content-9">
                    <div class="col-lg-8">
                        <p class="mb-4">Insere os teus dados para entrar.</p>
                        <% if (!mensagem.isEmpty()) { %>
                            <div style="color: red;"><%= mensagem %></div>
                        <% } %>
                        <form method="post" action="login.jsp" class="center">
                            <div class="form-grid vertical">
                                <strong>Email:</strong>
                                <input type="email" name="email" required>

                                <strong>Password:</strong>
                                <input type="password" name="password" required>
                            </div>
                            <p class="mt-3">
                                Ainda não tens conta? <a href="register.jsp">Regista-te aqui</a>.
                            </p>
                            <button type="submit" class="btn btn-primary btn-style mt-3">Entrar</button>
                        </form>
                    </div>
                    <div class="col-lg-4 cont-details">
                        <address>
                            <h5 class="mt-4 mb-3">Segue-nos nas redes sociais</h5>
                            <div class="main-social-footer-29">
                                <a href="#"><span class="fa fa-facebook m-0"></span></a>
                                <a href="#"><span class="fa fa-twitter m-0"></span></a>
                                <a href="#"><span class="fa fa-instagram m-0"></span></a>
                                <a href="#"><span class="fa fa-linkedin m-0"></span></a>
                            </div>
                        </address>
                    </div>
                </div>
            </div>
            <br><br>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>

<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
