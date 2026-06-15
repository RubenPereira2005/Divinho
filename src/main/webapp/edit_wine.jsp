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

    String vinhoId = request.getParameter("id");
    String nome = "", tipo = "", pais = "", regiao = "", descricao = "", imagem = "";
    Float teor = null, precoCusto = null, precoVenda = null;
    Integer volume = null, ano = null, stock = 0;

    if (vinhoId != null && !vinhoId.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

            String sql = "SELECT * FROM vinho WHERE vinho_id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(vinhoId));
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                nome = rs.getString("nome_vinho");
                tipo = rs.getString("tipo_vinho");
                teor = rs.getFloat("teor_alcoolico");
                volume = rs.getInt("volume_ml");
                pais = rs.getString("pais_origem");
                regiao = rs.getString("regiao_vinho");
                ano = rs.getInt("ano_colheita");
                precoCusto = rs.getFloat("preco_custo");
                precoVenda = rs.getFloat("preco_venda");
                descricao = rs.getString("descricao");
                imagem = rs.getString("imagem");
                stock = rs.getInt("stock"); // <-- adicionado para pegar o stock
            } else {
%>
                <script>
                    alert("Vinho não encontrado.");
                    window.location.href = "list_wines.jsp";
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
                alert("Erro ao carregar vinho: <%= e.getMessage() %>");
                window.location.href = "list_wines.jsp";
            </script>
<%
        }
    } else {
%>
        <script>
            alert("ID de vinho inválido.");
            window.location.href = "list_wines.jsp";
        </script>
<%
    }
%>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Editar Vinho | Divinho</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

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
                <h2 class="title">Editar Vinho</h2>
                <ul class="breadcrumbs-custom-path mt-2">
                    <li><a href="admin.jsp">Home</a></li>
                    <li class="mx-2">/</li>
                    <li class="active">Vinhos</li>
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
                            <p class="mb-4">Atualize as informações do vinho conforme necessário.</p>
                            <form method="post" action="update_wine.jsp" enctype="multipart/form-data">
                                <input type="hidden" name="vinho_id" value="<%= vinhoId %>">
                                <div class="form-grid vertical">

                                    <label for="nome_vinho"><strong>Nome:</strong></label>
                                    <input type="text" name="nome_vinho" id="nome_vinho" value="<%= nome %>" required>

                                    <label for="tipo_vinho"><strong>Tipo:</strong></label>
                                    <input type="text" name="tipo_vinho" id="tipo_vinho" value="<%= tipo %>" required>

                                    <label for="teor_alcoolico"><strong>Teor Alcoólico (%):</strong></label>
                                    <input type="number" step="0.1" name="teor_alcoolico" id="teor_alcoolico" value="<%= teor %>" required>

                                    <label for="volume_ml"><strong>Volume (ml):</strong></label>
                                    <input type="number" name="volume_ml" id="volume_ml" value="<%= volume %>" required>

                                    <label for="pais_origem"><strong>País de Origem:</strong></label>
                                    <input type="text" name="pais_origem" id="pais_origem" value="<%= pais %>" required>

                                    <label for="regiao_vinho"><strong>Região:</strong></label>
                                    <input type="text" name="regiao_vinho" id="regiao_vinho" value="<%= regiao %>" required>

                                    <label for="ano_colheita"><strong>Ano da Colheita:</strong></label>
                                    <input type="number" name="ano_colheita" id="ano_colheita" value="<%= ano %>" required>

                                    <label for="preco_custo"><strong>Preço de Custo (€):</strong></label>
                                    <input type="number" step="0.01" name="preco_custo" id="preco_custo" value="<%= precoCusto %>" required>

                                    <label for="preco_venda"><strong>Preço de Venda (€):</strong></label>
                                    <input type="number" step="0.01" name="preco_venda" id="preco_venda" value="<%= precoVenda %>" required>

                                    <label for="stock"><strong>Stock (unidades):</strong></label>
                                    <input type="number" name="stock" id="stock" value="<%= stock %>" min="0" required>

                                    <label for="descricao"><strong>Descrição:</strong></label>
                                    <textarea name="descricao" id="descricao" rows="4"><%= descricao %></textarea>

                                    <label for="imagem"><strong>Imagem:</strong></label>
                                    <% if (imagem != null && !imagem.isEmpty()) { %>
                                        <p>Imagem atual: <%= imagem %></p>
                                        <img src="assets/images/<%= imagem %>" alt="Imagem do Vinho" style="max-width: 200px;"><br><br>
                                    <% } %>
                                    <input type="file" name="imagem" id="imagem" accept="image/*">
                                    <p><small>Se não quiser trocar a imagem, deixe este campo em branco.</small></p>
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
