package lk.thidas.app.core.exception;

import jakarta.ejb.ApplicationException;

@ApplicationException(rollback = true)
public class AccountCreateException extends RuntimeException {
  public AccountCreateException(String message) {
    super(message);
  }
}
