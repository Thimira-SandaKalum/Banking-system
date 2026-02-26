<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/17/2025
  Time: 7:52 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>BankSystem | Transfer Funds</title>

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



<!-- Main Content -->


<main class="flex-1 px-6 md:px-12 py-10 max-w-5xl mx-auto " >
  <h1 class="text-2xl font-bold mb-6">Transfer Funds</h1>

  <!-- Navigation Tabs -->
  <div class="flex gap-4 mb-6">
    <button onclick="showTab('normal')"
            class="tab-btn bg-[#ff7a00] text-white font-semibold px-4 py-2 rounded-md text-sm active">
      Normal Fund Transfer
    </button>
    <button onclick="showTab('scheduled')"
            class="tab-btn bg-[#f6f0e9] text-[#333] font-semibold px-4 py-2 rounded-md text-sm">
      Scheduled Fund Transfer
    </button>
  </div>

  <!-- Normal Transfer Form -->
  <div id="normal" class="transfer-tab block bg-white border border-gray-200 rounded-xl p-6 max-w-2xl">
    <form method="post" action="${pageContext.request.contextPath}/customer/transfer" class="space-y-4">
      <div>
        <label class="block text-sm font-medium mb-1">From Account</label>
        <input type="text" placeholder="e.g. 1234567890" name="sourceAccountNo"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">To Account</label>
        <input type="text" placeholder="e.g. 0987654321" name="destinationAccountNo"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">Amount</label>
        <input type="number" placeholder="e.g. 1000.00" name="amount"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div class="flex justify-end pt-4">
        <button type="submit" class="bg-[#ff7a00] text-white font-semibold px-5 py-2 rounded-md text-sm">
          Transfer Now
        </button>
      </div>
    </form>
  </div>

  <!-- Scheduled Transfer Form -->
  <div id="scheduled" class="transfer-tab hidden bg-white border border-gray-200 rounded-xl p-6 max-w-2xl">
    <form method="post" action="${pageContext.request.contextPath}/customer/schedule-transfer" class="space-y-4">
      <div>
        <label class="block text-sm font-medium mb-1">From Account</label>
        <input type="text" placeholder=" 1234567890" name="sourceAccountNo"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">To Account</label>
        <input type="text" placeholder=" 0987654321" name="destinationAccountNo"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">Amount</label>
        <input type="number" placeholder=" 1000.00" name="amount"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">Schedule Date</label>
        <input type="datetime-local" name="scheduleTime"
               class="w-full px-4 py-2 rounded-md border border-gray-300 bg-[#fdfbf9] text-sm" required />
      </div>
      <div class="flex justify-end pt-4">
        <button type="submit" class="bg-[#ff7a00] text-white font-semibold px-5 py-2 rounded-md text-sm">
          Schedule Transfer
        </button>
      </div>
    </form>
  </div>
</main>


<!-- Toggle Tabs Script -->
<script>
  function showTab(tab) {
    const tabs = document.querySelectorAll('.transfer-tab');
    const buttons = document.querySelectorAll('.tab-btn');

    tabs.forEach(div => div.classList.add('hidden'));
    buttons.forEach(btn => {
      btn.classList.remove('bg-[#ff7a00]', 'text-white');
      btn.classList.add('bg-[#f6f0e9]', 'text-[#333]');
    });

    document.getElementById(tab).classList.remove('hidden');
    event.target.classList.remove('bg-[#f6f0e9]', 'text-[#333]');
    event.target.classList.add('bg-[#ff7a00]', 'text-white');
  }
</script>
</body>
</html>
