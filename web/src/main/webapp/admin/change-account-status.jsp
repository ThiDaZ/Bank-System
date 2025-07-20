<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.thidas.app.core.service.AccountService" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="lk.thidas.app.core.model.Account" %>
<%@ page import="lk.thidas.app.core.model.AccountStatus" %>
<%@ page import="lk.thidas.app.core.exception.AccountNotFoundException" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Change Account Status</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="data:image/x-icon;base64," rel="icon" type="image/x-icon"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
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
    String accountId = request.getParameter("id");
    String accountNumber = "";
    String customerName = "";
    String currentStatus = "";
    
    if (accountId == null || accountId.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/admin/account-management.jsp");
        return;
    }
    
    try {
        InitialContext ic = new InitialContext();
        AccountService accountService = (AccountService) ic.lookup("lk.thidas.app.core.service.AccountService");
        
        Account account = accountService.findAccountById(Long.parseLong(accountId));
        accountNumber = account.getAccountNumber();
        customerName = account.getCustomer().getFirstName() + " " + account.getCustomer().getLastName();
        currentStatus = account.getAccountStatus().toString();
        
        pageContext.setAttribute("account", account);
        pageContext.setAttribute("accountStatuses", AccountStatus.values());
        pageContext.setAttribute("currentStatus", currentStatus);
        
    } catch (NamingException | AccountNotFoundException e) {
        request.setAttribute("error", "Account not found: " + e.getMessage());
        request.getRequestDispatcher("/admin/account-management.jsp").forward(request, response);
        return;
    }
%>

<div class="flex h-screen flex-col bg-[var(--background-color)]">
    <%@include file="../components/adminNavigation.jsp" %>
    <main class="flex-1 overflow-y-auto p-8">
        <div class="mx-auto max-w-3xl">
            <div class="mb-8">
                <h2 class="text-3xl font-bold tracking-tight text-[var(--text-primary)]">
                    Change Account Status
                </h2>
                <p class="mt-1 text-base text-[var(--text-secondary)]">
                    Update the status for account <span class="font-semibold">${account.accountNumber}</span> belonging to <span class="font-semibold">${account.customer.firstName} ${account.customer.lastName}</span>
                </p>
            </div>
            
            <div class="overflow-hidden rounded-lg border border-[var(--border-color)] bg-white shadow-sm p-6">
                <form action="${pageContext.request.contextPath}/changeAccountStatus" method="post">
                    <input type="hidden" name="accountId" value="${account.id}">
                    
                    <div class="mb-6">
                        <label class="block text-sm font-medium text-[var(--text-secondary)] mb-2">Current Status</label>
                        <div class="mt-1">
                            <c:if test="${currentStatus == 'ACTIVE'}">
                                <span class="status-active inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                    <c:out value="${currentStatus}"/>
                                </span>
                            </c:if>
                            <c:if test="${currentStatus == 'INACTIVE'}">
                                <span class="status-inactive inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                    <c:out value="${currentStatus}"/>
                                </span>
                            </c:if>
                            <c:if test="${currentStatus == 'CLOSED'}">
                                <span class="status-closed inline-flex rounded-full px-3 py-1 text-xs font-semibold leading-5">
                                    <c:out value="${currentStatus}"/>
                                </span>
                            </c:if>
                        </div>
                    </div>
                    
                    <div class="mb-6">
                        <label class="block text-sm font-medium text-[var(--text-secondary)] mb-2">New Status</label>
                        <div class="mt-1 space-y-2">
                            <div class="flex items-center">
                                <input id="status-active" name="newStatus" type="radio" value="ACTIVE" class="h-4 w-4 text-[var(--primary-color)] focus:ring-[var(--primary-color)]" 
                                       <c:if test="${currentStatus == 'ACTIVE'}">checked</c:if>>
                                <label for="status-active" class="ml-3 block text-sm font-medium text-[var(--text-primary)]">Active</label>
                            </div>
                            <div class="flex items-center">
                                <input id="status-inactive" name="newStatus" type="radio" value="INACTIVE" class="h-4 w-4 text-[var(--primary-color)] focus:ring-[var(--primary-color)]"
                                       <c:if test="${currentStatus == 'INACTIVE'}">checked</c:if>>
                                <label for="status-inactive" class="ml-3 block text-sm font-medium text-[var(--text-primary)]">Inactive</label>
                            </div>
                            <div class="flex items-center">
                                <input id="status-closed" name="newStatus" type="radio" value="CLOSED" class="h-4 w-4 text-[var(--primary-color)] focus:ring-[var(--primary-color)]"
                                       <c:if test="${currentStatus == 'CLOSED'}">checked</c:if>>
                                <label for="status-closed" class="ml-3 block text-sm font-medium text-[var(--text-primary)]">Closed</label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="flex justify-end space-x-3">
                        <a href="${pageContext.request.contextPath}/admin/account-management.jsp" 
                           class="inline-flex justify-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-[var(--primary-color)] focus:ring-offset-2">
                            Cancel
                        </a>
                        <button type="submit" 
                                class="inline-flex justify-center rounded-md border border-transparent bg-[var(--primary-color)] px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-[var(--primary-color)] focus:ring-offset-2">
                            Update Status
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>
</body>
</html>