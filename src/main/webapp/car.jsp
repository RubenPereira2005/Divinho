<%@ page import="java.sql.*"%>
<%@ page session="true"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String clienteID = (String) session.getAttribute("cliente_id");

if (clienteID == null) {
	response.sendRedirect("login.jsp");
	return;
}

Connection conn = null;
PreparedStatement stmt = null;
ResultSet rs = null;

double subtotal = 0.0;
double custosEnvio = 12.0;
double total = 0.0;

String mensagemErro = null;
boolean podeFinalizar = true;

// Verificação de stock após submit
if ("POST".equalsIgnoreCase(request.getMethod())) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

        String getCarrinhoSQL = "SELECT carrinho_id FROM carrinho WHERE cliente_id = ?";
        stmt = conn.prepareStatement(getCarrinhoSQL);
        stmt.setString(1, clienteID);
        rs = stmt.executeQuery();

        String carrinhoID = null;
        if (rs.next()) {
            carrinhoID = rs.getString("carrinho_id");
        }

        rs.close();
        stmt.close();

        if (carrinhoID != null) {
            String verificaStockSQL = "SELECT v.nome_vinho, v.stock FROM carrinho_item ci JOIN vinho v ON ci.vinho_id = v.vinho_id WHERE ci.carrinho_id = ?";
            stmt = conn.prepareStatement(verificaStockSQL);
            stmt.setString(1, carrinhoID);
            rs = stmt.executeQuery();

            while (rs.next()) {
                String nomeVinho = rs.getString("nome_vinho");
                int stock = rs.getInt("stock");
                if (stock <= 0) {
                    mensagemErro = "Não foi possível finalizar a encomenda. O produto \"" + nomeVinho + "\" está indisponível.";
                    podeFinalizar = false;
                    break;
                }
            }

            rs.close();
            stmt.close();
        }

        if (podeFinalizar) {
            response.sendRedirect("finalize_order.jsp");
            return;
        }

    } catch (Exception e) {
        mensagemErro = "Erro ao verificar o stock: " + e.getMessage();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
}
%>

<!DOCTYPE html>
<html lang="pt">
<head>
<meta charset="UTF-8">
<title>Carrinho - Divinho</title>
<link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body>

	<%@ include file="header.jsp"%>

	<section class="w3l-about-breadcrumb">
		<div class="breadcrumb-bg breadcrumb-bg-about py-sm-5 pt-5 pb-4">
			<div class="container pt-lg-5 pt-md-3 py-lg-4 pb-md-3">
				<h2 class="title">Carrinho</h2>
				<ul class="breadcrumbs-custom-path mt-2">
					<li><a href="index.jsp">Home</a></li>
					<li class="mx-2">/</li>
					<li class="active">Carrinho</li>
				</ul>
			</div>
		</div>
	</section>

	<div class="w3l-faq-block py-5" id="faq">
		<div class="container py-lg-5">
			<div class="row">
				<div class="col-lg-6 pr-lg-5">
					<div class="accordion">
						<%
						try {
							Class.forName("com.mysql.cj.jdbc.Driver");
							conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

							// Buscar o ID do carrinho
							String getCarrinhoSQL = "SELECT carrinho_id FROM carrinho WHERE cliente_id = ?";
							stmt = conn.prepareStatement(getCarrinhoSQL);
							stmt.setString(1, clienteID);
							rs = stmt.executeQuery();

							String carrinhoID = null;
							if (rs.next()) {
								carrinhoID = rs.getString("carrinho_id");
							}

							rs.close();
							stmt.close();

							if (carrinhoID != null) {
								String sql = "SELECT v.nome_vinho, ci.quantidade, v.preco_venda, v.vinho_id " +
											 "FROM carrinho_item ci " +
											 "JOIN vinho v ON ci.vinho_id = v.vinho_id " +
											 "WHERE ci.carrinho_id = ?";

								stmt = conn.prepareStatement(sql);
								stmt.setString(1, carrinhoID);
								rs = stmt.executeQuery();

								while (rs.next()) {
									String nome = rs.getString("nome_vinho");
									int quantidade = rs.getInt("quantidade");
									double preco = rs.getDouble("preco_venda");
									int vinhoId = rs.getInt("vinho_id");

									subtotal += quantidade * preco;
						%>
						<div class="accordion-item">
							<button type="button" aria-expanded="false">
								<span class="accordion-title">
									<a href="wine_profile.jsp?id=<%=vinhoId%>" onclick="event.stopPropagation()"><%=nome%></a>
								</span>
								<span class="icon" aria-hidden="true"></span>
							</button>
							<div class="accordion-content">
								<p>
									<strong>Quantidade:</strong> <%=quantidade%><br>
									<a href="add_car.jsp?id=<%=vinhoId%>" class="btn btn-news mt-2">Adicionar</a>
									<a href="remove_car.jsp?id=<%=vinhoId%>" class="btn btn-news mt-2">Remover</a>
								</p>
							</div>
						</div>
						<%
								}
							} else {
						%>
						<p>O utilizador não tem carrinho associado.</p>
						<%
							}

						} catch (Exception e) {
						%>
						<p>Erro ao carregar carrinho: <%=e.getMessage()%></p>
						<%
						} finally {
							if (rs != null) try { rs.close(); } catch (SQLException e) {}
							if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
							if (conn != null) try { conn.close(); } catch (SQLException e) {}
						}

						total = subtotal + custosEnvio;
						%>
					</div>
				</div>

				<div class="col-lg-6 mt-lg-0 mt-sm-5 mt-4">
					<form method="post">
						<button type="submit" class="btn btn-style btn-primary">Finalizar encomenda</button>
					</form>
					<% if (mensagemErro != null) { %>
						<p style="color: red; margin-top: 10px;"><%= mensagemErro %></p>
					<% } %>
					<p class="mt-4">
						<strong>Subtotal:</strong> <%=String.format("%.2f", subtotal)%>€<br>
						<strong>Custos de envio:</strong> <%=String.format("%.2f", custosEnvio)%>€<br>
						<strong>Total:</strong> <%=String.format("%.2f", total)%>€<br>
					</p>
				</div>
			</div>
		</div>
	</div>

	<%@ include file="footer.jsp"%>

	<script src="assets/js/jquery-3.3.1.min.js"></script>
	<script src="assets/js/bootstrap.min.js"></script>
	<script>
		document.addEventListener('DOMContentLoaded', function () {
			const accordionButtons = document.querySelectorAll('.accordion button');

			accordionButtons.forEach(button => {
				button.addEventListener('click', () => {
					const expanded = button.getAttribute('aria-expanded') === 'true';
					accordionButtons.forEach(btn => {
						btn.setAttribute('aria-expanded', 'false');
						btn.nextElementSibling.style.maxHeight = null;
					});

					if (!expanded) {
						button.setAttribute('aria-expanded', 'true');
						const content = button.nextElementSibling;
						content.style.maxHeight = content.scrollHeight + "px";
					}
				});
			});

			document.querySelectorAll('.accordion-content').forEach(c => c.style.maxHeight = null);
		});
	</script>

</body>
</html>
