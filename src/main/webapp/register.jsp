<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*, org.mindrot.jbcrypt.BCrypt" %>
<%!
    // Função para encriptar password com BCrypt
    String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt(12));
    }
%>
<%
request.setCharacterEncoding("UTF-8");

String nome = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");
String confirmPassword = request.getParameter("confirm_password");
String morada = request.getParameter("morada");
String contacto = request.getParameter("contacto");
String mensagem = "";

if (nome != null && email != null && password != null && confirmPassword != null) {
    if (!password.equals(confirmPassword)) {
        mensagem = "As passwords não coincidem.";
    } else if (password.length() < 8 || !password.matches(".*\\d.*")) {
        mensagem = "A password deve ter no mínimo 8 caracteres e conter pelo menos um número.";
    } else {
        Connection conn = null;
        PreparedStatement stmt = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String dbURL = "jdbc:mysql://localhost:3306/divinhodb";
            String dbUser = "root";
            String dbPass = "ruben05";

            conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            boolean emailExiste = false;
            boolean contactoExiste = false;

            // Verificar se email já existe
            String emailCheckSql = "SELECT COUNT(*) FROM Cliente WHERE email_cl = ?";
            stmt = conn.prepareStatement(emailCheckSql);
            stmt.setString(1, email);
            ResultSet emailRs = stmt.executeQuery();
            if (emailRs.next() && emailRs.getInt(1) > 0) {
                emailExiste = true;
            }
            emailRs.close();
            stmt.close();

            // Verificar se contacto já existe
            String contactoCheckSql = "SELECT COUNT(*) FROM Cliente WHERE contacto_cl = ?";
            stmt = conn.prepareStatement(contactoCheckSql);
            stmt.setString(1, contacto);
            ResultSet contactoRs = stmt.executeQuery();
            if (contactoRs.next() && contactoRs.getInt(1) > 0) {
                contactoExiste = true;
            }
            contactoRs.close();
            stmt.close();

            if (emailExiste || contactoExiste) {
                if (emailExiste && contactoExiste) {
                    mensagem = "Já existe um utilizador com este email e contacto.";
                } else if (emailExiste) {
                    mensagem = "Já existe um utilizador com este email.";
                } else {
                    mensagem = "Já existe um utilizador com este contacto.";
                }
            } else {
                // Hash da password com BCrypt
                String hashedPassword = hashPassword(password);

                // Gerar próximo cliente_id
                String clienteID = "C001";
                String getMaxIdSql = "SELECT cliente_id FROM Cliente ORDER BY cliente_id DESC LIMIT 1";
                Statement idStmt = conn.createStatement();
                ResultSet rs = idStmt.executeQuery(getMaxIdSql);

                if (rs.next()) {
                    String lastId = rs.getString("cliente_id");
                    int num = Integer.parseInt(lastId.substring(1)) + 1;
                    clienteID = String.format("C%03d", num);
                }

                rs.close();
                idStmt.close();

                // Inserir novo cliente
                String insertSql = "INSERT INTO Cliente (cliente_id, nome_cl, morada_cl, email_cl, password_cl, contacto_cl) "
                        + "VALUES (?, ?, ?, ?, ?, ?)";
                stmt = conn.prepareStatement(insertSql);
                stmt.setString(1, clienteID);
                stmt.setString(2, nome);
                stmt.setString(3, morada);
                stmt.setString(4, email);
                stmt.setString(5, hashedPassword);
                stmt.setString(6, contacto);

                int rows = stmt.executeUpdate();
                if (rows > 0) {
                    response.sendRedirect("login.jsp");
                    return;
                } else {
                    mensagem = "Erro ao registar utilizador.";
                }
            }

        } catch (Exception e) {
            mensagem = "Erro: " + e.getMessage();
        } finally {
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
%>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Registo - Divinho</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>
<%@ include file="header.jsp" %>

<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Registo</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="index.jsp">Home</a></li>
                <li class="mx-2">/</li>
                <li class="active">Registo</li>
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
                        <p class="mb-4">Preenche os dados para criar a tua conta.</p>
                        <% if (!mensagem.isEmpty()) { %>
                            <div style="color: red;"><%= mensagem %></div>
                        <% } %>
                        <form method="post" action="register.jsp" class="center">
                            <div class="form-grid vertical">
                                <strong>Nome:</strong>
                                <input type="text" name="name" required>

                                <strong>Morada:</strong>
                                <input type="text" name="morada" required>

                                <strong>Email:</strong>
                                <input type="email" name="email" required>

                                <strong>Contacto:</strong>
                                <input type="text" name="contacto" required pattern="\d{9}" title="Insira um número válido com 9 dígitos">

                                <strong>Password:</strong>
                                <input type="password" name="password" required pattern="(?=.*\d).{8,}" title="Mínimo 8 caracteres e pelo menos um número">

                                <strong>Confirmar Password:</strong>
                                <input type="password" name="confirm_password" required>
                            </div>
                            <p class="mt-3">
                                Já tens conta? <a href="login.jsp">Entra aqui</a>.
                            </p>
                            <button type="submit" class="btn btn-primary btn-style mt-3">Submeter</button>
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
