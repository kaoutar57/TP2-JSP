<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<body>
<h2>Connexion</h2>
<form method="post" action="${pageContext.request.contextPath}/authenticate">
    Login: <input type="text" name="login"><br/>
    Password: <input type="password" name="password"><br/>
    <button type="submit">Se connecter</button>
</form>
</body>
</html>
