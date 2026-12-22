package lk.thidas.app.core.util;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PasswordHasherTest {

    @Test
    void acceptsTheRightPassword() {
        assertTrue(PasswordHasher.verify("S3cret!පස්", PasswordHasher.hash("S3cret!පස්")));
    }

    @Test
    void rejectsAWrongPasswordIncludingDifferentCase() {
        String stored = PasswordHasher.hash("S3cret!");

        assertFalse(PasswordHasher.verify("s3cret!", stored));
        assertFalse(PasswordHasher.verify("", stored));
        assertFalse(PasswordHasher.verify(null, stored));
    }

    @Test
    void doesNotContainThePasswordAndUsesANewSaltEachTime() {
        String first = PasswordHasher.hash("S3cret!");
        String second = PasswordHasher.hash("S3cret!");

        assertFalse(first.contains("S3cret!"));
        assertNotEquals(first, second);
    }

    @Test
    void rejectsPlainTextAndMalformedStoredValues() {
        assertFalse(PasswordHasher.verify("admin123", "admin123"));
        assertFalse(PasswordHasher.verify("admin123", null));
        assertFalse(PasswordHasher.verify("admin123", "pbkdf2_sha256$abc$c2FsdA==$aGFzaA=="));
        assertFalse(PasswordHasher.verify("admin123", "pbkdf2_sha256$1000$***$aGFzaA=="));
        assertFalse(PasswordHasher.verify("admin123", "pbkdf2_sha256$0$c2FsdA==$aGFzaA=="));
    }
}
