
<%
// Verificar se o empregado está autenticado
String empregadoId = (String) session.getAttribute("empregado_id");
if (empregadoId == null) {
	response.sendRedirect("login_admin.jsp");
	return;
}
%>

<%@ page import="java.sql.*"%>
<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%
int encomendasPorPagina = 10;
int paginaAtual = 1;
if (request.getParameter("pagina") != null) {
	paginaAtual = Integer.parseInt(request.getParameter("pagina"));
}
int offset = (paginaAtual - 1) * encomendasPorPagina;
%>
<!DOCTYPE html>
<html lang="pt">
<head>
<meta charset="UTF-8">
<title>Encomendas</title>
<link
	href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

	<jsp:include page="header_admin.jsp" />

	<!-- Breadcrumb -->
	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Encomendas</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="admin.jsp">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Encomendas</li>
				</ul>
			</div>
		</div>
	</section>

	<!-- Tabela de Encomendas -->
	<div class="w3l-news" id="news">
		<section id="grids5-block" class="py-5">
			<main class="container mt-5">
				<h2 class="mb-4">Tabela de Encomendas</h2>
				<div class="table-responsive">
					<table class="table table-bordered table-striped table-hover">
						<thead class="thead-dark">
							<tr>
								<th>#</th>
								<th>Cliente</th>
								<th>Empregado</th>
								<th>Data</th>
								<th>Custo Envio (€)</th>
								<th>Total (€)</th>
								<th>Estado</th>
								<th>Itens</th>
							</tr>
						</thead>
						<tbody>
							<%
							Connection conn = null;
							PreparedStatement pstmt = null;
							ResultSet rs = null;
							int totalEncomendas = 0;

							try {
								Class.forName("com.mysql.cj.jdbc.Driver");
								conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

								// Contar total de encomendas
								Statement stmtTotal = conn.createStatement();
								ResultSet rsTotal = stmtTotal.executeQuery("SELECT COUNT(*) AS total FROM Encomenda");
								if (rsTotal.next()) {
									totalEncomendas = rsTotal.getInt("total");
								}
								rsTotal.close();
								stmtTotal.close();

								// Buscar encomendas com paginação
								String sql = "SELECT * FROM Encomenda ORDER BY data_encomenda DESC LIMIT ? OFFSET ?";
								pstmt = conn.prepareStatement(sql);
								pstmt.setInt(1, encomendasPorPagina);
								pstmt.setInt(2, offset);
								rs = pstmt.executeQuery();

								while (rs.next()) {
									int id = rs.getInt("encomenda_id");
									String cliente = rs.getString("cliente_id");
									String empregado = rs.getString("empregado_id");
									String data = rs.getString("data_encomenda");
									float custoEnvio = rs.getFloat("custo_envio");
									float total = rs.getFloat("total_encomenda");
									String estado = rs.getString("estado");
							%>
							<tr>
								<td><%=id%></td>
								<td><%=cliente%></td>
								<td><%=empregado%></td>
								<td><%=data%></td>
								<td><%=String.format("%.2f", custoEnvio)%></td>
								<td><%=String.format("%.2f", total)%></td>
								<td><%=estado%></td>
								<td><a href="show_order_items.jsp?encomenda_id=<%=id%>"
									class="btn btn-secondary btn-sm">Ver Itens</a></td>
							</tr>
							<%
							}
							} catch (Exception e) {
							out.println("<tr><td colspan='8'>Erro ao carregar encomendas: " + e.getMessage() + "</td></tr>");
							} finally {
							if (rs != null)
							try {
								rs.close();
							} catch (Exception ignored) {
							}
							if (pstmt != null)
							try {
								pstmt.close();
							} catch (Exception ignored) {
							}
							if (conn != null)
							try {
								conn.close();
							} catch (Exception ignored) {
							}
							}

							int totalPaginas = (int) Math.ceil((double) totalEncomendas / encomendasPorPagina);
							%>
						</tbody>
					</table>
				</div>

				<!-- Paginação -->
				<div class="pagination mt-3">
					<%
					if (paginaAtual > 1) {
					%>
					<a href="show_order.jsp?pagina=<%=paginaAtual - 1%>"
						class="btn btn-outline-primary">&laquo; Anterior</a>
					<%
					} else {
					%>
					<button class="btn btn-outline-secondary" disabled>&laquo;
						Anterior</button>
					<%
					}
					if (paginaAtual < totalPaginas) {
					%>
					<a href="show_order.jsp?pagina=<%=paginaAtual + 1%>"
						class="btn btn-outline-primary">Próxima &raquo;</a>
					<%
					} else {
					%>
					<button class="btn btn-outline-secondary" disabled>Próxima
						&raquo;</button>
					<%
					}
					%>
				</div>

			</main>
		</section>
	</div>

	<jsp:include page="footer.jsp" />

	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/bootstrap.min.js"></script>
</body>
</html>
