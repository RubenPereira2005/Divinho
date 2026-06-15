<%@ page pageEncoding="UTF-8"%>
<%@ page import="java.io.*, java.sql.*, java.util.*"%>
<%@ page
	import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*"%>
<%@ page session="true"%>
<%
request.setCharacterEncoding("UTF-8");

String clienteID = (String) session.getAttribute("cliente_id");
if (clienteID == null) {
	response.sendRedirect("login.jsp");
	return;
}

String pastaImagens = application.getRealPath("/") + "assets/images";
File uploadDir = new File(pastaImagens);
if (!uploadDir.exists())
	uploadDir.mkdirs();

String nome = "", morada = "", email = "", contacto = "", imagem = "assets/images/default.png";

String url = "jdbc:mysql://localhost:3306/divinhodb";
String user = "root";
String password = "ruben05";

Connection conn = null;
PreparedStatement stmt = null;
ResultSet rs = null;

boolean imagemAtualizada = false;
try {
	if (ServletFileUpload.isMultipartContent(request)) {
		DiskFileItemFactory factory = new DiskFileItemFactory();
		ServletFileUpload upload = new ServletFileUpload(factory);
		List<FileItem> items = upload.parseRequest(request);

		String nomeImagemUnico = null;

		for (FileItem item : items) {
	if (!item.isFormField() && item.getName() != null && !item.getName().isEmpty()) {
		String extensao = item.getName().substring(item.getName().lastIndexOf("."));
		nomeImagemUnico = System.currentTimeMillis() + extensao;
		File arquivoImagem = new File(pastaImagens + File.separator + nomeImagemUnico);
		item.write(arquivoImagem);

		Class.forName("com.mysql.cj.jdbc.Driver");
		conn = DriverManager.getConnection(url, user, password);
		stmt = conn.prepareStatement("UPDATE cliente SET imagem_cl = ? WHERE cliente_id = ?");
		stmt.setString(1, nomeImagemUnico);
		stmt.setString(2, clienteID);
		stmt.executeUpdate();
		imagemAtualizada = true;
	}
		}
	}
} catch (Exception e) {
	e.printStackTrace();
} finally {
	try {
		if (stmt != null)
	stmt.close();
		if (conn != null)
	conn.close();
	} catch (Exception e) {
		e.printStackTrace();
	}
}

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	conn = DriverManager.getConnection(url, user, password);
	stmt = conn.prepareStatement("SELECT * FROM cliente WHERE cliente_id = ?");
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	if (rs.next()) {
		nome = rs.getString("nome_cl");
		morada = rs.getString("morada_cl");
		email = rs.getString("email_cl");
		contacto = rs.getString("contacto_cl");
		String imgFromDb = rs.getString("imagem_cl");
		if (imgFromDb != null && !imgFromDb.trim().isEmpty()) {
	imagem = "assets/images/" + imgFromDb;
		}
	}
} catch (Exception e) {
	e.printStackTrace();
} finally {
	try {
		if (rs != null)
	rs.close();
		if (stmt != null)
	stmt.close();
		if (conn != null)
	conn.close();
	} catch (SQLException e) {
		e.printStackTrace();
	}
}

// Estatísticas de vinho
int pctTinto = 0, pctBranco = 0, pctVerde = 0, pctRose = 0, pctEspumante = 0;
Map<String, Integer> tipoContagem = new HashMap<>();
int totalVinhosComprados = 0;

