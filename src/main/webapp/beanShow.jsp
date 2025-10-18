<%@ page import="com.example.demo1.Agence" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<body>

<jsp:useBean id="ag" class="com.example.demo1.Agence" scope="session" />

<%
    // On vérifie en Java si le bean existe déjà
    Agence agence = (Agence) session.getAttribute("ag");
    if (agence != null) {
%>
<h2>Affichage du bean existant</h2>
<p>Nom : <%= agence.getNom() %></p>
<p>Ville : <%= agence.getVille() %></p>
<p>Code Postal : <%= agence.getCodePostal() %></p>
<%
} else {
%>
<h3>Aucun bean trouvé dans la session 😕</h3>
<a href="beanInit.jsp">Initialiser le bean</a>
<%
    }
%>

</body>
</html>
