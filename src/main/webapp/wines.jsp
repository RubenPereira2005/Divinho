<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!doctype html>
<html lang="pt">

<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>Divinho</title>
<link
	href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">

<style>
/* Garante visibilidade dos checkboxes */
.form-check-input {
	appearance: auto;
	-webkit-appearance: checkbox;
	width: 1rem;
	height: 1rem;
	margin-top: 0.25rem;
	margin-right: 0.5rem;
	vertical-align: middle;
	accent-color: #371010; /* cor vinho */
}

.form-check-label {
	vertical-align: middle;
	color: #212529;
	font-size: 1rem;
}

/* Para o slider (preço) visível */
input[type=range] {
	width: 100%;
	height: 6px;
	background: #ddd;
	border-radius: 5px;
	outline: none;
	accent-color: #371010;
}

.btn-primary {
	color: white !important;
	background-color: #371010 !important;
	border-color: #371010 !important;
}
</style>

</head>

<body>

	<jsp:include page="header.jsp" />

	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Adega</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="index.html">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Adega</li>
				</ul>
			</div>
		</div>
	</section>

	<div class="w3l-news" id="news">
		<section id="grids5-block" class="py-5">
			<div class="container py-lg-5 py-md-4 py-2">

				<%
				String search = request.getParameter("search");
				String precoMaxParam = request.getParameter("precoMax");
				String[] alcoolRangeParams = request.getParameterValues("alcoolRange");
				String[] tiposSelecionados = request.getParameterValues("tipo");

				String titulo = "Todos os Vinhos Ativos";

				if (search != null && !search.trim().isEmpty()) {
					titulo = "Resultados ativos para: " + search;
				} else if (tiposSelecionados != null && tiposSelecionados.length > 0) {
					String tipos = String.join(", ", tiposSelecionados);
					titulo = "Vinho " + tipos;
				}
				%>

				<!-- Tipo de vinho original (para o redefinir filtros) -->
				<%
				String tipoOriginal = request.getParameter("tipoOriginal");

				// Se não veio via hidden, e só tem um tipo selecionado, considera esse como original
				if (tipoOriginal == null && tiposSelecionados != null && tiposSelecionados.length == 1) {
					tipoOriginal = tiposSelecionados[0];
				}
				%>


				<h3 class="title-big text-center mb-4"><%=titulo%></h3>

				<div class="row">
					<!-- Sidebar de Filtros -->
					<div class="col-lg-3 mb-4 filtros-container">
						<h4>Filtros</h4>
						<form id="filtrosForm" method="get" action="wines.jsp">

							<!-- Tipo de vinho original (para o redefinir filtros) -->
							<%
							if (tipoOriginal != null) {
							%>
							<input type="hidden" name="tipoOriginal"
								value="<%=tipoOriginal%>">
							<%
							}
							%>

							<div class="mb-4">
								<label for="priceRange">Preço até (€)</label> <input
									type="range" id="priceRange" name="precoMax" min="0" max="300"
									step="1"
									value="<%=precoMaxParam != null ? precoMaxParam : "300"%>"
									oninput="priceOutput.value = priceRange.value">
								<div>
									<output id="priceOutput"><%=precoMaxParam != null ? precoMaxParam : "300"%></output>
									€
								</div>
							</div>

							<div class="mb-4">
								<label>Teor Alcoólico (%)</label>
								<div class="checkbox-group">
									<div class="form-check">
										<input class="form-check-input" type="checkbox"
											name="alcoolRange" value="0-5" id="alc1"
											<%=alcoolRangeParams != null && java.util.Arrays.asList(alcoolRangeParams).contains("0-5") ? "checked" : ""%>>
										<label class="form-check-label" for="alc1">0–5%</label>
									</div>
									<div class="form-check">
										<input class="form-check-input" type="checkbox"
											name="alcoolRange" value="6-10" id="alc2"
											<%=alcoolRangeParams != null && java.util.Arrays.asList(alcoolRangeParams).contains("6-10") ? "checked" : ""%>>
										<label class="form-check-label" for="alc2">6–10%</label>
									</div>
									<div class="form-check">
										<input class="form-check-input" type="checkbox"
											name="alcoolRange" value="11-15" id="alc3"
											<%=alcoolRangeParams != null && java.util.Arrays.asList(alcoolRangeParams).contains("11-15") ? "checked" : ""%>>
										<label class="form-check-label" for="alc3">11–15%</label>
									</div>
									<div class="form-check">
										<input class="form-check-input" type="checkbox"
											name="alcoolRange" value="16-20" id="alc4"
											<%=alcoolRangeParams != null && java.util.Arrays.asList(alcoolRangeParams).contains("16-20") ? "checked" : ""%>>
										<label class="form-check-label" for="alc4">16–20%</label>
									</div>
								</div>
							</div>

							<div class="mb-4">
								<label>Tipo de Vinho</label>
								<%
								String[] tiposDisponiveis = {"Tinto", "Branco", "Verde", "Rosé", "Espumante"};
								for (int i = 0; i < tiposDisponiveis.length; i++) {
									String tipo = tiposDisponiveis[i];
								%>
								<div class="form-check">
									<input class="form-check-input" type="checkbox" name="tipo"
										value="<%=tipo%>" id="tipo<%=i%>"
										<%=tiposSelecionados != null && java.util.Arrays.asList(tiposSelecionados).contains(tipo) ? "checked" : ""%>>
									<label class="form-check-label" for="tipo<%=i%>"><%=tipo%></label>
								</div>
								<%
								}
								%>
							</div>



							<button type="submit" class="btn btn-primary w-100 mb-2">Aplicar
								Filtros</button>

							<%
							String urlReset = "wines.jsp";
							if (tipoOriginal != null) {
								urlReset += "?tipo=" + tipoOriginal;
							}
							%>
							<a href="<%=urlReset%>" class="btn btn-outline-secondary w-100">Redefinir
								Filtros</a>

						</form>

					</div>

					<!-- Lista de Vinhos -->
					<div class="col-lg-9">
						<div class="row">

							<%
							String url = "jdbc:mysql://localhost:3306/divinhodb";
							String user = "root";
							String password = "ruben05";

							Connection conn = null;
							PreparedStatement pstmt = null;
							ResultSet rs = null;

							try {
								Class.forName("com.mysql.cj.jdbc.Driver");
								conn = DriverManager.getConnection(url, user, password);

								StringBuilder query = new StringBuilder("SELECT * FROM Vinho WHERE vinho_ativo = 1");

								if (search != null && !search.trim().isEmpty()) {
									query.append(" AND nome_vinho LIKE ?");
								}
								if (precoMaxParam != null) {
									query.append(" AND preco_venda <= ?");
								}

								if (alcoolRangeParams != null && alcoolRangeParams.length > 0) {
									query.append(" AND (");
									for (int i = 0; i < alcoolRangeParams.length; i++) {
								String[] bounds = alcoolRangeParams[i].split("-");
								query.append("(teor_alcoolico >= ? AND teor_alcoolico <= ?)");
								if (i < alcoolRangeParams.length - 1)
									query.append(" OR ");
									}
									query.append(")");
								}

								if (tiposSelecionados != null && tiposSelecionados.length > 0) {
									query.append(" AND tipo_vinho IN (");
									for (int i = 0; i < tiposSelecionados.length; i++) {
								query.append("?");
								if (i < tiposSelecionados.length - 1)
									query.append(",");
									}
									query.append(")");
								}

								pstmt = conn.prepareStatement(query.toString());

								int paramIndex = 1;
								if (search != null && !search.trim().isEmpty()) {
									pstmt.setString(paramIndex++, "%" + search + "%");
								}
								if (precoMaxParam != null) {
									pstmt.setDouble(paramIndex++, Double.parseDouble(precoMaxParam));
								}
								if (alcoolRangeParams != null && alcoolRangeParams.length > 0) {
									for (String range : alcoolRangeParams) {
								String[] bounds = range.split("-");
								pstmt.setDouble(paramIndex++, Double.parseDouble(bounds[0]));
								pstmt.setDouble(paramIndex++, Double.parseDouble(bounds[1]));
									}
								}
								if (tiposSelecionados != null && tiposSelecionados.length > 0) {
									for (String tipo : tiposSelecionados) {
								pstmt.setString(paramIndex++, tipo);
									}
								}

								rs = pstmt.executeQuery();
								boolean hasResults = false;

								while (rs.next()) {
									hasResults = true;
							%>

							<div class="col-lg-4 col-md-6 mt-md-0 mt-sm-4 mb-4">
								<div class="grids5-info">
									<a href="wine_profile.jsp?id=<%=rs.getInt("vinho_id")%>"
										class="d-block zoom"> <img
										src="assets/images/<%= rs.getString("imagem") %>"
										alt="<%=rs.getString("nome_vinho")%>"
										class="img-fluid news-image" />
									</a>
									<div class="blog-info">
										<h4>
											<a href="wine_profile.jsp?id=<%=rs.getInt("vinho_id")%>">
												<%=rs.getString("nome_vinho")%>
											</a>
										</h4>
										<p><%=rs.getString("descricao")%></p>
										<p>
											<strong>Preço:</strong> €<%=rs.getDouble("preco_venda")%></p>
										<p>
											<strong>Teor Alcoólico:</strong>
											<%=rs.getDouble("teor_alcoolico")%>
											%
										</p>
									</div>
								</div>
							</div>

							<%
							}

							if (!hasResults) {
							%>
							<div class="col-12 text-center">
								<p>Nenhum vinho ativo encontrado com esses critérios.</p>
							</div>
							<%
							}
							} catch (Exception e) {
							out.println("<p class='text-danger'>Erro ao acessar base de dados: " + e.getMessage() + "</p>");
							} finally {
							try {
							if (rs != null)
								rs.close();
							} catch (Exception ignored) {
							}
							try {
							if (pstmt != null)
								pstmt.close();
							} catch (Exception ignored) {
							}
							try {
							if (conn != null)
								conn.close();
							} catch (Exception ignored) {
							}
							}
							%>

						</div>
					</div>
				</div>

			</div>
		</section>
	</div>

	<jsp:include page="footer.jsp" />

	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/theme-change.js"></script>
	<script src="assets/js/owl.carousel.js"></script>
	<script src="assets/js/bootstrap.min.js"></script>
	<script>
		$(document).ready(function() {
			$("#owl-demo1").owlCarousel({
				loop : true,
				nav : false,
				margin : 50,
				responsive : {
					0 : {
						items : 1
					},
					992 : {
						items : 2
					}
				}
			});
		});
	</script>

</body>
</html>