List<String> topPaises = new ArrayList<>();
double totalGasto = 0.0;
List<String> vinhosFavoritos = new ArrayList<>();

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	conn = DriverManager.getConnection(url, user, password);

	// Tipos de vinhos
	String queryTipos = "SELECT v.tipo_vinho, SUM(ei.quantidade) AS total FROM Encomenda e JOIN Encomenda_Item ei ON e.encomenda_id = ei.encomenda_id JOIN Vinho v ON ei.vinho_id = v.vinho_id WHERE e.cliente_id = ? GROUP BY v.tipo_vinho";
	stmt = conn.prepareStatement(queryTipos);
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	while (rs.next()) {
		String tipo = rs.getString("tipo_vinho");
		int quantidade = rs.getInt("total");
		tipoContagem.put(tipo, quantidade);
		totalVinhosComprados += quantidade;
	}
	rs.close();
	stmt.close();

	// Top 3 países
	String queryPaises = "SELECT v.pais_origem, SUM(ei.quantidade) AS total FROM Encomenda e JOIN Encomenda_Item ei ON e.encomenda_id = ei.encomenda_id JOIN Vinho v ON ei.vinho_id = v.vinho_id WHERE e.cliente_id = ? GROUP BY v.pais_origem ORDER BY total DESC LIMIT 3";
	stmt = conn.prepareStatement(queryPaises);
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	while (rs.next()) {
		topPaises.add(rs.getString("pais_origem"));
	}
	rs.close();
	stmt.close();

	// Total gasto
	String queryGasto = "SELECT SUM(ei.preco_unitario * ei.quantidade) AS totalGasto FROM Encomenda e JOIN Encomenda_Item ei ON e.encomenda_id = ei.encomenda_id WHERE e.cliente_id = ?";
	stmt = conn.prepareStatement(queryGasto);
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	if (rs.next()) {
		totalGasto = rs.getDouble("totalGasto");
	}
	rs.close();
	stmt.close();

	// Vinhos favoritos
	String queryFavoritos = "SELECT v.nome_vinho FROM Encomenda e JOIN Encomenda_Item ei ON e.encomenda_id = ei.encomenda_id JOIN Vinho v ON ei.vinho_id = v.vinho_id WHERE e.cliente_id = ? GROUP BY v.nome_vinho ORDER BY SUM(ei.quantidade) DESC LIMIT 3";
	stmt = conn.prepareStatement(queryFavoritos);
	stmt.setString(1, clienteID);
	rs = stmt.executeQuery();
	while (rs.next()) {
		vinhosFavoritos.add(rs.getString("nome_vinho"));
	}

} catch (Exception e) {
	e.printStackTrace();
} finally {
	try {
		if (rs != null)
	rs.close();
		if (stmt != null)
	stmt.close();
		if (conn != null)
	conn.close();
	} catch (SQLException e) {
		e.printStackTrace();
	}
}

if (totalVinhosComprados > 0) {
	pctTinto = (int) Math.round((tipoContagem.getOrDefault("Tinto", 0) * 100.0) / totalVinhosComprados);
	pctBranco = (int) Math.round((tipoContagem.getOrDefault("Branco", 0) * 100.0) / totalVinhosComprados);
	pctVerde = (int) Math.round((tipoContagem.getOrDefault("Verde", 0) * 100.0) / totalVinhosComprados);
	pctRose = (int) Math.round((tipoContagem.getOrDefault("Rosé", 0) * 100.0) / totalVinhosComprados);
	pctEspumante = (int) Math.round((tipoContagem.getOrDefault("Espumante", 0) * 100.0) / totalVinhosComprados);
}
%>
<!DOCTYPE html>
<html lang="pt">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>Perfil - Divinho</title>
<link
	href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="assets/css/style-starter.css">
<style>
.profile-pic {
	width: 250px;
	height: 250px;
	object-fit: cover;
	border-radius: 50%;
	border: 2px solid #ccc;
	cursor: pointer;
	transition: transform 0.3s ease;
}

