<%-- 
    Document   : subjectInfo
    Created on : Apr 21, 2026, 2:20:42 PM
    Author     : idil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<p>Code: <%= request.getParameter("code") %></p>
<p>Subject: <%= request.getParameter("subject") %></p>
<p>Credit: <%= request.getParameter("credit") %></p>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Subject Information</title>
    </head>
    <body>
        <h1>Subject Information</h1>
    </body>
</html>
