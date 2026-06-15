<%@ page session="true" %>
<%
    // Invalidar a sessão
    session.invalidate();

    // Redirecionar para a página de login
    response.sendRedirect("login_admin.jsp");
%>
