<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath()+"/login.jsp");
        return;
    }
%>
<!DOCTYPE html><html><body>
<h2>Bienvenue, <%= user %> !</h2>
<a href="logout.jsp">Se déconnecter</a>
</body></html>

