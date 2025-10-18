<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Test JSP Forward</title></head>
<body>

<%
    System.out.println("Avant le forward : ceci s'affiche dans la console du serveur.");
%>

<p>Texte généré <b>avant</b> le forward.</p>

<jsp:forward page="ForwardTarget.jsp" />

<%
    System.out.println("Après le forward : cette ligne ne devrait PAS s'exécuter !");
%>

<p>Texte généré <b>après</b> le forward (tu ne devrais PAS le voir !)</p>

</body>
</html>
