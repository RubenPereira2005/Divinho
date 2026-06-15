<%@ page import="java.sql.Connection, java.sql.DriverManager" %>
<%
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/divinhodb", "root", "ruben05");
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
