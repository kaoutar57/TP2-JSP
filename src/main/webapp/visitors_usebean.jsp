<%@ page import="com.example.demo1.VisitorList" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html><body>
<jsp:useBean id="vlist" class="com.example.demo1.VisitorList" scope="application" />
<%
    String name = request.getParameter("name");
    if (name != null && !name.isEmpty()) {
        vlist.add(name);
    }
%>
<h2>Visiteurs enregistrés :</h2>
<ul>
    <% for(String n : vlist.getNames()){ %>
    <li><%= n %></li>
    <% } %>
</ul>
</body></html>

