<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");

    String eventoId = request.getParameter("id");
    String nome = "", dataHora = "", local = "", descricao = "", imagem = "";

    if (eventoId != null && !eventoId.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

            String sql = "SELECT * FROM evento WHERE evento_id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(eventoId));
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                nome = rs.getString("nome_ev");
                local = rs.getString("local_ev");
                descricao = rs.getString("descricao_ev");
                imagem = rs.getString("imagem_ev");

                Timestamp timestamp = rs.getTimestamp("data_ev");
                if (timestamp != null) {
                    dataHora = timestamp.toLocalDateTime().toString();
                }
            } else {
%>
                <script>
                    alert("Evento não encontrado.");
                    window.location.href = "calendar.jsp";
                </script>
<%
            }

            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
%>
            <script>
                alert("Erro ao carregar evento: <%= e.getMessage() %>");
                window.location.href = "calendar.jsp";
            </script>
<%
        }
    } else {
%>
        <script>
            alert("ID de evento inválido.");
            window.location.href = "calendar.jsp";
        </script>
<%
    }
%>
<!DOCTYPE html>
<html lang="pt">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    
    <title>Editar Evento | Divinho</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">

    <!-- CSS principal -->
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>

<body>
    <%@ include file="header_admin.jsp" %>

    <!-- Breadcrumb -->
    <section class="w3l-about-breadcrumb">
        <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
            <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
                <h2 class="title">Editar Evento</h2>
                <ul class="breadcrumbs-custom-path mt-2">
                    <li><a href="admin.jsp">Home</a></li>
                    <li class="mx-2">/</li>
                    <li class="active">Eventos</li>
                </ul>
            </div>
        </div>
    </section>

    <!-- Formulário de edição -->
    <section class="w3l-contact-7 pt-5" id="contact">
        <div class="contacts-9 pt-lg-5 pt-md-4">
            <div class="container">
                <div class="top-map">
                    <div class="row map-content-9 d-flex justify-content-center">
                        <div class="col-lg-8">
                            <p class="mb-4">Altere os dados do evento conforme necessário.</p>
                            <form method="post" action="update_event.jsp" enctype="multipart/form-data">
                                <input type="hidden" name="evento_id" value="<%= eventoId %>">
                                <div class="form-grid vertical">
                                    <label for="nome_ev"><strong>Nome:</strong></label>
                                    <input type="text" name="nome_ev" id="nome_ev" value="<%= nome %>" required>

                                    <label for="data_ev"><strong>Data e Hora:</strong></label>
                                    <input type="datetime-local" name="data_ev" id="data_ev" value="<%= dataHora %>" required>

                                    <label for="local_ev"><strong>Local:</strong></label>
                                    <input type="text" name="local_ev" id="local_ev" value="<%= local %>" required>

                                    <label for="descricao_ev"><strong>Descrição:</strong></label>
                                    <textarea name="descricao_ev" id="descricao_ev" rows="4"><%= descricao %></textarea>

                                    <label for="imagem_ev"><strong>Imagem:</strong></label>
                                    <% if (imagem != null && !imagem.isEmpty()) { %>
                                        <p>Imagem atual: <%= imagem %></p>
                                        <img src="assets/images/<%= imagem %>" alt="Imagem do Evento" style="max-width: 200px;"><br><br>
                                    <% } %>
                                    <input type="file" name="imagem_ev" id="imagem_ev" accept="image/*">
                                    <p><small>Se não quiser mudar a imagem, deixe este campo em branco.</small></p>
                                </div>
                                <button type="submit" class="btn btn-primary btn-style mt-3">Guardar Alterações</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <br><br>
        </div>
    </section>

    <%@ include file="footer.jsp" %>
</body>

</html>
