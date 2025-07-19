<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="lk.thidas.app.core.model.ReportLog" %>
<%@ page import="lk.thidas.app.core.service.ReportLogService" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="javax.naming.NamingException" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 23:02
  To change this template use File | Settings | File Templates.
--%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Banking Admin Dashboard</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --primary-color: #0044cc;
            --secondary-color: #008060;
            --background-color: #f0f4f8;
            --text-primary: #1e293b;
            --text-secondary: #475569;
            --card-background: #ffffff;
            --border-color: #e2e8f0;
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
    int trxCount = 0;
    String transactionTimeStr = "N/A";
    int scheduledCount = 0;
    String scheduledTimeStr = "N/A";

    int interestCount = 0;

    try {
        InitialContext ic = new InitialContext();
        ReportLogService reportLogService = (ReportLogService) ic.lookup("lk.thidas.app.core.service.ReportLogService");

        ReportLog transactionReport = reportLogService.getLatestTransactionCountReport();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

        LocalDateTime trxReportTime = null;
        if (transactionReport != null) {
            trxCount = transactionReport.getRecordCount();
            trxReportTime = transactionReport.getGeneratedAt();
            transactionTimeStr = trxReportTime.format(formatter);
        }

        ReportLog scheduledReport = reportLogService.getLatestScheduledTransactionsCountReport();
        LocalDateTime scheduledReportTime = null;
        if (scheduledReport != null) {
            scheduledCount = scheduledReport.getRecordCount();
            scheduledReportTime = scheduledReport.getGeneratedAt();
            scheduledTimeStr = scheduledReportTime.format(formatter);
        }

        ReportLog interestReport = reportLogService.getLatestDailyInterestReport();
        if (interestReport != null) {
            interestCount = interestReport.getRecordCount();
        }

    } catch (NamingException e) {
        e.printStackTrace();
    }

