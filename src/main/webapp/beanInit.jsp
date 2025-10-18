<%@ page import="com.example.demo1.Agence" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<jsp:useBean id="ag" class="com.example.demo1.Agence" scope="session" />
<jsp:setProperty name="ag" property="nom" value="Agence Centrale" />
<jsp:setProperty name="ag" property="ville" value="Khouribga" />
<jsp:setProperty name="ag" property="codePostal" value="25000" />

<!DOCTYPE html>
<html>
<body>
<h2>Bean initialisé dans la session ✅</h2>

<p>Nom : ${sessionScope.ag.nom}</p>
<p>Ville : ${sessionScope.ag.ville}</p>
<p>Code Postal : ${sessionScope.ag.codePostal}</p>

<a href="beanShow.jsp">Afficher depuis beanShow.jsp</a>
</body>
</html>
