<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="java.util.List" %>
<%@ page import="lk.thidas.app.core.dto.AccountListDTO" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 18/07/2025
  Time: 18:50
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Bank Account Management</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="data:image/x-icon;base64," rel="icon" type="image/x-icon"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link
            href="https://fonts.googleapis.com/icon?family=Material+Icons"
            rel="stylesheet"
    />
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --border-color: #e2e8f0;
            --text-primary: #1e293b;
            --text-secondary: #475569;
            --table-header-bg: #f1f5f9;
            --primary-color: #0044cc;
            --secondary-color: #008060;
            --background-color: #f0f4f8;
            --card-background: #ffffff;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
            color: var(--text-primary);
        }

        .status-active {
            @apply bg-green-100 text-[var(--secondary-color)];
        }

        .status-inactive {
            @apply bg-red-100 text-red-700;
        }

        .status-closed {
            @apply bg-zinc-100 text-zinc-700;
        }
    </style>
</head>
<body class="antialiased">
<%
    try {
        InitialContext ic = new InitialContext();
        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");

        List<AccountListDTO> accountList = accountService.getAllAccountListDTO();
        pageContext.setAttribute("accountList", accountList);

    } catch (NamingException e) {
        throw new RuntimeException(e);
    }
%>

<div class="flex h-screen flex-col bg-[var(--background-color)]">
    <%@include file="../components/adminNavigation.jsp" %>
    <main class="flex-1 overflow-y-auto p-8">
        <div class="mx-auto max-w-7xl">
            <div
                    class="mb-8 flex flex-col items-start justify-between gap-6 md:flex-row md:items-center"
            >
                <div>
                    <h2
                            class="text-3xl font-bold tracking-tight text-[var(--text-primary)]"
                    >
                        Account Management
                    </h2>
                    <p class="mt-1 text-base text-[var(--text-secondary)]">
                        View and manage existing accounts within the core banking
                        system.
                    </p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/create-account.jsp">
                    <button
                            class="inline-flex items-center justify-center rounded-lg bg-[var(--secondary-color)] px-5 py-2.5 text-sm font-semibold text-white shadow-sm transition-colors hover:bg-emerald-700 focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2"
                    >
                        <svg
                                class="mr-2 h-5 w-5"
                                fill="currentColor"
                                viewBox="0 0 256 256"
                                xmlns="http://www.w3.org/2000/svg"
                        >
                            <path
                                    d="M224,128a8,8,0,0,1-8,8H136v80a8,8,0,0,1-16,0V136H40a8,8,0,0,1,0-16h80V40a8,8,0,0,1,16,0v80h80A8,8,0,0,1,224,128Z"
                            ></path>
                        </svg>
                        Create New Account
                    </button>
                </a>
            </div>
            <div
                    class="overflow-hidden rounded-lg border border-[var(--border-color)] bg-white shadow-sm"
            >
                <div class="min-w-full overflow-x-auto">
                    <table class="min-w-full divide-y divide-[var(--border-color)]">
                        <thead class="bg-[var(--table-header-bg)]">
                        <tr>
                            <th
                                    class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                    scope="col"
                            >
                                Account Holder
                            </th>
                            <th
                                    class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                    scope="col"
                            >
                                Account Type
                            </th>
                            <th
                                    class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                    scope="col"
                            >
                                Balance
                            </th>
                            <th
                                    class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider text-[var(--text-secondary)]"
                                    scope="col"
                            >
                                Status
                            </th>
                            <th class="relative px-6 py-3" scope="col">
                                <span class="sr-only">Actions</span>
                            </th>
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-[var(--border-color)] bg-white">

                        <c:forEach items="${accountList}" var="account">
                            <tr>
                                <td class="whitespace-nowrap px-6 py-4">
                                    <div
                                            class="text-sm font-medium text-[var(--text-primary)]"
                                    >
                                            ${account.accountNo}
                                    </div>
                                    <div class="text-sm text-[var(--text-secondary)]">
                                            ${account.fullName}
                                    </div>
                                </td>
                                <td
                                        class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]"
                                >
                                    <fmt:formatNumber type="currency" value="${account.interestEarned}" maxFractionDigits="2"
                                                      minFractionDigits="2" currencySymbol="Rs."/>
                                </td>
                                <td
                                        class="whitespace-nowrap px-6 py-4 text-sm font-semibold text-[var(--text-primary)]"
                                >
                                    <fmt:formatNumber type="currency" value="${account.balance}" maxFractionDigits="2"
                                    minFractionDigits="2" currencySymbol="Rs."/>
                                </td>
                                <td class="whitespace-nowrap px-6 py-4">
                                    <c:if test="${account.status == 'ACTIVE'}">
                                        <span class="status-active inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                            <c:out value="${account.status}"/>
                                        </span>
                                    </c:if>
                                    <c:if test="${account.status == 'INACTIVE'}">
                                        <span class="status-inactive inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                            <c:out value="${account.status}"/>
                                        </span>
                                    </c:if>
                                    <c:if test="${account.status == 'CLOSED'}">
                                        <span class="status-closed inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                            <c:out value="${account.status}"/>
                                        </span>
                                    </c:if>
                                </td>
                                <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                                    <a
                                            class="font-semibold text-[var(--primary-color)] hover:text-blue-700"
                                            href="#"
                                    >View Details</a
                                    >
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
