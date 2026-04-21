<%-- 
    Document   : forward
    Created on : Apr 21, 2026, 2:33:45 PM
    Author     : idil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:forward page="forwardInfo.jsp">
<jsp:param name="uname" value="Wan Nural Jawahir Hj Wan Yussof" />
<jsp:param name="email" value="wannurwy@umt.edu.my" />
<jsp:param name="nationality" value="Malaysia" />
<jsp:param name="background" value="Lecturer" />
</jsp:forward>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Using JSP Standard Action (Forward)</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <h1>Using jsp:forward to display user information</h1>
    </body>
</html>