.profile-pic:hover {
	transform: scale(1.05);
}
</style>
</head>
<body>

	<jsp:include page="header.jsp" />

	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Perfil pessoal</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="index.jsp">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Perfil</li>
				</ul>
			</div>
		</div>
	</section>

	<section class="w3l-servicesblock py-5" id="services">
		<div class="container py-lg-5 py-md-4 py-2">
			<div class="row">
				<div class="col-lg-6 left-wthree-img mt-lg-0 mt-5 text-center">
					<form action="profile.jsp" method="post"
						enctype="multipart/form-data">
						<label for="uploadImagem"> <img src="<%=imagem%>"
							alt="Imagem de perfil" class="profile-pic" id="previewImagem">
						</label> <input type="file" id="uploadImagem" name="imagem"
							style="display: none;" accept="image/*"
							onchange="this.form.submit();">
					</form>
				</div>
				<div class="col-lg-6 about-right-faq align-self">
					<h3 class="title-big">
						Olá,
						<%=nome%>!
					</h3>
					<p class="mt-lg-4 mt-3 mb-lg-5 mb-4">
						<strong>Email:</strong>
						<%=email%><br> <strong>Contacto:</strong>
						<%=contacto%><br> <strong>Morada:</strong>
						<%=morada%><br> <br>
					</p>
				</div>
			</div>
		</div>
	</section>

	<section class="w3l-servicesblock w3l-servicesblock1 py-5"
		id="services">
		<div class="container py-lg-5 py-md-4 py-2">
			<h3 class="title-big text-center mb-5">Estatísticas pessoais</h3>
			<div class="row">
				<div class="col-lg-6 align-self pr-lg-4">
					<h3 class="title-left">Vinhos comprados por tipo:</h3>
					<br>

					<%-- Tinto --%>
					<div class="progress-info">
						<h6 class="progress-tittle">
							Tinto <span><%=pctTinto%>%</span>
						</h6>
						<div class="progress">
							<div class="progress-bar progress-bar-striped"
								style="width: <%=pctTinto%>%;" aria-valuenow="<%=pctTinto%>"
								aria-valuemin="0" aria-valuemax="100"></div>
						</div>
					</div>

					<%-- Branco --%>
					<div class="progress-info">
						<h6 class="progress-tittle">
							Branco <span><%=pctBranco%>%</span>
						</h6>
						<div class="progress">
							<div class="progress-bar progress-bar-striped"
								style="width: <%=pctBranco%>%;" aria-valuenow="<%=pctBranco%>"
								aria-valuemin="0" aria-valuemax="100"></div>
						</div>
					</div>

					<%-- Verde --%>
					<div class="progress-info">
						<h6 class="progress-tittle">
							Verde <span><%=pctVerde%>%</span>
						</h6>
						<div class="progress">
							<div class="progress-bar progress-bar-striped"
								style="width: <%=pctVerde%>%;" aria-valuenow="<%=pctVerde%>"
								aria-valuemin="0" aria-valuemax="100"></div>
						</div>
					</div>

					<%-- Rosé --%>
					<div class="progress-info">
						<h6 class="progress-tittle">
							Rosé <span><%=pctRose%>%</span>
						</h6>
						<div class="progress">
							<div class="progress-bar progress-bar-striped"
								style="width: <%=pctRose%>%;" aria-valuenow="<%=pctRose%>"
								aria-valuemin="0" aria-valuemax="100"></div>
						</div>
					</div>

					<%-- Espumante --%>
					<div class="progress-info">
						<h6 class="progress-tittle">
							Espumante <span><%=pctEspumante%>%</span>
						</h6>
						<div class="progress">
							<div class="progress-bar progress-bar-striped"
								style="width: <%=pctEspumante%>%;"
								aria-valuenow="<%=pctEspumante%>" aria-valuemin="0"
								aria-valuemax="100"></div>
						</div>
					</div>
				</div>
				<div class="col-lg-6 mt-lg-0 mt-5 pl-lg-4">
					<h3 class="title-left">Total de vinhos comprados</h3>
					<p class="mt-md-4 mt-3">
						<strong>Garrafas no total:</strong>
						<%=totalVinhosComprados%><br> <strong>Top 3 países:</strong>
						<%=String.join(", ", topPaises)%><br> <strong>Total
							gasto em vinhos:</strong>
						<%=String.format("%.2f€", totalGasto)%><br> <strong>Vinhos
							favoritos:</strong>
						<%=String.join(", ", vinhosFavoritos)%>
					</p>
				</div>

			</div>
		</div>
	</section>

	<jsp:include page="footer.jsp" />

	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/bootstrap.min.js"></script>
	<script>
		document
				.getElementById('uploadImagem')
				.addEventListener(
						'change',
						function(e) {
							if (e.target.files && e.target.files[0]) {
								const reader = new FileReader();
								reader.onload = function(e) {
									document.getElementById('previewImagem').src = e.target.result;
								}
								reader.readAsDataURL(e.target.files[0]);
							}
						});
	</script>
</body>
</html>
