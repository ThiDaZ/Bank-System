<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="lk.thidas.app.core.service.TransactionService" %>
<%@ page import="java.util.List" %>
<%@ page import="lk.thidas.app.core.dto.TransactionFullHistoryDTO" %><%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 19/07/2025
  Time: 13:38
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
 <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core bank Full Transaction List</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="data:image/x-icon;base64," rel="icon" type="image/x-icon"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --table-header-bg: #f1f5f9;

            --primary-color: #005A9C;
            --secondary-color: #2E8540;
            --background-color: #F0F4F8;
            --text-primary: #111827;
            --text-secondary: #4B5563;
            --border-color: #D1D5DB;
            --card-background: #ffffff;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
            color: var(--text-primary);
        }

        .status-completed {
            @apply bg-green-100 text-[var(--banking-green)];
        }

        .status-pending {
            @apply bg-yellow-100 text-yellow-800;
        }

        .status-cancelled {
            @apply bg-zinc-100 text-zinc-700;
        }

        .status-failed {
            @apply bg-red-100 text-red-700;
        }

    </style>
</head>
<body>
<%
    try {
        InitialContext ic = new InitialContext();
        TransactionService transactionService = (TransactionService) ic.lookup("lk.thidas.app.core.service.TransactionService");
        List<TransactionFullHistoryDTO> historyDTOList = transactionService.allTransactionsRecords();

        pageContext.setAttribute("historyList", historyDTOList);

    } catch (NamingException e) {
        throw new RuntimeException(e);
    }

