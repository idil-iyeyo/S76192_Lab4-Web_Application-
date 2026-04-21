<%-- 
    Document   : processInsuranceQuo
    Created on : Apr 21, 2026, 2:51:26 PM
    Author     : idil
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 1. Retrieve form data
    String icno = request.getParameter("icno");
    String name = request.getParameter("name");
    String coverage = request.getParameter("coverage");
    String ncdStr = request.getParameter("ncd");

    double price = 0;
    double ncd = 0;

    try {
        price = Double.parseDouble(request.getParameter("price"));
        ncd = Double.parseDouble(ncdStr);
    } catch (Exception e) {
        price = 0;
        ncd = 0;
    }

    // 2. Business Logic
    double rate = 0;
    String coverageDisplay = "";

    if ("comprehensive".equals(coverage)) {
        rate = 0.05; // 5%
        coverageDisplay = "Comprehensive";
    } else {
        rate = 0.03; // 3%
        coverageDisplay = "Third Party";
    }

    // Base insurance calculation
    double insurance = price * rate;

    // Apply NCD discount
    double discount = insurance * ncd;
    double afterNCD = insurance - discount;

    // Add 8% SST
    double sst = afterNCD * 0.08;
    double finalAmount = afterNCD + sst;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Quotation Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="container">
        <h1>Insurance Quotation Result</h1>

        <div class="card">
            <div class="result-grid">
                
                <div class="result-box">
                    <h3>Policy Holder</h3>
                    <div class="result-group-flex">
                        <label>Name:</label>
                        <p><%= name %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>IC Number:</label>
                        <p><%= icno %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>Coverage:</label>
                        <p><%= coverageDisplay %></p>
                    </div>
                </div>

                <div class="result-box">
                    <h3>Payment Breakdown</h3>
                    <div class="result-group-flex">
                        <label>Base Premium:</label>
                        <p>RM <%= String.format("%.2f", insurance) %></p>
                    </div>
                    <div class="result-group-flex">
                        <label>NCD Amount:</label>
                        <p>- RM <%= String.format("%.2f", discount) %> (<%= (int)(ncd*100) %>%)</p>
                    </div>
                    <div class="result-group-flex">
                        <label>SST (8%):</label>
                        <p>RM <%= String.format("%.2f", sst) %></p>
                    </div>
                    <div class="result-group-flex" style="border-top: 2px solid #6f42c1; margin-top: 10px; padding-top: 10px;">
                        <label><strong>Total Payable:</strong></label>
                        <p><strong>RM <%= String.format("%.2f", finalAmount) %></strong></p>
                    </div>
                </div>

            </div>

            <div class="button-group">
                <button onclick="window.location.href='insuranceQuotation.jsp'" class="btn btn-back">New Quotation</button>
            </div>
        </div>
    </div>

</body>
</html>
