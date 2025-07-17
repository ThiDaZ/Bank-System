<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="lk.thidas.app.core.dto.TransactionHistory" %>
<%@ page import="java.util.List" %>
<%@ page import="lk.thidas.app.core.service.TransactionService" %><%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 17/07/2025
  Time: 14:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="utf-8"/>
    <meta charset="utf-8"/>
    <link crossorigin="" href="https://fonts.gstatic.com/" rel="preconnect"/>
    <link as="style"
          href="https://fonts.googleapis.com/css2?display=swap&amp;family=Manrope%3Awght%40400%3B500%3B700%3B800&amp;family=Noto+Sans%3Awght%40400%3B500%3B700%3B900"
          onload="this.rel='stylesheet'" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <title>BankPro - Transactions</title>
    <link href="data:image/x-icon;base64," rel="icon" type="image/x-icon"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --primary-color: #005A9C;
            --secondary-color: #2E8540;
            --background-color: #F0F4F8;
            --text-primary: #111827;
            --text-secondary: #4B5563;
            --card-background: #ffffff;
            --border-color: #D1D5DB;
        }

        .status-pill {
            @apply inline-flex items-center justify-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium;
        }

        .status-completed {
            @apply bg-green-100 text-green-800;
        }

        .status-pending {
            @apply bg-amber-100 text-amber-800;
        }

        .status-failed {
            @apply bg-rose-100 text-rose-800;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
        }


    </style>
</head>
<body >
<%

    try {
        InitialContext ic = new InitialContext();
        TransactionService transactionService = (TransactionService) ic.lookup("lk.thidas.app.core.service.TransactionService");
        List<TransactionHistory> trxList = transactionService.allTransactionsRecordsByUserName(request.getUserPrincipal().getName());

        request.setAttribute("trxList", trxList);

    } catch (NamingException e) {
        throw new RuntimeException(e);
    }

%>
<div class="relative flex size-full min-h-screen flex-col group/design-root overflow-x-hidden">
    <div class="layout-container flex h-full grow flex-col">
        <%@include file="../components/userNavigation.jsp" %>
        <main class="flex-1 px-4 sm:px-6 lg:px-8 py-8">
            <div class="max-w-7xl mx-auto">
                <div class="mb-8">
                    <h1 class="slate-900 text-3xl font-bold leading-tight tracking-tight">Transaction
                        History</h1>
                    <p class="mt-2 text-slate-600">Review your past account transactions.</p>
                </div>
                <div class="bg-white shadow-sm ring-1 ring-black ring-opacity-5 rounded-lg">
                    <div class="overflow-x-auto">
                        <table class="w-full text-sm">
                            <thead>
                            <tr class="border-b border-slate-200 bg-slate-50">
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    Date-Time
                                </th>
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    Description
                                </th>
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    Type
                                </th>
                                <th class="px-6 py-4 text-right font-semibold text-slate-600 uppercase tracking-wider">
                                    Amount
                                </th>
                                <th class="px-6 py-4 text-center font-semibold text-slate-600 uppercase tracking-wider">
                                    Status
                                </th>
                            </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-200">

                            <c:forEach var="trx" items="${trxList}" >

                                <tr class="hover:bg-slate-50">
                                    <td class="px-6 py-5 whitespace-nowrap">
                                        <div class="font-medium text-slate-700">${trx.date}</div>
                                        <div class="text-slate-500 text-xs">${trx.time}</div>
                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">
                                      ${trx.description}
                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap text-slate-700">${trx.type}</td>
                                    <td class="px-6 py-5 whitespace-nowrap text-right">
                                        <c:if test="${trx.credited}">
                                            <span class="font-medium text-green-700">${trx.amount}</span>
                                        </c:if>
                                        <c:if test="${not trx.credited}">
                                            <span class="font-medium text-red-700">${trx.amount}</span>
                                        </c:if>

                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap text-center">
                                        <span class="status-pill status-completed">Completed</span>
                                    </td>
                                </tr>
                                
                            </c:forEach>

<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-26</div>--%>
<%--                                    <div class="text-slate-500 text-xs">08:45 AM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">AMAZON--%>
<%--                                    MKTPLACE PMTS--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">Online Purchase</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-slate-700">-$124.50</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-completed">Completed</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-24</div>--%>
<%--                                    <div class="text-slate-500 text-xs">09:00 AM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">PAYROLL--%>
<%--                                    CORP--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">Direct Deposit</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-green-600">+$2,500.00</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-completed">Completed</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-23</div>--%>
<%--                                    <div class="text-slate-500 text-xs">02:15 PM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">Transfer to--%>
<%--                                    Jane Smith--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">Wire Transfer</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-slate-700">-$500.00</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-pending">Pending</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-22</div>--%>
<%--                                    <div class="text-slate-500 text-xs">06:30 PM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">ATM at 123--%>
<%--                                    Main St--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">ATM Withdrawal</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-slate-700">-$80.00</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-completed">Completed</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-21</div>--%>
<%--                                    <div class="text-slate-500 text-xs">11:00 AM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">City Power--%>
<%--                                    &amp; Light--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">Utility Payment</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-slate-700">-$75.30</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-failed">Failed</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
<%--                            <tr class="hover:bg-slate-50">--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap">--%>
<%--                                    <div class="font-medium text-slate-700">2023-10-20</div>--%>
<%--                                    <div class="text-slate-500 text-xs">07:20 AM</div>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">Zelle from--%>
<%--                                    John Doe--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-slate-700">Zelle Transfer</td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-right">--%>
<%--                                    <span class="font-medium text-green-600">+$50.00</span>--%>
<%--                                </td>--%>
<%--                                <td class="px-6 py-5 whitespace-nowrap text-center">--%>
<%--                                    <span class="status-pill status-completed">Completed</span>--%>
<%--                                </td>--%>
<%--                            </tr>--%>
                            </tbody>
                        </table>
                    </div>
                    <div class="p-4 border-t border-slate-200 flex items-center justify-between">
                        <span class="text-sm text-slate-600">Showing 1 to 6 of 42 results</span>
                        <div class="flex gap-1">
                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">
                                <i class="material-icons text-base">chevron_left</i></button>
                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-primary-600 bg-sky-600 text-white hover:bg-primary-700 h-9 w-9">
                                1
                            </button>
                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">
                                2
                            </button>
                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">
                                3
                            </button>
                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">
                                <i class="material-icons text-base">chevron_right</i></button>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>
