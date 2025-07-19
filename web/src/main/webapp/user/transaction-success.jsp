<%@ page import="lk.thidas.app.core.dto.ReceiptDTO" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 16/07/2025
  Time: 00:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <link crossorigin="" href="https://fonts.gstatic.com/" rel="preconnect"/>
    <link as="style"
          href="https://fonts.googleapis.com/css2?display=swap&amp;family=Noto+Sans%3Awght%40400%3B500%3B700%3B900&amp;family=Public+Sans%3Awght%40400%3B500%3B700%3B900"
          onload="this.rel='stylesheet'" rel="stylesheet"/>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <title>Transaction Successful</title>
    <link href="data:image/x-icon;base64," rel="icon" type="image/x-icon"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --primary-color: #005A9C;
            --theme-secondary: #2E7D32;
            --background-color: #F5F7FA;
            --theme-surface: #FFFFFF;
            --theme-on-surface: #0D1B2A;
            --theme-border: #DDE2E8;
            --theme-input-background: #F5F7FA;
            --theme-placeholder-text: #6C757D;
            --theme-primary-text: #FFFFFF;
            --theme-secondary-text: #495057;
            --theme-success-background: #E8F5E9;
            --theme-success-text: #2E7D32;
            --theme-success-border: #A5D6A7;

            --text-primary: #111827;
            --text-secondary: #4B5563;
            --secondary-color: #2E8540;
            --border-color: #BCCCDC;
            --card-background: #ffffff;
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
<body class="bg-[var(--background-color)]" style='font-family: "Public Sans", "Noto Sans", sans-serif;'>

<%
    ReceiptDTO receipt = (ReceiptDTO) session.getAttribute("receipt");
    String masked = "****-****-*" + receipt.getAccountNumber().substring(receipt.getAccountNumber().length() - 4);
%>

<div class="relative flex size-full min-h-screen flex-col overflow-x-hidden group/design-root">
    <div class="layout-container flex h-full grow flex-col">
        <%@include file="../components/userNavigation.jsp" %>

        <main class="flex flex-1 justify-center items-center py-12 px-4 sm:px-6 lg:px-8">
            <div class="w-full max-w-lg">
                <div class="bg-[var(--theme-surface)] p-8 md:p-12 rounded-2xl shadow-lg text-center">
                    <div class="mx-auto flex h-16 w-16 items-center justify-center rounded-full bg-[var(--theme-success-background)]">
                        <svg class="h-10 w-10 text-[var(--theme-success-text)]" fill="none" stroke="currentColor"
                             viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path d="M5 13l4 4L19 7" stroke-linecap="round" stroke-linejoin="round"
                                  stroke-width="2"></path>
                        </svg>
                    </div>
                    <h2 class="mt-6 text-3xl font-bold text-[var(--theme-on-surface)] tracking-tight">Transaction
                        Successful</h2>
                    <p class="mt-3 text-base text-[var(--theme-secondary-text)]">Your payment has been processed
                        successfully.</p>
                    <div class="mt-8 text-left bg-[var(--background-color)] p-6 rounded-lg border border-[var(--theme-border)]">
                        <div class="space-y-4">
                            <div class="flex justify-between items-center">
                                <p class="text-sm font-medium text-[var(--theme-secondary-text)]">Amount Sent</p>
                                <p class="text-lg font-bold text-[var(--theme-on-surface)]">
                                    <fmt:formatNumber value="<%=receipt.getAmount()%>" type="currency"
                                                      minFractionDigits="2" maxFractionDigits="2" currencySymbol="Rs."/>
                                </p>
                            </div>
                            <div class="border-t border-[var(--theme-border)]"></div>
                            <div class="flex justify-between items-center">
                                <p class="text-sm font-medium text-[var(--theme-secondary-text)]">Recipient</p>
                                <p class="text-sm font-medium text-[var(--theme-on-surface)]"><%=receipt.getRecipient()%></p>
                            </div>
                            <div class="flex justify-between items-center">
                                <p class="text-sm font-medium text-[var(--theme-secondary-text)]">Account Number</p>
                                <p class="text-sm font-medium text-[var(--theme-on-surface)]"><%=masked%></p>
                            </div>
                            <div class="flex justify-between items-center">
                                <p class="text-sm font-medium text-[var(--theme-secondary-text)]">Transaction ID</p>
                                <p class="text-sm font-medium text-[var(--theme-on-surface)]"><%= String.format("%010d", receipt.getReceiptId()) %></p>
                            </div>
                        </div>
                    </div>
                    <div class="mt-10 space-y-4">
                        <a class="group relative flex w-full justify-center rounded-lg border border-transparent bg-[var(--theme-secondary)] py-3 px-4 text-sm font-bold text-[var(--theme-primary-text)] hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-green-500 focus:ring-offset-2 transition-all duration-300 ease-in-out shadow-sm"
                           href="${pageContext.request.contextPath}/user/transfer.jsp">
                            Make Another Transaction
                        </a>
                        <a class="group relative flex w-full justify-center rounded-lg border border-[var(--theme-border)] bg-[var(--theme-surface)] py-3 px-4 text-sm font-bold text-[var(--primary-color)] hover:bg-blue-50 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-all duration-300 ease-in-out shadow-sm"
                           href="${pageContext.request.contextPath}/user/index.jsp">
                            Back to Dashboard
                        </a>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

</body>
</html>