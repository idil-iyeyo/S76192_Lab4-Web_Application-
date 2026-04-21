<%-- 
    Document   : processCustomer
    Created on : Apr 21, 2026, 1:54:42 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 1. Fixed price
    final double price = 10.0;

    // 2. Retrieve form data
    String cust_no = request.getParameter("custCode");
    String cust_type = request.getParameter("custType");
    
    int quantity = 0;
    try {
        quantity = Integer.parseInt(request.getParameter("quantity"));
    } catch (Exception e) {
        quantity = 0;
    }

    // 3. Business logic to calculate discount and total
    double total = 0;
    String message = "";

    if (cust_type.equals("1") && quantity > 100) {
        message = "You're entitled to 10% discount";
        total = quantity * price * 0.9;
    } else if (cust_type.equals("2") && quantity > 100) {
        message = "You're entitled to 25% discount";
        total = quantity * price * 0.75;
    } else {
        message = "You're not entitled to any discount";
        total = quantity * price;
    }

    // 4. Display friendly customer type
    String custTypeDisplay = cust_type.equals("1") ? "Normal Customer" : "Privilege Customer";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Transaction Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="container">
        <h1>Transaction Summary</h1>

        <div class="card">
            <div class="result-grid">
                
                <div class="result-box">
                    <h3>Customer Details</h3>
                    <div class="result-group-flex">
                        <label>Customer Code:</label>
                        <p><%= cust_no %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>Customer Type:</label>
                        <p><%= custTypeDisplay %></p>
                    </div>
                </div>

                <div class="result-box">
                    <h3>Billing Info</h3>
                    <div class="result-group-flex">
                        <label>Quantity:</label>
                        <p><%= quantity %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>Unit Price:</label>
                        <p>RM <%= String.format("%.2f", price) %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>Total Amount:</label>
                        <p><strong>RM <%= String.format("%.2f", total) %></strong></p>
                    </div>
                </div>

            </div>

            <div class="result-group" style="text-align: center; border-top: 1px solid #eee; padding-top: 15px;">
                <p style="color: #6f42c1; font-weight: bold; font-size: 1.1rem;">
                    <%= message %>
                </p>
            </div>

            <div class="button-group">
                <button onclick="window.location.href='customer.html'" class="btn btn-back">Back to Form</button>
            </div>
        </div>
    </div>

</body>
</html>