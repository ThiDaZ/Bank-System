<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 10/07/2025
  Time: 20:47
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Banking System - Login</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <style type="text/tailwindcss">
        :root {
            --primary-color: #003366;
            --primary-color-hover: #002244;
            --secondary-color: #009933;
            --text-primary: #1F2937;
            --text-secondary: #6B7280;
            --background-color: #F0F4F8;
            --border-color: #BCCCDC;
            --error-bg-color: #FEE2E2;
            --error-text-color: #B91C1C;
            --error-border-color: #FCA5A5;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--background-color);
        }
    </style>
</head>
<body class="bg-[var(--background-color)]">

<div class="flex min-h-screen items-center justify-center bg-[var(--background-color)] py-12 px-4 sm:px-6 lg:px-8">
    <div class="w-full max-w-md space-y-8">

        <div>
            <img class="mx-auto h-12 w-auto" src="assets/images/bank-logo.png" alt="bank-logo"/>
            <h2 class="mt-6 text-center text-3xl font-bold tracking-tight text-[var(--primary-color)]">
                Core Banking System
            </h2>
            <p class="mt-2 text-center text-sm text-[var(--text-secondary)]">
                Please sign in to your account
            </p>
        </div>

        <c:if test="${not empty requestScope['jakarta.servlet.error.message']}">
            <div class="rounded-md border border-[var(--error-border-color)] bg-[var(--error-bg-color)] p-4">
                <div class="flex">
                    <div class="flex-shrink-0">
                        <svg class="h-5 w-5 text-[var(--error-text-color)]" fill="currentColor" viewBox="0 0 20 20"
                             xmlns="http://www.w3.org/2000/svg">
                            <path clip-rule="evenodd"
                                  d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z"
                                  fill-rule="evenodd"></path>
                        </svg>
                    </div>
                    <div class="ml-3">
                        <h3 class="text-sm font-medium text-[var(--error-text-color)]">There were errors with your
                            submission</h3>
                        <div class="mt-2 text-sm text-[var(--error-text-color)]">
                            <ul class="list-disc space-y-1 pl-5" role="list">
                                <li>${requestScope['jakarta.servlet.error.message']}</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
        <form action="${pageContext.request.contextPath}/login" class="mt-8 space-y-6" method="POST">
            <div class="-space-y-px rounded-md shadow-sm">
                <div>
                    <label class="sr-only" for="username">Username</label>
                    <input autocomplete="username"
                           class="relative block w-full appearance-none rounded-t-md border border-[var(--border-color)] px-3 py-3 text-[var(--text-primary)] placeholder-gray-500 focus:z-10 focus:border-[var(--secondary-color)] focus:outline-none focus:ring-[var(--secondary-color)] sm:text-sm"
                           id="username" name="username" placeholder="Username" required="" type="text"/>
                </div>
                <div>
                    <label class="sr-only" for="password">Password</label>
                    <input autocomplete="current-password"
                           class="relative block w-full appearance-none rounded-b-md border border-[var(--border-color)] px-3 py-3 text-[var(--text-primary)] placeholder-gray-500 focus:z-10 focus:border-[var(--secondary-color)] focus:outline-none focus:ring-[var(--secondary-color)] sm:text-sm"
                           id="password" name="password" placeholder="Password" required="" type="password"/>
                </div>
            </div>
            <div>
                <button class="group relative flex w-full justify-center rounded-md border border-transparent bg-[var(--primary-color)] py-3 px-4 text-sm font-semibold text-white hover:bg-[var(--primary-color-hover)] focus:outline-none focus:ring-2 focus:ring-[var(--secondary-color)] focus:ring-offset-2"
                        type="submit">
                    Log in
                </button>
            </div>
        </form>
    </div>
</div>

</body>
</html>
