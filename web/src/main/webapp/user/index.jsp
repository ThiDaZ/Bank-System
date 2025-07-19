<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.thidas.app.core.service.CustomerService" %>
<%@ page import="lk.thidas.app.core.model.Customer" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="lk.thidas.app.core.model.Account" %><%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 22:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Bank Dashboard</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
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

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
        }

        .material-icons {
            font-family: 'Material Icons';
            font-weight: normal;
            font-style: normal;
            font-size: 24px;
            display: inline-block;
            line-height: 1;
            text-transform: none;
            letter-spacing: normal;
            word-wrap: normal;
            white-space: nowrap;
            direction: ltr;
            -webkit-font-smoothing: antialiased;
            text-rendering: optimizeLegibility;
            -moz-osx-font-smoothing: grayscale;
            font-feature-settings: 'liga';
        }
    </style>
</head>
<body>

<%
    try {
        String username = request.getUserPrincipal().getName();
        InitialContext ic = new InitialContext();
        CustomerService customerService = (CustomerService) ic.lookup("lk.thidas.app.core.service.CustomerService");
        Customer customer = customerService.getCustomerByUsername(username);
        pageContext.setAttribute("customer", customer);

        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");
        Account account = accountService.getAccountByCustomerID(customer.getId());
        pageContext.setAttribute("account", account);


    } catch (NamingException e) {
        throw new RuntimeException(e);
    }
%>

<div class="flex min-h-screen flex-col text-[var(--text-primary)]">
    <%@include file="../components/userNavigation.jsp" %>
    <main class="flex-grow bg-[var(--background-color)] p-4 sm:p-6 lg:p-8 ">
        <div class="mx-auto max-w-7xl">
            <div class="mb-8">
                <h2 class="text-3xl font-bold text-[var(--text-primary)]">Customer Dashboard</h2>
                <p class="mt-1 text-lg text-[var(--text-secondary)]">Welcome back, <span
                        class="font-semibold text-[var(--secondary-color)]">${customer.firstName} ${customer.lastName}</span>!
                </p>
            </div>
            <div class="grid grid-cols-1 gap-8 lg:grid-cols-3">
                <div class="lg:col-span-2 space-y-8">
                    <div class="flex flex-col justify-center rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                        <h3 class="text-base font-medium text-[var(--text-secondary)]">Current Account Balance</h3>
                        <p class="mt-2 text-4xl font-extrabold text-[var(--primary-color)]">
                            <fmt:formatNumber value="${account.balance}" type="currency" currencySymbol="Rs."
                                              minFractionDigits="2" maxFractionDigits="2"/>
                        </p>
                        <p class="mt-4 text-sm text-[var(--text-secondary)]">Available Balance as of today</p>
                    </div>
                    <div class="rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                        <h3 class="text-xl font-semibold text-[var(--text-primary)] mb-4">Customer Actions</h3>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">

                            <a href="${pageContext.request.contextPath}/user/account.jsp"
                               class="group flex items-center gap-4 rounded-lg p-4 transition-colors hover:bg-gray-50">
                                <div class="flex-shrink-0">
                                    <div class="w-12 h-12 bg-cover bg-center rounded-full"
                                         style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuAoMlBdbCD_x4owsHUlFZIhVqvI0Hdll-Vl4SEna620p1UV-XFw3N7g-B3uGNlGd8VxJgS_OGdU_2fjW6r42dfl5Z6L2vGuwXUDTHv4VHuy2vyTrSA26Tsy_mmi2-XqKfU8Lx6SrGXSQC859ahr5PbZfUCUKVlHYCOfHH9jpKS0-sLtXbQgKsFFZL5PMMJD4I1gaiN0Stack3Yotdz-lPLgskRzYf0xswsYDRJVFISQD6HGYWr0espefKzM2RMirR8CJkpz8_CS2qc");'></div>
                                </div>
                                <div class="flex-grow">
                                    <h4 class="text-base font-bold text-[var(--primary-color)]">View Account</h4>
                                    <p class="mt-1 text-sm text-[var(--text-secondary)]">Check balance and details.</p>
                                </div>
                                <div class="flex items-center text-sm font-semibold text-[var(--secondary-color)] hover:opacity-80 transition-opacity"
                                >
                                    <i class="material-icons text-xl">arrow_forward</i>
                                </div>
                            </a>

                            <a href="${pageContext.request.contextPath}/user/transaction-history.jsp"
                               class="group flex items-center gap-4 rounded-lg p-4 transition-colors hover:bg-gray-50">
                                <div class="flex-shrink-0">
                                    <div class="w-12 h-12 bg-cover bg-center rounded-full"
                                         style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuCmAI67pc3GuBUv6EdD6g_fVzBYfRNFpJ7W9ybOS5l_MR8F3zvMuo501IpCs9g75-mw2G2o0_gmk_BPvd3yL4e5MT6X887e6B7Ra9kQDaB-SsnXejG4RztuWSDNSn9NwXuvalhEQX-S3-xkUvAZvIIYkGmwPUiRTEyTchzwUOPgQQLUwKUkbw_SJwaWbPw_bZHi7xaX9cgWg-fejXkaTRwq2HJ-fqyCJ7rRgbX40f1oPq9c1-Q6E4evYSwdnEenAtuySvkNDeiHYbs");'></div>
                                </div>
                                <div class="flex-grow">
                                    <h4 class="text-base font-bold text-[var(--primary-color)]">Transaction History</h4>
                                    <p class="mt-1 text-sm text-[var(--text-secondary)]">Review past transactions.</p>
                                </div>
                                <div class="flex items-center text-sm font-semibold text-[var(--secondary-color)] hover:opacity-80 transition-opacity"
                                >
                                    <i class="material-icons text-xl">arrow_forward</i>
                                </div>
                            </a>

                        </div>
                    </div>
                </div>
                <div class="space-y-6">
                    <div class="rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                        <h3 class="text-xl font-semibold text-[var(--text-primary)] mb-1">Transfers</h3>
                        <p class="text-sm text-[var(--text-secondary)] mb-4">Easily move your funds.</p>
                        <div class="space-y-4">
                            <div>
                                <h4 class="flex items-center text-base font-bold text-[var(--primary-color)]">
                                    <i class="material-icons mr-2 text-[var(--secondary-color)] !text-xl">flash_on</i>
                                    Quick Transfer
                                </h4>
                                <p class="mt-1 text-sm text-[var(--text-secondary)]">Send money instantly to saved
                                    beneficiaries.</p>
                                <a href="${pageContext.request.contextPath}/user/transfer.jsp">
                                    <button class="mt-3 w-full rounded-md bg-[var(--primary-color)] px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition-colors hover:bg-[var(--primary-color)]/90 focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2">
                                        Send Money
                                    </button>
                                </a>

                            </div>
                            <div class="border-t border-[var(--border-color)] my-4"></div>
                            <div>
                                <h4 class="flex items-center text-base font-bold text-[var(--primary-color)]">
                                    <i class="material-icons mr-2 text-[var(--secondary-color)] !text-xl">schedule</i>
                                    Schedule Transfer
                                </h4>
                                <p class="mt-1 text-sm text-[var(--text-secondary)]">Set up future or recurring
                                    transfers.</p>
                                <a href="${pageContext.request.contextPath}/user/schedule.jsp">
                                    <button class="mt-3 w-full rounded-md border border-[var(--primary-color)] bg-transparent px-4 py-2.5 text-sm font-semibold text-[var(--primary-color)] shadow-sm transition-colors hover:bg-blue-50 focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2">
                                        Schedule Now
                                    </button>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</div>

</body>
</html>