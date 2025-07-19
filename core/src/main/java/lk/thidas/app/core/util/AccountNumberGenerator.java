package lk.thidas.app.core.util;

import jakarta.persistence.EntityManager;

import java.util.Random;

public class AccountNumberGenerator {

    private static final Random RANDOM = new Random();

    public static String generateUniqueAccountNumber(EntityManager em) {
        String accountNumber;
        do {
            long number = 1_000_000_000L + (long)(RANDOM.nextDouble() * 9_000_000_000L);
            accountNumber = String.format("%010d", number);
        } while (isAccountNumberExists(em, accountNumber));
        return accountNumber;
    }

    private static boolean isAccountNumberExists(EntityManager em, String accountNumber) {
        Long count = em.createQuery("SELECT COUNT(a) FROM Account a WHERE a.accountNumber = :accountNumber", Long.class)
                .setParameter("accountNumber", accountNumber)
                .getSingleResult();
        return count > 0;
    }
}

