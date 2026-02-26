<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/16/2025
  Time: 4:27 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.jiat.system.core.service.AccountService" %>
<%@ page import="lk.jiat.system.core.entity.Customer" %>
<%@ page import="lk.jiat.system.core.entity.Account" %>
<%@ page import="java.util.List" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="lk.jiat.system.core.entity.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>BankSystem | Account Overview</title>

    <!-- Inter Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />

    <!-- Tailwind CDN -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Apply Inter font globally -->
    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
    </style>
</head>
<body class="bg-[#fdfbf9] text-[#1e1e1e] min-h-screen">

<!-- Navbar -->
<header class="flex justify-between items-center px-6 md:px-12 py-4 border-b border-gray-200 bg-white">
    <div class="font-bold text-lg flex items-center">🏦 MyBank</div>
    <nav class="flex items-center gap-4">
        <a href="#" class="text-sm font-semibold text-[#333]">Accounts</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Cards</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Loans</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Investments</a>
        <a href="${pageContext.request.contextPath}/logout" class="bg-[#f5f0e9] text-sm font-semibold px-4 py-2 rounded-md">Logout</a>
        <div class="w-9 h-9 rounded-full bg-cover bg-center" style="background-image: url('');"></div>
    </nav>
</header>

<%
    try {
        InitialContext ic = new InitialContext();
        AccountService accountService = (AccountService) ic.lookup("lk.jiat.system.core.service.AccountService");
        User user = (User) session.getAttribute("user");
        Customer customer = user.getCustomer();
        List<Account> accounts = accountService.getAccountsByCustomer(customer);
        pageContext.setAttribute("accounts", accounts);
    } catch (NamingException e) {
        throw new RuntimeException(e);
    }
%>

<!-- Main Content -->
<main class="px-6 md:px-12 py-10 max-w-5xl mx-auto">
    <h1 class="text-3xl font-bold mb-2">Account Overview</h1>

    <c:forEach var="account" items="${accounts}">
    <p class="text-[#c34e00] mb-1 text-sm"><span class="font-medium">${account.customer.fullName}</span></p>


    <p class="text-[#c34e00] mb-6 text-sm">Account Number: <span class="font-medium">${account.accountNo}</span></p>

    <!-- Balance Card -->
    <div class="bg-[#f7f1ea] p-6 rounded-xl mb-8">
        <p class="text-sm font-medium text-gray-800">Available Balance</p>
        <h2 class="text-3xl font-bold mt-1">LKR. <fmt:formatNumber value="${account.balance}" type="number" minFractionDigits="2" maxFractionDigits="2" /></h2>
    </div>
</c:forEach>
    <!-- Action Buttons -->
    <div class="space-y-4">
        <div class="flex flex-wrap gap-4">
            <a href="${pageContext.request.contextPath}/customer/transferFunds.jsp" class="bg-[#ff7a00] text-white font-semibold px-5 py-2.5 rounded-md text-sm">Transfer Funds</a>
            <a href="${pageContext.request.contextPath}/customer/transactionView.jsp" class="bg-[#f7f1ea] font-semibold px-5 py-2.5 rounded-md text-sm">View Transactions</a>
        </div>
        <div class="flex flex-wrap gap-4">
            <button class="bg-[#f7f1ea] font-semibold px-5 py-2.5 rounded-md text-sm">Download Statement</button>
            <button class="bg-[#f7f1ea] font-semibold px-5 py-2.5 rounded-md text-sm">Edit Profile</button>
        </div>
    </div>
</main>

</body>
</html>
