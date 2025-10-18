package com.example.demo1;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.*;

@WebServlet(name="AuthServlet", value="/authenticate")
public class AuthServlet extends HttpServlet {
    private Properties props = new Properties();

    @Override
    public void init() throws ServletException {
        try (InputStream in = getClass().getClassLoader()
                .getResourceAsStream("authentication.properties")) {
            if (in != null) props.load(in);
            else throw new ServletException("authentication.properties introuvable !");
        } catch (IOException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String login = req.getParameter("login");
        String pass = req.getParameter("password");
        String expected = props.getProperty(login);

        if (expected != null && expected.equals(pass)) {
            req.getSession().setAttribute("user", login);
            resp.sendRedirect(req.getContextPath() + "/success.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/error.jsp");
        }
    }
}
