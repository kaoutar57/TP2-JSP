<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Visiteurs - scriptlet</title></head>
<body>
<%
    String name = request.getParameter("name");
    if (name == null) name = "Invité(e)";
%>
<h1>Bonjour : <%= name %></h1>
</body>
</html>

