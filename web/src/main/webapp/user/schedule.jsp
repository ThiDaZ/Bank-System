<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="lk.thidas.app.core.service.CustomerService" %>
<%@ page import="lk.thidas.app.core.model.Customer" %>
<%@ page import="lk.thidas.app.core.model.Account" %>
<%@ page import="javax.naming.NamingException" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 16/07/2025
  Time: 22:47
  To change this template use File | Settings | File Templates.
--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Bank Schedule Transfer</title>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --primary-color: #005A9C;
            --primary-color-hover: #002244;
            --background-color: #F0F4F8;
            --text-primary-color: #1e293b;

            --theme-input-background: #f8fcfa;
            --theme-placeholder-text: #5e6f69;


            --text-primary: #111827;
            --text-secondary: #4B5563;
            --card-background: #ffffff;
            --border-color: #D1D5DB;
            --text-color: #333;

            --theme-error-background: #fde8e8;
            --theme-error-text: #b91c1c;
            --theme-error-border: #fecaca;
        }

        body {
            font-family: "Manrope", sans-serif;
            background-color: var(--background-color);
            color: var(--text-color);
        }

        .form-input {
            @apply border-[var(--border-color)] bg-[var(--theme-input-background)] text-[var(--text-primary-color)] focus:border-blue-500 placeholder:text-[var(--theme-placeholder-text)];
        }

        .form-label {
            @apply block text-sm font-bold text-[var(--text-primary-color)] mb-2;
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
        InitialContext ic = new InitialContext();
        CustomerService customerService = (CustomerService) ic.lookup("lk.thidas.app.core.service.CustomerService");
        Customer customer = customerService.getCustomerByUsername(request.getUserPrincipal().getName());

        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");
        Account account = accountService.getAccountByCustomerID(customer.getId());
        session.setAttribute("account", account);

    } catch (NamingException e) {
        throw new RuntimeException(e);
    }
%>

<div class="flex min-h-screen flex-col">
    <%@include file="../components/userNavigation.jsp" %>
    <main class="flex flex-1 justify-center items-center py-12 px-4 sm:px-6 lg:px-8">

        <div class="w-full max-w-lg">
            <c:if test="${not empty requestScope['jakarta.servlet.error.message']}">
                <div class="bg-[var(--theme-error-background)] border-l-4 border-[var(--theme-error-border)] p-4 rounded-md mb-8">
                    <div class="flex">
                        <div class="flex-shrink-0">
                            <svg class="h-5 w-5 text-[var(--theme-error-text)]" fill="currentColor"
                                 viewBox="0 0 20 20">
                                <path clip-rule="evenodd"
                                      d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z"
                                      fill-rule="evenodd"></path>
                            </svg>
                        </div>
                        <div class="ml-3">
                            <p class="text-sm font-medium text-[var(--theme-error-text)]">
                                    ${requestScope['jakarta.servlet.error.message']}
                            </p>
                        </div>
                    </div>
                </div>
            </c:if>

            <div class="bg-[var(--card-background)] p-8 md:p-12 rounded-2xl shadow-lg">
                <div class="text-center mb-10">
                    <h2 class="text-3xl font-bold text-[var(--text-primary)] tracking-tight">
                        Schedule Transfer
                    </h2>
                    <p class="mt-2 text-sm text-[var(--text-secondary)]">
                        Set up a future-dated fund transfer.
                    </p>
                </div>

                <form action="${pageContext.request.contextPath}/schedule" method="post" class="space-y-6">
                    <input type="hidden" name="fromAccount"
                           value="<%= ((Account) session.getAttribute("account")).getAccountNumber() %>">
                    <div>
                        <label class="block text-sm font-medium text-[var(--text-secondary)] mb-2"
                               for="toAccount">Recipient Account Number</label>
                        <div class="relative">
                                    <span class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                        <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor"
                                             viewBox="0 0 24 24"
                                             xmlns="http://www.w3.org/2000/svg">
                                                <path d="M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z"
                                                      stroke-linecap="round"
                                                      stroke-linejoin="round" stroke-width="2"></path>
                                        </svg>
                                    </span>
                            <input class="block w-full rounded-lg border border-[var(--border-color)] bg-[var(--theme-input-background)] py-3 pl-10 pr-3 text-base text-[var(--text-primary)] placeholder:text-[var(--theme-placeholder-text)] focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 transition duration-150 ease-in-out"
                                   id="toAccount" name="toAccount" placeholder="0000-0000-0000-0000"
                                   required="" type="text"/>
                        </div>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-[var(--text-secondary)] mb-2"
                               for="amount">Amount</label>
                        <div class="relative">
                            <span class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3 text-gray-500">$</span>
                            <input class="block w-full rounded-lg border border-[var(--border-color)] bg-[var(--theme-input-background)] py-3 pl-8 pr-3 text-base text-[var(--text-primary)] placeholder:text-[var(--theme-placeholder-text)] focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500 transition duration-150 ease-in-out"
                                   id="amount" name="amount" placeholder="0.00" required="" type="number"/>
                        </div>
                    </div>
                    <div id="one-time-date-field">
                        <label class="form-label" for="transfer-date">Transfer Date</label>
                        <div class="relative">
                            <span class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"
                                     fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                     stroke-linejoin="round"
                                     class="h-5 w-5 text-gray-400">
                                    <path stroke="none" d="M0 0h24v24H0z" fill="none"></path>
                                    <path d="M4 7a2 2 0 0 1 2 -2h12a2 2 0 0 1 2 2v12a2 2 0 0 1 -2 2h-12a2 2 0 0 1 -2 -2v-12z"></path>
                                    <path d="M16 3v4"></path>
                                    <path d="M8 3v4"></path>
                                    <path d="M4 11h16"></path>
                                    <path d="M11 15h1"></path>
                                    <path d="M12 15v3"></path>
                            </svg>
                            </span>

                            <input class="form-input block w-full rounded-md py-2.5 pl-10 pr-2 text-sm focus:outline-none focus:ring-1 focus:ring-blue-500 transition duration-150 ease-in-out"
                                   id="dateTime" name="dateTime" type="datetime-local"/>
                        </div>
                    </div>
                    <div class="pt-6">
                        <button class="group relative flex w-full justify-center rounded-lg border border-transparent bg-[var(--primary-color)] py-3 px-4 text-sm text-white font-bold hover:bg-[var(--primary-color-hover)] focus:outline-none focus:ring-2 focus:ring-green-500 focus:ring-offset-2 transition-all duration-300 ease-in-out shadow-sm"
                                type="submit">
                            Confirm Schedule Transaction
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </main>

</div>

</body>
</html>