%>
<div class="flex min-h-screen flex-col text-[var(--text-primary)]">
    <%@include file="../components/adminNavigation.jsp" %>
    <main class="flex-grow bg-[var(--background-color)] p-6 md:p-10">
        <div class="mx-auto max-w-7xl">
            <div class="mb-8">
                <h2 class="text-4xl font-bold text-[var(--text-primary)]">Admin Dashboard</h2>
                <p class="text-[var(--text-secondary)] mt-1">Manage core banking system operations.</p>
            </div>
            <div class="mb-8 grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
                <a href="${pageContext.request.contextPath}/admin/create-account.jsp"
                   class="flex items-center gap-3 rounded-lg bg-[var(--card-background)] p-4 shadow-sm transition-shadow hover:shadow-md focus:outline-none focus:ring-2 focus:ring-[var(--primary-color)] focus:ring-offset-2">
                    <div class="rounded-full bg-blue-100 p-3 text-[var(--primary-color)]">
                        <i class="material-icons">add_circle_outline</i>
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-left text-[var(--text-primary)]">Create New
                            Account</h3>
                        <p class="text-sm text-left text-[var(--text-secondary)]">Open a new customer account.</p>
                    </div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/transaction-history.jsp"
                   class="flex items-center gap-3 rounded-lg bg-[var(--card-background)] p-4 shadow-sm transition-shadow hover:shadow-md focus:outline-none focus:ring-2 focus:ring-[var(--primary-color)] focus:ring-offset-2">
                    <div class="rounded-full bg-green-100 p-3 text-[var(--secondary-color)]">
                        <i class="material-icons">receipt_long</i>
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-left text-[var(--text-primary)]">View Transactions</h3>
                        <p class="text-sm text-left text-[var(--text-secondary)]">Access detailed transaction data.</p>
                    </div>
                </a>
                <a href="account-management.jsp"
                   class="flex items-center gap-3 rounded-lg bg-[var(--card-background)] p-4 shadow-sm transition-shadow hover:shadow-md focus:outline-none focus:ring-2 focus:ring-[var(--primary-color)] focus:ring-offset-2">
                    <div class="rounded-full bg-blue-100 p-3 text-[var(--primary-color)]">
                        <i class="material-icons">manage_accounts</i>
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-left text-[var(--text-primary)]">Manage Users</h3>
                        <p class="text-sm text-left text-[var(--text-secondary)]">Control user access and roles.</p>
                    </div>
                </a>
            </div>
            <section id="periodic-reports">
                <div class="rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                    <div class="mb-6 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h3 class="text-2xl font-bold text-[var(--text-primary)]">Periodic Reports</h3>
                            <p class="mt-1 text-sm text-[var(--text-secondary)]">Transaction counts, interest
                                calculations, and scheduled updates.</p>
                        </div>
                        <div class="flex items-center gap-2">
                            <button class="flex items-center gap-2 rounded-md border border-[var(--border-color)] bg-white px-4 py-2 text-sm font-medium text-[var(--text-primary)] shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
                                <i class="material-icons text-lg text-[var(--text-secondary)]">download</i>
                                <span>Export All</span>
                            </button>
                        </div>
                    </div>
                    <div class="grid grid-cols-1 gap-6 md:grid-cols-3">
                        <div class="rounded-lg border border-[var(--border-color)] bg-blue-50/50 p-5">
                            <div class="flex items-center gap-4">
                                <div class="rounded-full bg-blue-100 p-3 text-[var(--primary-color)]">
                                    <i class="material-icons">receipt_long</i>
                                </div>
                                <div>
                                    <p class="text-sm font-medium text-[var(--text-secondary)]">Daily Transaction
                                        Count</p>
                                    <p class="text-2xl font-bold text-[var(--text-primary)]"><%= trxCount %>
                                    </p>
                                </div>
                            </div>
                            <p class="mt-4 text-xs text-[var(--text-secondary)]">As of last batch
                                run: <%= transactionTimeStr %>
                            </p>
                        </div>
                        <div class="rounded-lg border border-[var(--border-color)] bg-green-50/50 p-5">
                            <div class="flex items-center gap-4">
                                <div class="rounded-full bg-green-100 p-3 text-[var(--secondary-color)]">
                                    <i class="material-icons">paid</i>
                                </div>
                                <div>
                                    <p class="text-sm font-medium text-[var(--text-secondary)]">Interest Calculated
                                        (MTD)</p>
                                    <p class="text-2xl font-bold text-[var(--text-primary)]">Rs.<%= String.format("%.2f", interestCount / 100.0) %></p>
                                </div>
                            </div>
                            <p class="mt-4 text-xs text-[var(--text-secondary)]">Next calculation cycle: Tomorrow</p>
                        </div>
                        <div class="rounded-lg border border-[var(--border-color)] bg-blue-50/50 p-5">
                            <div class="flex items-center gap-4">
                                <div class="rounded-full bg-blue-100 p-3 text-[var(--primary-color)]">
                                    <i class="material-icons">event_available</i>
                                </div>
                                <div>
                                    <p class="text-sm font-medium text-[var(--text-secondary)]">Scheduled
                                        Transactions</p>
                                    <p class="text-2xl font-bold text-[var(--text-primary)]"><%= scheduledCount %>
                                    </p>
                                </div>
                            </div>
                            <p class="mt-4 text-xs text-[var(--text-secondary)]">As of last batch
                                run: <%= scheduledTimeStr %>
                            </p>
                        </div>
                    </div>
                    <div class="mt-8">
                        <h4 class="text-lg font-semibold text-[var(--text-primary)] mb-4">Recent Report History</h4>
                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-[var(--border-color)]">
                                <thead class="bg-gray-50">
                                <tr>
                                    <th class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider text-[var(--text-secondary)]"
                                        scope="col">Report Type
                                    </th>
                                    <th class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider text-[var(--text-secondary)]"
                                        scope="col">Date Generated
                                    </th>
                                    <th class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider text-[var(--text-secondary)]"
                                        scope="col">Status
                                    </th>
                                    <th class="relative px-6 py-3" scope="col">
                                        <span class="sr-only">Actions</span>
                                    </th>
                                </tr>
                                </thead>
                                <tbody class="divide-y divide-[var(--border-color)] bg-white">
                                <tr>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-[var(--text-primary)]">
                                        Monthly Statement Run
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                        2023-10-01 02:00 UTC
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4">
                                        <span class="inline-flex items-center rounded-full bg-green-100 px-3 py-1 text-xs font-semibold leading-5 text-green-800">Completed</span>
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                                        <a class="text-[var(--primary-color)] hover:text-opacity-80"
                                           href="#">Download</a>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-[var(--text-primary)]">
                                        Daily Transaction Log
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                        2023-10-26 08:00 UTC
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4">
                                        <span class="inline-flex items-center rounded-full bg-green-100 px-3 py-1 text-xs font-semibold leading-5 text-green-800">Completed</span>
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                                        <a class="text-[var(--primary-color)] hover:text-opacity-80"
                                           href="#">Download</a>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-[var(--text-primary)]">
                                        Quarterly Interest Calculation
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-sm text-[var(--text-secondary)]">
                                        2023-09-30 04:00 UTC
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4">
                                        <span class="inline-flex items-center rounded-full bg-green-100 px-3 py-1 text-xs font-semibold leading-5 text-green-800">Completed</span>
                                    </td>
                                    <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                                        <a class="text-[var(--primary-color)] hover:text-opacity-80"
                                           href="#">Download</a>
                                    </td>
                                </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>
</div>
</body>
</html>
