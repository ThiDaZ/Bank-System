<header class="sticky top-0 z-10 flex h-16 items-center justify-between border-b border-[var(--border-color)] bg-[var(--card-background)] px-4 sm:px-6 lg:px-8 shadow-sm">
    <div class="flex items-center gap-4">
        <img src="${pageContext.request.contextPath}/assets/images/bank-logo.png" alt="bank-Logo" class="h-8 w-auto">
        <h1 class="text-xl font-bold text-[var(--primary-color)]">Core Bank</h1>
    </div>
    <div class="flex items-center gap-6">
        <nav class="hidden md:flex items-center gap-6 text-sm font-medium">
            <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
               href="${pageContext.request.contextPath}/admin/index.jsp">Dashboard</a>
            <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
               href="${pageContext.request.contextPath}/admin/account-management.jsp">Accounts</a>
            <a class="text-[var(--text-secondary)] hover:text-[var(--secondary-color)] transition-colors"
               href="${pageContext.request.contextPath}/admin/transaction-history.jsp">Transactions</a>
        </nav>
        <div class="flex items-center gap-4">
            <a href="${pageContext.request.contextPath}/logout">
                <button class="flex items-center gap-2 rounded-md border border-[var(--border-color)] px-3 py-2 text-sm font-medium text-[var(--text-secondary)] transition-colors hover:bg-gray-100 hover:text-[var(--primary-color)]">
                    <i class="material-icons !text-xl">logout</i>
                    <span>Logout</span>
                </button>
            </a>
            <div class="hidden items-center gap-2 text-sm md:flex">
                <span class="text-[var(--text-secondary)]">Logged in as</span>
                <span class="font-semibold text-[var(--text-primary)]">${pageContext.request.userPrincipal.name}</span>
            </div>
            <button>
                <div class="h-10 w-10 rounded-full bg-cover bg-center"
                     style='background-image: url("https://lh3.googleusercontent.com/aida-public/AB6AXuDeu_UxwUppi5fpWRYVmYbPCrWPHLlGc-J9joRviatDJmaXTCj4vD-SgtLJYSLYQmTU9xIrcDhyeTdtCGN4Cp_rH6_deZnntFqIZvYRPKLom_rulVhRzTQyZZS0N8CDt87LIbHtGYjgKOE3s7vhZCcopATQFGO94GtUzvchhZkOBYtJQYdG9dl1kNVDdZsfcxRlOj3TL79fM-3Z6hMnEsQsY9LBlfcmMqS_kVOOo8Oaz6RKR5BFqMNJLCX3WcREEYymjl-Jh5oHbrw");'></div>
            </button>
        </div>
    </div>
</header>