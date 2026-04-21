<%-- 
    Document   : resultBMI
    Created on : Apr 21, 2026, 3:11:11 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>BMI Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <%@ include file="header.jsp" %>
        
        <div class="card">
            <h2 class="form-title">Your Health Status</h2>
            
            <div class="result-grid">
                <div class="result-box">
                    <h3>BMI Assessment</h3>
                    <div class="result-group-flex">
                        <label>Body Mass Index (BMI):</label>
                        <p><strong><%= request.getParameter("calculatedBmi") %></strong></p>
                    </div>
                    <div class="result-group-flex">
                        <label>Health Category:</label>
                        <p style="color: #6f42c1; font-weight: bold;">
                            <%= request.getParameter("bmiCategory") %>
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="button-group">
                <button onclick="window.location.href='bmiCalculator.jsp'" class="btn btn-back">Recalculate</button>
            </div>
        </div>

        <%@ include file="footer.jsp" %>
    </div>
</body>
</html>
