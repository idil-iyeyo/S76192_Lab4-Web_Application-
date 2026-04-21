<%-- 
    Document   : processCurrency
    Created on : Apr 21, 2026, 2:08:10 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%! 
    // 1. Define currency rates as constants
    final double USD = 0.25;
    final double EURO = 0.21;
    final double JPY = 40.0;
    final double SGD = 0.32;
    final double SAR = 0.95;

    // 2. Reusable method to calculate conversion
    private double calculateRate(String currency, int amount) {
        double currencyChange = 0.0;

        if (currency != null) {
            if (currency.equals("1")) {
                currencyChange = amount * USD;
            } else if (currency.equals("2")) {
                currencyChange = amount * EURO;
            } else if (currency.equals("3")) {
                currencyChange = amount * JPY;
            } else if (currency.equals("4")){
                currencyChange = amount * SGD;
            } else {
                currencyChange = amount * SAR;
            }
        }
        return currencyChange;
    }
%>

<%
    // 3. Retrieve and convert input values
    String currencyType = request.getParameter("currencyType");
    String amountRaw = request.getParameter("amount");

    int amount = 0;
    double total = 0;

    try {
        if (amountRaw != null) {
            amount = Integer.parseInt(amountRaw);
            total = calculateRate(currencyType, amount);
        }
    } catch (Exception e) {
        amount = 0;
    }

    // 4. Determine currency name for display
    String currencyName = "N/A";
    if ("1".equals(currencyType)) currencyName = "USD";
    else if ("2".equals(currencyType)) currencyName = "EURO";
    else if ("3".equals(currencyType)) currencyName = "JPY";
    else if ("4".equals(currencyType)) currencyName = "SGD";
    else if ("5".equals(currencyType)) currencyName = "SAR";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Conversion Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="container">
        <h1>Conversion Result</h1>

        <div class="card">
            <div class="result-grid">
                
                <div class="result-box">
                    <h3>Original Amount</h3>
                    <div class="result-group-flex">
                        <label>Amount in Ringgit Malaysia (RM):</label>
                        <p>RM <%= amount %></p>
                    </div>
                </div>

                <div class="result-box">
                    <h3>Converted Amount</h3>
                    <div class="result-group-flex">
                        <label>Converted to (<%= currencyName %>):</label>
                        <p><strong><%= String.format("%.2f", total) %></strong></p>
                    </div>
                </div>

            </div>

            <div class="button-group">
                <button onclick="window.location.href='currencyConversion.html'" class="btn btn-back">Convert Another</button>
            </div>
        </div>
    </div>

</body>
</html>