%>
<div class="flex h-screen flex-col bg-[var(--background-color)]">
    <%@include file="../components/adminNavigation.jsp" %>
    <main class="flex-1 overflow-y-auto p-8">
        <div class="mx-auto max-w-full">
            <div class="mb-8">
                <h2 class="text-3xl font-bold tracking-tight text-[var(--text-primary)]">Full Transaction List</h2>
                <p class="mt-1 text-base text-[var(--text-secondary)]">Oversee all transactions across the core banking
                    system.</p>
            </div>

            <!--            <div class="mb-6 flex flex-wrap items-center justify-between gap-4 rounded-lg border border-[var(&#45;&#45;border-color)] bg-white p-4 shadow-sm">-->
            <!--                <div class="relative flex-1">-->
            <!--                    <input class="w-full rounded-md border-[var(&#45;&#45;border-color)] py-2 pl-10 pr-4 text-sm focus:border-[var(&#45;&#45;banking-blue)] focus:ring-[var(&#45;&#45;banking-blue)]"-->
            <!--                           placeholder="Search by user, account, or type..." type="search"/>-->
            <!--                    <div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">-->
            <!--                        <svg class="h-5 w-5 text-gray-400" fill="currentColor" viewBox="0 0 256 256"-->
            <!--                             xmlns="http://www.w3.org/2000/svg">-->
            <!--                            <path d="M229.66,218.34l-50.07-50.06a88.11,88.11,0,1,0-11.31,11.31l50.06,50.07a8,8,0,0,0,11.32-11.32ZM40,112a72,72,0,1,1,72,72A72.08,72.08,0,0,1,40,112Z"></path>-->
            <!--                        </svg>-->
            <!--                    </div>-->
            <!--                </div>-->
            <!--                <div class="flex flex-wrap items-center gap-4">-->
            <!--                    <div class="flex items-center gap-2">-->
            <!--                        <label class="text-sm font-medium text-[var(&#45;&#45;text-secondary)]" for="filter-type">Type:</label>-->
            <!--                        <select class="rounded-md border-gray-300 text-sm shadow-sm focus:border-[var(&#45;&#45;banking-blue)] focus:ring-[var(&#45;&#45;banking-blue)]"-->
            <!--                                id="filter-type">-->
            <!--                            <option>All</option>-->
            <!--                            <option>Deposit</option>-->
            <!--                            <option>Withdrawal</option>-->
            <!--                            <option>Transfer</option>-->
            <!--                            <option>Payment</option>-->
            <!--                        </select>-->
            <!--                    </div>-->
            <!--                    <div class="flex items-center gap-2">-->
            <!--                        <label class="text-sm font-medium text-[var(&#45;&#45;text-secondary)]"-->
            <!--                               for="filter-status">Status:</label>-->
            <!--                        <select class="rounded-md border-gray-300 text-sm shadow-sm focus:border-[var(&#45;&#45;banking-blue)] focus:ring-[var(&#45;&#45;banking-blue)]"-->
            <!--                                id="filter-status">-->
            <!--                            <option>All</option>-->
            <!--                            <option>Completed</option>-->
            <!--                            <option>Pending</option>-->
            <!--                            <option>Failed</option>-->
            <!--                        </select>-->
            <!--                    </div>-->
            <!--                    <button class="inline-flex items-center justify-center rounded-lg border border-[var(&#45;&#45;banking-blue)] bg-white px-4 py-2 text-sm font-semibold text-[var(&#45;&#45;banking-blue)] shadow-sm transition-colors hover:bg-blue-50 focus:outline-none focus:ring-2 focus:ring-[var(&#45;&#45;banking-blue)] focus:ring-offset-2">-->
            <!--                        <svg class="mr-2 h-5 w-5" fill="currentColor" viewBox="0 0 256 256"-->
            <!--                             xmlns="http://www.w3.org/2000/svg">-->
            <!--                            <path d="M144,192a8,8,0,0,1-8,8H48a8,8,0,0,1-6.4-12.8l48-64a8,8,0,0,1,12.8,0l48,64A8,8,0,0,1,144,192ZM71.3,176H120.7L96,145.92ZM216,64H88a8,8,0,0,0,0,16H216a8,8,0,0,0,0-16ZM216,120H88a8,8,0,0,0,0,16H216a8,8,0,0,0,0-16Z"></path>-->
            <!--                        </svg>-->
            <!--                        Sort-->
            <!--                    </button>-->
            <!--                </div>-->
            <!--            </div>-->

            <div class="overflow-hidden rounded-lg border border-[var(--border-color)] bg-white shadow-sm">
                <div class="min-w-full overflow-x-auto">
                    <table class="min-w-full divide-y divide-[var(--border-color)]">
                        <thead class="bg-[var(--table-header-bg)]">
                        <tr>
                            <th class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">Date &amp; Time
                            </th>
                            <th class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">User
                            </th>
                            <th class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">Account
                            </th>
                            <th class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">Transaction Type
                            </th>
                            <th class="px-6 py-4 text-right text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">Amount
                            </th>
                            <th class="px-6 py-4 text-center text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                scope="col">Status
                            </th>
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-[var(--border-color)] bg-white">
                        <c:forEach items="${historyList}" var="historyDTO">
                            <tr>
                                <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                    ${historyDTO.dateTime}
                                </td>
                                <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                    ${historyDTO.accountName}
                                </td>
                                <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-[var(--text-primary)]">
                                    ${historyDTO.accountNumber}
                                </td>
                                <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                    ${historyDTO.type}
                                </td>
                                <c:if test="${historyDTO.credited}">
                                    <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-semibold text-[var(--banking-green)]">
                                        ${historyDTO.amount}
                                    </td>
                                </c:if>
                                <c:if test="${not historyDTO.credited}">
                                    <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-semibold text-red-700">
                                            ${historyDTO.amount}
                                    </td>
                                </c:if>

                                <td class="whitespace-nowrap px-6 py-4 text-center">
                                    <c:if test="${historyDTO.status == 'SUCCESS'}">
                                        <span class="status-completed inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5"> Success </span>
                                    </c:if>
                                    <c:if test="${historyDTO.status == 'PENDING'}">
                                        <span class="status-pending inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5"> Pending </span>
                                    </c:if>
                                    <c:if test="${historyDTO.status == 'FAILED'}">
                                        <span class="status-failed inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5"> Failed </span>
                                    </c:if>
                                    <c:if test="${historyDTO.status == 'CANCELLED'}">
                                        <span class="status-cancelled inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5"> Cancelled </span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>

                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>
</body>
</html>
