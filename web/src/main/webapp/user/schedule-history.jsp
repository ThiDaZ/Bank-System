<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="java.util.List" %>
<%@ page import="lk.thidas.app.core.service.TransactionService" %>
<%@ page import="lk.thidas.app.core.model.Account" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="lk.thidas.app.core.service.CustomerService" %>
<%@ page import="lk.thidas.app.core.model.Customer" %>
<%@ page import="lk.thidas.app.core.dto.ScheduleHistoryDTO" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 17/07/2025
  Time: 20:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="utf-8"/>
    <meta charset="utf-8"/>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>

    <link crossorigin="" href="https://fonts.gstatic.com/" rel="preconnect"/>
    <link as="style"
          href="https://fonts.googleapis.com/css2?display=swap&amp;family=Manrope%3Awght%40400%3B500%3B700%3B800&amp;family=Noto+Sans%3Awght%40400%3B500%3B700%3B900"
          onload="this.rel='stylesheet'" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <title>Core Bank Schedule History</title>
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

        .status-scheduled {
            @apply bg-amber-100 text-amber-800;
        }

        .status-failed {
            @apply bg-rose-100 text-rose-800;
        }

        .status-cancelled {
            @apply bg-zinc-100 text-zinc-800;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
        }


    </style>
</head>
<body>
<%

    try {
        InitialContext ic = new InitialContext();
        TransactionService transactionService = (TransactionService) ic.lookup("lk.thidas.app.core.service.TransactionService");
        List<ScheduleHistoryDTO> scheduledList = transactionService.allScheduledRecordsByUserName(request.getUserPrincipal().getName());

        CustomerService customerService = (CustomerService) ic.lookup("lk.thidas.app.core.service.CustomerService");
        Customer customer = customerService.getCustomerByUsername(request.getUserPrincipal().getName());

        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");
        Account account = accountService.getAccountByCustomerID(customer.getId());

        request.setAttribute("account", account);
        request.setAttribute("scheduledList", scheduledList);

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
                    <div class="flex flex-col md:flex-row md:items-center md:justify-between">
                        <div>
                            <h1 class="text-slate-900 text-3xl font-bold leading-tight tracking-tight">Schedule History</h1>
                            <p class="mt-2 text-slate-600">Review your past Schedule transactions.</p>
                        </div>
                        <div class="mt-4 md:mt-0 bg-white shadow-sm ring-1 ring-black ring-opacity-5 rounded-lg py-4 px-6">
                            <p class="text-sm text-slate-500 font-medium">Current Balance</p>
                            <p class="text-3xl font-bold text-sky-800 leading-tight tracking-tight">
                                <fmt:formatNumber value="${account.balance}" type="currency" currencySymbol="Rs."
                                    minFractionDigits="2" maxFractionDigits="2"/>
                            </p>
                        </div>
                    </div>
                </div>

                <div class="bg-white shadow-sm ring-1 ring-black ring-opacity-5 rounded-lg">
                    <div class="overflow-x-auto">
                        <table class="w-full text-sm">
                            <thead>
                            <tr class="border-b border-slate-200 bg-slate-50">
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    RECIPIENT
                                </th>
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    AMOUNT
                                </th>
                                <th class="px-6 py-4 text-left font-semibold text-slate-600 uppercase tracking-wider">
                                    DATE
                                </th>
                                <th class="px-6 py-4 text-right font-semibold text-slate-600 uppercase tracking-wider">
                                    STATUS
                                </th>
                            </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-200">

                            <c:forEach var="schedule" items="${scheduledList}">
                                <tr class="hover:bg-slate-50">
                                    <td class="px-6 py-5 whitespace-nowrap">
                                        <div class="font-bold text-slate-700">${schedule.recipient}</div>
                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap font-medium text-slate-800">
                                            <fmt:formatNumber value="${schedule.amount}" type="currency" currencySymbol="Rs."
                                            minFractionDigits="2" maxFractionDigits="2"/>
                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap text-slate-700">
                                        <span>
                                            ${schedule.scheduledDate} ${schedule.scheduledTime}
                                        </span>
                                    </td>
                                    <td class="px-6 py-5 whitespace-nowrap text-right">
                                        <c:if test="${schedule.status == 'COMPLETED'}">
                                            <span class="status-pill status-completed">completed</span>
                                        </c:if>
                                        <c:if test="${schedule.status == 'SCHEDULED'}">
                                            <span class="status-pill status-scheduled">scheduled</span>
                                        </c:if>
                                        <c:if test="${schedule.status == 'FAILED'}">
                                            <span class="status-pill status-failed">failed</span>
                                        </c:if>
                                        <c:if test="${schedule.status == 'CANCELLED'}">
                                            <span class="status-pill status-cancelled">cancelled</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    <%--                    <div class="p-4 border-t border-slate-200 flex items-center justify-between">--%>
                    <%--                        <span class="text-sm text-slate-600">Showing 1 to 6 of 42 results</span>--%>
                    <%--                        <div class="flex gap-1">--%>
                    <%--                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">--%>
                    <%--                                <i class="material-icons text-base">chevron_left</i></button>--%>
                    <%--                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-primary-600 bg-sky-600 text-white hover:bg-primary-700 h-9 w-9">--%>
                    <%--                                1--%>
                    <%--                            </button>--%>
                    <%--                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">--%>
                    <%--                                2--%>
                    <%--                            </button>--%>
                    <%--                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">--%>
                    <%--                                3--%>
                    <%--                            </button>--%>
                    <%--                            <button class="inline-flex items-center justify-center rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-slate-300 bg-white hover:bg-slate-100 h-9 w-9 text-slate-700">--%>
                    <%--                                <i class="material-icons text-base">chevron_right</i></button>--%>
                    <%--                        </div>--%>
                    <%--                    </div>--%>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>
