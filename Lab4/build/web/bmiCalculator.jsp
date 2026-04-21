<%-- 
    Document   : bmiCalculator
    Created on : Apr 21, 2026, 3:10:12 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>BMI Calculator</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <%@ include file="header.jsp" %>
        
        <div class="card">
            <h2 class="form-title">Calculate Your BMI</h2>
            
            <form action="processBMI.jsp" method="POST">
                <div class="form-group">
                    <label for="weight">Weight (kg)</label>
                    <input type="number" id="weight" name="weight" step="0.1" placeholder="e.g., 65.5" required>
                </div>
                
                <div class="form-group">
                    <label for="height">Height (m)</label>
                    <input type="number" id="height" name="height" step="0.01" min="0.01" placeholder="e.g., 1.60" required>
                </div>
                
                <div class="button-group">
                    <button type="submit" class="btn btn-submit">Calculate</button>
                    <button type="reset" class="btn btn-cancel">Clear</button>
                </div>
            </form>
        </div>

        <%@ include file="footer.jsp" %>
    </div>
</body>
</html>
