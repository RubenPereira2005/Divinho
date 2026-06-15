<%
    // Verificar se o empregado está autenticado
    String empregadoId = (String) session.getAttribute("empregado_id");
    if (empregadoId == null) {
        response.sendRedirect("login_admin.jsp");
        return;
    }
%>

<%@ page import="java.io.*, java.sql.*, java.util.*, java.time.LocalDateTime, java.time.format.DateTimeFormatter" %>
<%@ page import="org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    request.setCharacterEncoding("UTF-8");

    // Variáveis do formulário
    String nome = null;
    String dataHoraSQL = null;
    String local = null;
    String descricao = null;
    String nomeImagemUnico = null;

    // Caminho para salvar imagem
    String pastaImagens = application.getRealPath("/") + "assets/images";
    File uploadDir = new File(pastaImagens);
    if (!uploadDir.exists()) uploadDir.mkdirs();

    try {
        // Processamento do formulário com arquivos
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        List<FileItem> items = upload.parseRequest(request);

        for (FileItem item : items) {
            if (item.isFormField()) {
                String fieldName = item.getFieldName();
                String value = item.getString("UTF-8");

                switch (fieldName) {
                    case "nome_ev":
                        nome = value;
                        break;
                    case "data_ev":
                        try {
                            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
                            LocalDateTime dataHora = LocalDateTime.parse(value, formatter);
                            dataHoraSQL = dataHora.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
                        } catch (Exception e) {
                            out.println("<script>alert('Erro no formato da data e hora.'); window.history.back();</script>");
                            return;
                        }
                        break;
                    case "local_ev":
                        local = value;
                        break;
                    case "descricao_ev":
                        descricao = value;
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

        // Conexão com o banco e inserção
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");

            String sql = "INSERT INTO evento (nome_ev, data_ev, local_ev, descricao_ev, imagem_ev) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, nome);
            pstmt.setString(2, dataHoraSQL);
            pstmt.setString(3, local);
            pstmt.setString(4, descricao);
            pstmt.setString(5, nomeImagemUnico);

            pstmt.executeUpdate();
            pstmt.close();
            conn.close();
%>
            <script>
                window.location.href = "show_event.jsp";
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
