<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="lk.thidas.app.core.service.CustomerService" %>
<%@ page import="lk.thidas.app.core.model.Customer" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="lk.thidas.app.core.model.Account" %><%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 15/07/2025
  Time: 15:04
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title> Core Bank Account Details</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <style type="text/tailwindcss">
        :root {
            --primary-blue: #003366;
            --primary-blue-hover: #002244;
            --primary-green: #009688;
            --primary-red: #960000;
            --primary-yellow: #9e9e00;
            --secondary-green: #4CAF50;
            --secondary-red: #af4c4c;
            --secondary-yellow: #afa74c;
            --primary-color: #005A9C;
            --secondary-color: #2E8540;
            --background-color: #F0F4F8;
            --text-color: #333;
            --card-background: #ffffff;
            --border-color: #D1D5DB;
            --footer-bg: #ffffff;
            --card-bg: #ffffff;
            --text-primary: #111827;
            --text-secondary: #4B5563;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
            color: var(--text-color);
        }

        .material-icons {
            font-family: "Material Icons";
            font-weight: normal;
            font-style: normal;
            font-size: 24px;
            line-height: 1;
            letter-spacing: normal;
            text-transform: none;
            display: inline-block;
            white-space: nowrap;
            word-wrap: normal;
            direction: ltr;
            -webkit-font-feature-settings: "liga";
            -webkit-font-smoothing: antialiased;
        }
    </style>
</head>
<body class="bg-[var(--background-color)]">
<%
    try {
        InitialContext ic = new InitialContext();
        CustomerService customerService = (CustomerService) ic.lookup("lk.thidas.app.core.service.CustomerService");
        Customer customer = customerService.getCustomerByUsername(request.getUserPrincipal().getName());
        request.setAttribute("customer", customer);

        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");
        Account account = accountService.getAccountByCustomerID(customer.getId());
        request.setAttribute("account", account);
        request.setAttribute("rate", accountService.getInterestRate());

    } catch (NamingException e) {
        throw new RuntimeException(e);
    }
%>
<div class="flex min-h-screen flex-col">
    <%@include file="../components/userNavigation.jsp" %>
    <main class="flex-grow">
        <div class="mx-auto max-w-4xl py-12 px-4 sm:px-6 lg:px-8">
            <div class="mb-8 text-center">
                <h2 class="text-3xl font-bold leading-tight tracking-tight text-[var(--primary-blue)]">Account
                    Details</h2>
                <p class="mt-1 text-base text-gray-600">A summary of your account information.</p>
            </div>
            <div class="rounded-lg border border-gray-200 bg-[var(--card-bg)] shadow-sm">
                <div class="p-6">
                    <h3 class="text-lg font-semibold leading-6 text-[var(--primary-blue)]">Primary Savings Account</h3>
                    <p class="mt-1 text-sm text-gray-500">My Primary Savings</p>
                </div>
                <div class="border-t border-gray-200 px-6 py-5">
                    <dl class="grid grid-cols-1 gap-x-4 gap-y-8 sm:grid-cols-2">
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Account Holder</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">
                                ${customer.firstName} ${customer.lastName}
                            </dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Account Number</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">${account.accountNumber}</dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Account Type</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">Savings</dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Account Status</dt>
                            <c:if test="${account.accountStatus == 'ACTIVE'}">
                                <dd class="mt-1 inline-flex items-center rounded-full bg-green-100 px-3 py-1 text-sm font-medium text-[var(--secondary-green)]">
                                    <svg class="-ml-1 mr-1.5 h-2 w-2 text-[var(--secondary-green)]" fill="currentColor"
                                         viewBox="0 0 8 8">
                                        <circle cx="4" cy="4" r="3"></circle>
                                    </svg>
                                        ${account.accountStatus}
                                </dd>
                            </c:if>
                            <c:if test="${account.accountStatus == 'INACTIVE'}">
                                <dd class="mt-1 inline-flex items-center rounded-full bg-yellow-100 px-3 py-1 text-sm font-medium text-[var(--secondary-yellow)]">
                                    <svg class="-ml-1 mr-1.5 h-2 w-2 text-[var(--secondary-yellow)]" fill="currentColor"
                                         viewBox="0 0 8 8">
                                        <circle cx="4" cy="4" r="3"></circle>
                                    </svg>
                                        ${account.accountStatus}
                                </dd>
                            </c:if>
                            <c:if test="${account.accountStatus == 'CLOSED'}">
                                <dd class="mt-1 inline-flex items-center rounded-full bg-red-100 px-3 py-1 text-sm font-medium text-[var(--secondary-red)]">
                                    <svg class="-ml-1 mr-1.5 h-2 w-2 text-[var(--secondary-red)]" fill="currentColor"
                                         viewBox="0 0 8 8">
                                        <circle cx="4" cy="4" r="3"></circle>
                                    </svg>
                                        ${account.accountStatus}
                                </dd>
                            </c:if>

                        </div>
                        <div class="sm:col-span-2 border-t pt-8">
                            <dt class="text-sm font-medium text-gray-500">Available Balance</dt>
                            <dd class="mt-1 text-4xl font-bold tracking-tight text-[var(--secondary-green)]">
                                <fmt:formatNumber value="${account.balance}" type="currency" currencySymbol="Rs."
                                                  maxFractionDigits="2" minFractionDigits="2"/>
                            </dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Interest Rate</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">${rate}% APY</dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Interest Earned (YTD)</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">$125.50</dd>
                        </div>
                        <div class="sm:col-span-2">
                            <dt class="text-sm font-medium text-gray-500">Mailing Address</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">${customer.address}
                            </dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Email Address</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">${customer.email}</dd>
                        </div>
                        <div class="sm:col-span-1">
                            <dt class="text-sm font-medium text-gray-500">Phone Number</dt>
                            <dd class="mt-1 text-base font-semibold text-[var(--text-color)]">${customer.phoneNumber}</dd>
                        </div>
                    </dl>
                </div>
            </div>
        </div>
    </main>
    <footer class="bg-[var(--footer-bg)] mt-auto">
        <div class="mx-auto max-w-7xl px-4 py-6 sm:px-6 lg:px-8">
            <p class="text-center text-sm text-gray-500">© 2024 BankPro. All rights reserved.</p>
        </div>
    </footer>
</div>
</body>
</html>