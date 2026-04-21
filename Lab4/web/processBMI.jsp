<%-- 
    Document   : processBMI
    Created on : Apr 21, 2026, 3:10:47 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 5. Retrieve values
    String weightStr = request.getParameter("weight");
    String heightStr = request.getParameter("height");
    
    double weight = 0;
    double height = 0;
    double bmi = 0;
    String category = "Unknown";
    
    try {
        // Convert input values
        weight = Double.parseDouble(weightStr);
        height = Double.parseDouble(heightStr);
        
        // Calculate BMI and Category
        if (height > 0) {
            bmi = weight / (height * height);
            
            if (bmi < 18.5) {
                category = "Underweight";
            } else if (bmi <= 25) {
                category = "Normal";
            } else {
                category = "Overweight";
            }
        }
    } catch (Exception e) {
        bmi = 0;
    }
    
    // Format BMI to 2 decimal places before passing it
    String formattedBmi = String.format("%.2f", bmi);
%>

<jsp:forward page="resultBMI.jsp">
    <jsp:param name="calculatedBmi" value="<%= formattedBmi %>" />
    <jsp:param name="bmiCategory" value="<%= category %>" />
</jsp:forward>
