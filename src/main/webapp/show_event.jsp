<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    int eventosPorPagina = 10;
    int paginaAtual = 1;
    if (request.getParameter("pagina") != null) {
        paginaAtual = Integer.parseInt(request.getParameter("pagina"));
    }
    int offset = (paginaAtual - 1) * eventosPorPagina;
%>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Divinho</title>
    <link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

<jsp:include page="header_admin.jsp" />

<!-- Breadcrumb -->
<section class="w3l-about-breadcrumb">
    <div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
        <div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
            <h2 class="title">Eventos</h2>
            <ul class="breadcrumbs-custom-path mt-2">
                <li><a href="admin.jsp">Home</a></li>
                <li class="mx-2">/ </li>
                <li class="active">Eventos</li>
            </ul>
        </div>
    </div>
</section>

<!-- Tabela de Eventos -->
<div class="w3l-news" id="news">
    <section id="grids5-block" class="py-5">
        <main class="container mt-5">
            <h2 class="mb-4">Tabela de Eventos</h2>
            <div class="table-responsive">
                <table class="table table-bordered table-striped table-hover">
                    <thead class="thead-dark">
                        <tr>
                            <th>#</th>
                            <th>Evento</th>
                            <th>Data</th>
                            <th>Local</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = null;
                            PreparedStatement pstmt = null;
                            ResultSet rs = null;
                            int totalEventos = 0;

                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

                                // Primeiro, obter total de eventos
                                Statement stmtTotal = conn.createStatement();
                                ResultSet rsTotal = stmtTotal.executeQuery("SELECT COUNT(*) AS total FROM evento");
                                if (rsTotal.next()) {
                                    totalEventos = rsTotal.getInt("total");
                                }
                                rsTotal.close();
                                stmtTotal.close();

                                String sql = "SELECT * FROM evento ORDER BY data_ev DESC LIMIT ? OFFSET ?";
                                pstmt = conn.prepareStatement(sql);
                                pstmt.setInt(1, eventosPorPagina);
                                pstmt.setInt(2, offset);
                                rs = pstmt.executeQuery();

                                while (rs.next()) {
                                    int id = rs.getInt("evento_id");
                                    String nome = rs.getString("nome_ev");
                                    String data = rs.getString("data_ev");
                                    String local = rs.getString("local_ev");
                                    boolean ativo = rs.getBoolean("evento_ativo");
                        %>
                        <tr>
                            <td><%= id %></td>
                            <td><%= nome %></td>
                            <td><%= data %></td>
                            <td><%= local %></td>
                            <td>
                                <div style="display: flex; gap: 5px;">
                                    <a href="edit_event.jsp?id=<%= id %>" class="btn btn-secondary btn-sm">Editar</a>
                                    <form method="post" action="change_event_status.jsp" style="display:inline;">
                                        <input type="hidden" name="id" value="<%= id %>" />
                                        <input type="hidden" name="novo_estado" value="<%= !ativo %>" />
                                        <button type="submit" class="btn btn-secondary btn-sm">
                                            <%= ativo ? "Ocultar" : "Exibir" %>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <%
                                }
                            } catch (Exception e) {
                                out.println("<tr><td colspan='5'>Erro ao carregar eventos: " + e.getMessage() + "</td></tr>");
                            } finally {
                                if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                                if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
                                if (conn != null) try { conn.close(); } catch (Exception ignored) {}
                            }

                            int totalPaginas = (int) Math.ceil((double) totalEventos / eventosPorPagina);
                        %>
                    </tbody>
                </table>
            </div>

            <div class="pagination mt-3">
                <%
                    if (paginaAtual > 1) {
                %>
                    <a href="show_event.jsp?pagina=<%= paginaAtual - 1 %>" class="btn btn-outline-primary">&laquo; Anterior</a>
                <%
                    } else {
                %>
                    <button class="btn btn-outline-secondary" disabled>&laquo; Anterior</button>
                <%
                    }
                    if (paginaAtual < totalPaginas) {
                %>
                    <a href="show_event.jsp?pagina=<%= paginaAtual + 1 %>" class="btn btn-outline-primary">Próxima &raquo;</a>
                <%
                    } else {
                %>
                    <button class="btn btn-outline-secondary" disabled>Próxima &raquo;</button>
                <%
                    }
                %>
            </div>

            <a href="new_event.jsp" class="btn btn-primary btn-style mt-3">Adicionar Evento</a>
        </main>
    </section>
</div>

<jsp:include page="footer.jsp" />

<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
