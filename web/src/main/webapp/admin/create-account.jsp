<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Created by IntelliJ IDEA.
  User: thidas
  Date: 18/07/2025
  Time: 00:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>Core Bank Create Account</title>
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/images/bank-logo.png"/>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;700;800&amp;display=swap"
          rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
    <style type="text/tailwindcss">
        :root {
            --banking-blue: #0d1b1a;
            --banking-green: #11d4c1;
            --banking-error-red: #f87171;
            --banking-error-light-red: #fef2f2;
            --banking-error-text-red: #b91c1c;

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

        .form-input {
            @apply w-full rounded-lg border border-gray-300 bg-white px-4 py-3 text-base text-[var(--banking-blue)] transition-colors duration-300 placeholder:text-gray-400 focus:border-[var(--banking-green)] focus:outline-none focus:ring-1 focus:ring-[var(--banking-green)];
        }
    </style>
</head>
<body>
<div class="relative flex min-h-screen flex-col overflow-x-hidden">
    <%@include file="../components/adminNavigation.jsp" %>
    <main class="flex-1 bg-[var(--background-color)]">
        <div class="mx-auto max-w-4xl px-4 py-16 sm:px-6 lg:px-8">
            <div class="w-full">
                <div class="mb-10 text-center">
                    <h2 class="text-4xl font-extrabold tracking-tight text-[var(--banking-blue)] sm:text-5xl">Create a
                        New Bank Account</h2>
                    <p class="mt-4 text-lg text-gray-600">Fill out the form below to get started.</p>
                </div>
                <c:if test="${not empty requestScope['jakarta.servlet.error.message']}">
                    <div class="mb-8 rounded-lg border border-[var(--banking-error-red)] bg-[var(--banking-error-light-red)] p-4">
                        <div class="flex items-start">
                            <div class="flex-shrink-0">
                                <svg class="h-5 w-5 text-[var(--banking-error-text-red)]" fill="currentColor"
                                     viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg">
                                    <path clip-rule="evenodd"
                                          d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.28 7.22a.75.75 0 00-1.06 1.06L8.94 10l-1.72 1.72a.75.75 0 101.06 1.06L10 11.06l1.72 1.72a.75.75 0 101.06-1.06L11.06 10l1.72-1.72a.75.75 0 00-1.06-1.06L10 8.94 8.28 7.22z"
                                          fill-rule="evenodd"></path>
                                </svg>
                            </div>
                            <div class="ml-3">
                                <h3 class="text-sm font-medium text-[var(--banking-error-text-red)]">
                                    There were errors
                                    in your submission</h3>
                                <div class="mt-2 text-sm text-[var(--banking-error-text-red)]">
                                    <ul class="list-disc space-y-1 pl-5">
                                        <li>${requestScope['jakarta.servlet.error.message']}</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>


                <form action="${pageContext.request.contextPath}/createAccount" class="space-y-10" method="POST">
                    <div class="rounded-2xl border border-gray-200 bg-white p-8 shadow-sm">
                        <div class="border-b border-gray-200 pb-6">
                            <h3 class="text-xl font-semibold leading-7 text-[var(--banking-blue)]">User Details</h3>
                            <p class="mt-1 text-sm text-gray-500">Create login credentials for the new account.</p>
                        </div>
                        <div class="grid grid-cols-1 gap-x-6 gap-y-8 pt-8 sm:grid-cols-6">
                            <div class="sm:col-span-3">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="username">Username</label>
                                <div class="mt-2">
                                    <input class="form-input" id="username" name="username"
                                           placeholder="e.g., johndoe99" type="text"/>
                                </div>
                            </div>
                            <div class="sm:col-span-3">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="password">Password</label>
                                <div class="mt-2">
                                    <input class="form-input" id="password" name="password" placeholder="••••••••"
                                           type="password"/>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="rounded-2xl border border-gray-200 bg-white p-8 shadow-sm">
                        <div class="border-b border-gray-200 pb-6">
                            <h3 class="text-xl font-semibold leading-7 text-[var(--banking-blue)]">Customer Details</h3>
                            <p class="mt-1 text-sm text-gray-500">Provide the personal details of the account
                                holder.</p>
                        </div>
                        <div class="grid grid-cols-1 gap-x-6 gap-y-8 pt-8 sm:grid-cols-6">
                            <div class="sm:col-span-3">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="first-name">First Name</label>
                                <div class="mt-2">
                                    <input class="form-input" id="first-name" name="first-name" placeholder="John"
                                           type="text"/>
                                </div>
                            </div>
                            <div class="sm:col-span-3">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="last-name">Last Name</label>
                                <div class="mt-2">
                                    <input class="form-input" id="last-name" name="last-name" placeholder="Doe"
                                           type="text"/>
                                </div>
                            </div>
                            <div class="sm:col-span-4">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="email">Email address</label>
                                <div class="mt-2">
                                    <input class="form-input" id="email" name="email" placeholder="john.doe@example.com"
                                           type="email"/>
                                </div>
                            </div>
                            <div class="sm:col-span-2">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="phone">Phone</label>
                                <div class="mt-2">
                                    <input class="form-input" id="phone" name="phone" placeholder="(077) 123-4567"
                                           type="tel"/>
                                </div>
                            </div>
                            <div class="col-span-full">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="address">Address</label>
                                <div class="mt-2">
                                    <input class="form-input" id="address" name="address"
                                           placeholder="123 Main St, Anytown, USA" type="text"/>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="rounded-2xl border border-gray-200 bg-white p-8 shadow-sm">
                        <div class="border-b border-gray-200 pb-6">
                            <h3 class="text-xl font-semibold leading-7 text-[var(--banking-blue)]">Account Details</h3>
                            <p class="mt-1 text-sm text-gray-500">Specify the initial deposit for the new account.</p>
                        </div>
                        <div class="grid grid-cols-1 gap-x-6 gap-y-8 pt-8 sm:grid-cols-6">
                            <div class="sm:col-span-3">
                                <label class="block text-sm font-medium leading-6 text-[var(--banking-blue)]"
                                       for="opening-deposit">Opening Deposit</label>
                                <div class="relative mt-2">
                                    <input class="form-input pl-7" id="opening-deposit" name="opening-deposit"
                                           placeholder="0.00" min="500.0" type="number"/>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="flex justify-end pt-4">
                        <button class="w-full rounded-lg bg-[var(--primary-color)] px-8 py-3.5 text-base font-semibold text-[var(--background-color)] shadow-sm transition-transform duration-200 hover:scale-105 hover:bg-opacity-90 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[var(--banking-green)] sm:w-auto"
                                type="submit">Create Account
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>

</body>
</html>