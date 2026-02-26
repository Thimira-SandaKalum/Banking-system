<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/19/2025
  Time: 5:46 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.jiat.system.core.service.AccountService" %>
<%@ page import="lk.jiat.system.core.entity.User" %>
<%@ page import="lk.jiat.system.core.entity.Customer" %>
<%@ page import="lk.jiat.system.core.entity.Account" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>BankSystem | Transaction History</title>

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
<main class="flex-1 px-6 md:px-10 py-10">
  <h1 class="text-2xl font-bold mb-6">View Transactions</h1>

  <!-- Search -->
  <div class="flex flex-col md:flex-row md:items-center md:justify-between mb-6 gap-4">
    <div class="bg-[#f6f0e9] flex items-center px-4 py-2 rounded-lg w-full md:max-w-xl">
      <span class="text-[#c34e00] mr-2">🔍</span>
      <input type="text" placeholder="Search by account number or name"
             class="bg-transparent focus:outline-none text-sm w-full placeholder:text-[#c34e00]" />
    </div>
  </div>

  <!-- Transactions Table -->
  <div class="bg-white border border-gray-200 rounded-xl p-4 overflow-x-auto max-w-full">
    <table class="min-w-full text-sm">
      <thead>
      <tr class="text-left text-[#663300] border-b border-gray-200">
        <th class="py-2 px-3 font-medium">Date</th>
        <th class="py-2 px-3 font-medium">Account No</th>
        <th class="py-2 px-3 font-medium">Description</th>
        <th class="py-2 px-3 font-medium">Amount</th>
        <th class="py-2 px-3 font-medium">Type</th>
        <th class="py-2 px-3 font-medium">Status</th>
      </tr>
      </thead>
      <tbody class="text-[#3a3a3a]">
      <tr class="border-t border-gray-100">
        <td class="py-2 px-3">2025-07-14</td>
        <td class="py-2 px-3">1234567890</td>
        <td class="py-2 px-3">Bill Payment</td>
        <td class="py-2 px-3 text-red-600">- LKR 3,200.00</td>
        <td class="py-2 px-3">Debit</td>
        <td class="py-2 px-3"><span class="text-green-700 font-medium">Completed</span></td>
      </tr>

      </tbody>
    </table>
  </div>
</main>



</script>
</body>
</html>

