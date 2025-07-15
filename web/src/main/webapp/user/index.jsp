<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 22:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%--<h2>Hello, ${pageContext.request.userPrincipal.name}</h2>--%>
<%--<a href="${pageContext.request.contextPath}/logout">Logout</a>--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>BankPro Dashboard</title>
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
<div class="flex min-h-screen flex-col text-[var(--text-primary)]">
    <header class="sticky top-0 z-10 flex h-16 items-center justify-between border-b border-[var(--border-color)] bg-[var(--card-background)] px-4 sm:px-6 lg:px-8 shadow-sm">
        <div class="flex items-center gap-4">
            <img src="../assets/images/bank-logo.png" alt="bank-Logo" class="h-8 w-auto">
            <h1 class="text-xl font-bold text-[var(--primary-color)]">Core Bank</h1>
        </div>
        <div class="flex items-center gap-6">
            <nav class="hidden md:flex items-center gap-6 text-sm font-medium">
                <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
                   href="${pageContext.request.contextPath}/user/index.jsp">Dashboard</a>
                <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
                   href="#">Transactions</a>
                <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
                   href="#">Reports</a>
            </nav>
            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/logout">
                    <button class="flex items-center gap-2 rounded-md border border-[var(--border-color)] px-3 py-2 text-sm font-medium text-[var(--text-secondary)] transition-colors hover:bg-gray-100 hover:text-[var(--primary-color)]">
                        <i class="material-icons !text-xl">logout</i>
                        <span>Logout</span>
                    </button>
                </a>
                <button>
                    <div class="h-10 w-10 rounded-full bg-cover bg-center"
                         style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuDeu_UxwUppi5fpWRYVmYbPCrWPHLlGc-J9joRviatDJmaXTCj4vD-SgtLJYSLYQmTU9xIrcDhyeTdtCGN4Cp_rH6_deZnntFqIZvYRPKLom_rulVhRzTQyZZS0N8CDt87LIbHtGYjgKOE3s7vhZCcopATQFGO94GtUzvchhZkOBYtJQYdG9dl1kNVDdZsfcxRlOj3TL79fM-3Z6hMnEsQsY9LBlfcmMqS_kVOOo8Oaz6RKR5BFqMNJLCX3WcREEYymjl-Jh5oHbrw");'></div>
                </button>
            </div>
        </div>
    </header>
    <main class="flex-grow bg-[var(--background-color)] p-4 sm:p-6 lg:p-8">
        <div class="mx-auto max-w-7xl">
            <div class="mb-8">
                <h2 class="text-3xl font-bold text-[var(--text-primary)]">Customer Dashboard</h2>
                <p class="mt-1 text-lg text-[var(--text-secondary)]">Welcome back, <span
                        class="font-semibold text-[var(--secondary-color)]">${pageContext.request.userPrincipal.name}</span>!</p>
            </div>
            <div class="grid grid-cols-1 gap-8 lg:grid-cols-3">
                <div class="lg:col-span-2 space-y-8">
                    <div class="flex flex-col justify-center rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                        <h3 class="text-base font-medium text-[var(--text-secondary)]">Current Account Balance</h3>
                        <p class="mt-2 text-4xl font-extrabold text-[var(--primary-color)]">$12,345.67</p>
                        <p class="mt-4 text-sm text-[var(--text-secondary)]">Available Balance as of today</p>
                    </div>
                    <div class="rounded-lg bg-[var(--card-background)] p-6 shadow-md">
                        <h3 class="text-xl font-semibold text-[var(--text-primary)] mb-4">Customer Actions</h3>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                            <div class="group flex items-center gap-4 rounded-lg p-4 transition-colors hover:bg-gray-50">
                                <div class="flex-shrink-0">
                                    <div class="w-12 h-12 bg-cover bg-center rounded-full"
                                         style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuAoMlBdbCD_x4owsHUlFZIhVqvI0Hdll-Vl4SEna620p1UV-XFw3N7g-B3uGNlGd8VxJgS_OGdU_2fjW6r42dfl5Z6L2vGuwXUDTHv4VHuy2vyTrSA26Tsy_mmi2-XqKfU8Lx6SrGXSQC859ahr5PbZfUCUKVlHYCOfHH9jpKS0-sLtXbQgKsFFZL5PMMJD4I1gaiN0Stack3Yotdz-lPLgskRzYf0xswsYDRJVFISQD6HGYWr0espefKzM2RMirR8CJkpz8_CS2qc");'></div>
                                </div>
                                <div class="flex-grow">
                                    <h4 class="text-base font-bold text-[var(--primary-color)]">View Account</h4>
                                    <p class="mt-1 text-sm text-[var(--text-secondary)]">Check balance and details.</p>
                                </div>
                                <a class="flex items-center text-sm font-semibold text-[var(--secondary-color)] hover:opacity-80 transition-opacity"
                                   href="#">
                                    <i class="material-icons text-xl">arrow_forward</i>
                                </a>
                            </div>
                            <div class="group flex items-center gap-4 rounded-lg p-4 transition-colors hover:bg-gray-50">
                                <div class="flex-shrink-0">
                                    <div class="w-12 h-12 bg-cover bg-center rounded-full"
                                         style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuCmAI67pc3GuBUv6EdD6g_fVzBYfRNFpJ7W9ybOS5l_MR8F3zvMuo501IpCs9g75-mw2G2o0_gmk_BPvd3yL4e5MT6X887e6B7Ra9kQDaB-SsnXejG4RztuWSDNSn9NwXuvalhEQX-S3-xkUvAZvIIYkGmwPUiRTEyTchzwUOPgQQLUwKUkbw_SJwaWbPw_bZHi7xaX9cgWg-fejXkaTRwq2HJ-fqyCJ7rRgbX40f1oPq9c1-Q6E4evYSwdnEenAtuySvkNDeiHYbs");'></div>
                                </div>
                                <div class="flex-grow">
                                    <h4 class="text-base font-bold text-[var(--primary-color)]">Transaction History</h4>
                                    <p class="mt-1 text-sm text-[var(--text-secondary)]">Review past transactions.</p>
                                </div>
                                <a class="flex items-center text-sm font-semibold text-[var(--secondary-color)] hover:opacity-80 transition-opacity"
                                   href="#">
                                    <i class="material-icons text-xl">arrow_forward</i>
                                </a>
                            </div>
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
                                <button class="mt-3 w-full rounded-md bg-[var(--primary-color)] px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition-colors hover:bg-[var(--primary-color)]/90 focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2">
                                    Send Money
                                </button>
                            </div>
                            <div class="border-t border-[var(--border-color)] my-4"></div>
                            <div>
                                <h4 class="flex items-center text-base font-bold text-[var(--primary-color)]">
                                    <i class="material-icons mr-2 text-[var(--secondary-color)] !text-xl">schedule</i>
                                    Schedule Transfer
                                </h4>
                                <p class="mt-1 text-sm text-[var(--text-secondary)]">Set up future or recurring
                                    transfers.</p>
                                <button class="mt-3 w-full rounded-md border border-[var(--primary-color)] bg-transparent px-4 py-2.5 text-sm font-semibold text-[var(--primary-color)] shadow-sm transition-colors hover:bg-blue-50 focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2">
                                    Schedule Now
                                </button>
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