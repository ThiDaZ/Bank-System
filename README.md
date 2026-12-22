# Core Banking System

A multi-module **Core Banking Web Application** built with **Jakarta EE 10** for an academic assignment. It provides separate portals for **customers** (balances, instant transfers, scheduled transfers, transaction history) and **bank admins** (customer onboarding, account status management, daily system reports).

---

## Tech Stack

- **Language & Build:** Java 11, Apache Maven (Multi-module EAR)
- **Backend:** Jakarta EE 10 (EJB, Servlets, JTA, Jakarta Security)
- **Database & ORM:** MySQL 8, Hibernate 6.6 (JPA 3.1)
- **Frontend:** JSP, JSTL, Tailwind CSS
- **App Server:** Payara Server 6 / Eclipse GlassFish 7

---

## What It Does

### For Customers (`/user/*`)
- **Dashboard & Account View:** Check current balance, account number, status, and total interest earned.
- **Instant Transfers:** Send money to another 10-digit account with balance checks and a printable receipt screen.
- **Scheduled Transfers:** Pick a future date and time to send money. The funds are held right away and transferred automatically when the timer fires.
- **History:** Track past credits, debits, interest payouts, and scheduled transfer statuses.

### For Admins (`/admin/*`)
- **Admin Dashboard:** View daily summaries generated at midnight (transaction counts, scheduled transfers, and interest payouts).
- **Create Customer Accounts:** Register a new user, customer profile, unique 10-digit account number, and opening deposit (minimum 500) in one step.
- **Account Management:** Browse all accounts and switch statuses between `ACTIVE`, `INACTIVE`, and `CLOSED`.
- **Full Transaction Log:** Monitor every deposit, transfer, scheduled transfer, and interest credit across the bank.

---

## How It Works Under the Hood

Rather than putting everything into one WAR file, the project is split into separate Maven modules packaged together as an **EAR (`bank-ear.ear`)**:

- **`core`** — Shared JPA entities, DTOs, exceptions, EJB interfaces, `persistence.xml`, and helpers (`AccountNumberGenerator`, `InterestCalculatorUtil`).
- **`auth`**, **`customer`**, **`account`**, **`transaction`**, **`timer`** — Stateless/Singleton EJB modules handling each part of the business logic.
- **`web`** — Servlets, authentication/role filters, and JSP pages.
- **`ear`** — Bundles all modules into one deployable archive under context root `/bank`.

### Key Technical Details
- **Atomic Transactions (JTA):** Account creation (user + customer + account + initial deposit) and fund transfers (debit + credit + transaction record) run inside JTA transactions so partial updates roll back if anything fails.
- **Scheduled Transfers with EJB `TimerService`:** `SchedulerTransactionBean` deducts the amount when the user schedules a transfer (preventing double-spending), creates a persistent single-action timer, and runs the transfer in `@Timeout`. If it fails, the funds are automatically credited back.
- **Automated Midnight Jobs (`@Schedule`):**
  - `InterestSchedulerBean` calculates daily savings interest (`balance * (annualRate / 100 / 365)`) for all active accounts at `00:00` and saves a report.
  - `TimerSessionBean` logs daily transaction and scheduled-transfer counts at `00:00` for the admin dashboard.
- **Password Hashing:** `PasswordHasher` stores salted PBKDF2 hashes (HMAC-SHA256, 600,000 iterations) and login checks them in constant time. Users saved by older versions with plain-text passwords can't sign in until their password is replaced with a hash.
- **Role-Based Security:** Uses a custom Jakarta Security `HttpAuthenticationMechanism` (`AuthMechanism`) and `IdentityStore` (`AppIdentityStore`), URL constraints in `web.xml`, `@RolesAllowed` on EJB methods, and a filter (`LoginPageBlocker`) to redirect logged-in users away from the login screen.

---

## Project Structure

```text
Bank-System/
├── core/           # Entities, DTOs, service interfaces, utilities, persistence.xml
├── auth/           # Login & user EJB
├── customer/       # Customer profile EJB
├── account/        # Account creation & balance EJB
├── transaction/    # Transfers & scheduled transfer timer EJB
├── timer/          # Midnight interest & reporting EJB jobs
├── web/            # Servlets, security config, and JSP UI
├── ear/            # EAR packaging (/bank)
└── pom.xml         # Parent Maven configuration
```

---

## Running Locally

### Prerequisites
- JDK 11+
- Apache Maven 3.8+
- MySQL 8+
- GlassFish 7 or Payara 6 (Full Platform)

### Setup Steps

1. **Create the MySQL database:**
   ```sql
   CREATE DATABASE bank_system;
   ```

2. **Configure the JDBC Resource on your server:**
   - Add `mysql-connector-j-8.0.33.jar` to your GlassFish/Payara domain `lib` folder.
   - Create a MySQL connection pool pointing to `jdbc:mysql://localhost:3306/bank_system`.
   - Register a JDBC resource named **`jdbc/__bank`** (matches `persistence.xml`).

3. **Build the project:**
   ```bash
   mvn clean package
   ```
   This builds `ear/target/bank-ear.ear`.

4. **Deploy & seed starter data:**
   - Deploy `ear/target/bank-ear.ear` to your server (context root: `/bank`).
   - Hibernate (`hbm2ddl.auto=update`) will generate the tables on startup.
   - Passwords are stored as salted PBKDF2 hashes, so create a hash for the admin password first (it asks for the password):
     ```bash
     java -cp core/target/bank-core.jar lk.thidas.app.core.util.PasswordHasher
     ```
   - Insert an admin login with that hash and a savings interest rate so you can sign in and test:
     ```sql
     INSERT INTO users (username, password, userRole, userStatus)
     VALUES ('admin', '<paste the hash here>', 'ADMIN', 'ACTIVE');

     INSERT INTO interest_rates (rate, interestType)
     VALUES (4.75, 'SAVINGS');
     ```

5. **Open in browser:**
   ```text
   http://localhost:8080/bank/
   ```
