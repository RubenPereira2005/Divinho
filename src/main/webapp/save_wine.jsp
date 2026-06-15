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

    // Variáveis do formulário
    String nome_vinho = null;
    String tipo_vinho = null;
    Float teor_alcoolico = null;
    Integer volume_ml = null;
    String pais_origem = null;
    String regiao_vinho = null;
    Integer ano_colheita = null;
    Float preco_custo = null;
    Float preco_venda = null;
    String descricao = null;
    Integer stock = 0; // novo campo stock inicializado a 0
    String nomeImagemUnico = null;

    // Caminho para salvar imagem
    String pastaImagens = application.getRealPath("/") + "assets/images";
    File uploadDir = new File(pastaImagens);
    if (!uploadDir.exists()) uploadDir.mkdirs();

    try {
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(request);

        for (FileItem item : items) {
            if (item.isFormField()) {
                String fieldName = item.getFieldName();
                String value = item.getString("UTF-8");

                switch (fieldName) {
                    case "nome_vinho":
                        nome_vinho = value;
                        break;
                    case "tipo_vinho":
                        tipo_vinho = value;
                        break;
                    case "teor_alcoolico":
                        teor_alcoolico = Float.parseFloat(value);
                        break;
                    case "volume_ml":
                        volume_ml = Integer.parseInt(value);
                        break;
                    case "pais_origem":
                        pais_origem = value;
                        break;
                    case "regiao_vinho":
                        regiao_vinho = value;
                        break;
                    case "ano_colheita":
                        ano_colheita = Integer.parseInt(value);
                        break;
                    case "preco_custo":
                        preco_custo = Float.parseFloat(value);
                        break;
                    case "preco_venda":
                        preco_venda = Float.parseFloat(value);
                        break;
                    case "descricao":
                        descricao = value;
                        break;
                    case "stock":
                        if (value != null && !value.trim().isEmpty()) {
                            stock = Integer.parseInt(value);
                        }
                        break;
                }
            } else {
                String nomeOriginal = item.getName();
                if (nomeOriginal != null && !nomeOriginal.isEmpty()) {
                    String extensao = nomeOriginal.substring(nomeOriginal.lastIndexOf("."));
                    nomeImagemUnico = System.currentTimeMillis() + extensao;
                    File arquivoImagem = new File(pastaImagens + File.separator + nomeImagemUnico);
                    item.write(arquivoImagem);
                }
            }
        }

        // Inserção no banco
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

            String sql = "INSERT INTO vinho (nome_vinho, tipo_vinho, teor_alcoolico, volume_ml, pais_origem, regiao_vinho, ano_colheita, preco_custo, preco_venda, imagem, descricao, stock) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, nome_vinho);
            pstmt.setString(2, tipo_vinho);
            pstmt.setFloat(3, teor_alcoolico);
            pstmt.setInt(4, volume_ml);
            pstmt.setString(5, pais_origem);
            pstmt.setString(6, regiao_vinho);
            pstmt.setInt(7, ano_colheita);
            pstmt.setFloat(8, preco_custo);
            pstmt.setFloat(9, preco_venda);
            pstmt.setString(10, nomeImagemUnico);
            pstmt.setString(11, descricao);
            pstmt.setInt(12, stock); // adiciona o stock

            pstmt.executeUpdate();
            pstmt.close();
            conn.close();
%>
            <script>
                window.location.href = "show_wine.jsp";
            </script>
<%
        } catch (Exception e) {
            e.printStackTrace();
%>
            <script>
                alert("Erro ao salvar no banco: <%= e.getMessage() %>");
                window.history.back();
            </script>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("Erro ao processar o formulário: <%= e.getMessage() %>");
            window.history.back();
        </script>
<%
    }
%>
