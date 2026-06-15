<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ page import="java.io.*, java.sql.*, java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    request.setCharacterEncoding("UTF-8");

    String vinhoId = null;
    String nome = null, tipo = null, pais = null, regiao = null, descricao = null;
    Float teor = null, precoCusto = null, precoVenda = null;
    Integer volume = null, ano = null, stock = null;
    String nomeImagemUnico = null;

    // Define o caminho da pasta de imagens
    String pastaImagens = application.getRealPath("/") + "assets/images";
    File uploadDir = new File(pastaImagens);
    if (!uploadDir.exists()) {
        uploadDir.mkdirs();
    }

    try {
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(request);

        // Processa os campos do formulário
        for (FileItem item : items) {
            if (item.isFormField()) {
                String fieldName = item.getFieldName();
                String value = item.getString("UTF-8");

                switch (fieldName) {
                    case "vinho_id": vinhoId = value; break;
                    case "nome_vinho": nome = value; break;
                    case "tipo_vinho": tipo = value; break;
                    case "teor_alcoolico": teor = Float.parseFloat(value); break;
                    case "volume_ml": volume = Integer.parseInt(value); break;
                    case "pais_origem": pais = value; break;
                    case "regiao_vinho": regiao = value; break;
                    case "ano_colheita": ano = Integer.parseInt(value); break;
                    case "preco_custo": precoCusto = Float.parseFloat(value); break;
                    case "preco_venda": precoVenda = Float.parseFloat(value); break;
                    case "stock": stock = Integer.parseInt(value); break;
                    case "descricao": descricao = value; break;
                }
            } else {
                String nomeOriginal = new File(item.getName()).getName();
                if (nomeOriginal != null && !nomeOriginal.isEmpty()) {
                    String extensao = nomeOriginal.substring(nomeOriginal.lastIndexOf("."));
                    nomeImagemUnico = System.currentTimeMillis() + extensao;
                    File caminhoImagem = new File(uploadDir, nomeImagemUnico);
                    item.write(caminhoImagem);
                }
            }
        }

        if (vinhoId == null || vinhoId.isEmpty()) {
%>
            <script>
                alert("ID do vinho não fornecido.");
                window.history.back();
            </script>
<%
            return;
        }

        // Atualizar o vinho no banco de dados
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05")) {
            String sql;
            if (nomeImagemUnico != null) {
                sql = "UPDATE vinho SET nome_vinho=?, tipo_vinho=?, teor_alcoolico=?, volume_ml=?, pais_origem=?, regiao_vinho=?, ano_colheita=?, preco_custo=?, preco_venda=?, stock=?, descricao=?, imagem=? WHERE vinho_id=?";
            } else {
                sql = "UPDATE vinho SET nome_vinho=?, tipo_vinho=?, teor_alcoolico=?, volume_ml=?, pais_origem=?, regiao_vinho=?, ano_colheita=?, preco_custo=?, preco_venda=?, stock=?, descricao=? WHERE vinho_id=?";
            }

            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, nome);
                pstmt.setString(2, tipo);
                pstmt.setFloat(3, teor);
                pstmt.setInt(4, volume);
                pstmt.setString(5, pais);
                pstmt.setString(6, regiao);
                pstmt.setInt(7, ano);
                pstmt.setFloat(8, precoCusto);
                pstmt.setFloat(9, precoVenda);
                pstmt.setInt(10, stock);
                pstmt.setString(11, descricao);

                if (nomeImagemUnico != null) {
                    pstmt.setString(12, nomeImagemUnico);
                    pstmt.setInt(13, Integer.parseInt(vinhoId));
                } else {
                    pstmt.setInt(12, Integer.parseInt(vinhoId));
                }

                pstmt.executeUpdate();
            }
        }
%>
        <script>
            window.location.href = "show_wine.jsp";
        </script>
<%
    } catch (Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("Erro ao atualizar vinho: <%= e.getMessage() %>");
            window.history.back();
        </script>
<%
    }
%>
