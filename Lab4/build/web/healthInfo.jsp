<%-- 
    Document   : healthInfo
    Created on : Apr 21, 2026, 3:11:30 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>

<%
    // Store BMI categories using an ArrayList
    ArrayList<String> categories = new ArrayList<String>();
    categories.add("BMI &lt; 18.5 : Underweight");
    categories.add("18.5 &le; BMI &le; 25 : Normal");
    categories.add("BMI &gt; 25 : Overweight");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Health Information</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Lightweight table styling to complement your existing CSS */
        .info-table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .info-table th, .info-table td { padding: 15px; border: 1px solid #ddd; text-align: left; }
        .info-table th { background-color: #f9f9fb; color: #6f42c1; font-size: 1.1rem; }
    </style>
</head>
<body>
    <div class="container">
        <%@ include file="header.jsp" %>
        
        <div class="card">
            <h2 class="form-title">BMI Categories Reference</h2>
            
            <table class="info-table">
                <tr>
                    <th>Official Health Category Ranges</th>
                </tr>
                <% 
                    // Display the categories dynamically in a table
                    for(String cat : categories) { 
                %>
                <tr>
                    <td><%= cat %></td>
                </tr>
                <% 
                    } 
                %>
            </table>
        </div>

        <%@ include file="footer.jsp" %>
    </div>
</body>
</html>