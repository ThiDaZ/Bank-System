package lk.thidas.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.thidas.app.core.model.Account;
import lk.thidas.app.core.model.InterestRates;
import lk.thidas.app.core.model.InterestType;
import lk.thidas.app.core.service.AccountService;

import java.util.List;

@Stateless
public class AccountSessionBean implements AccountService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public Account getAccountById(Long id) {
        return em.find(Account.class, id);
    }

    @Override
    public Account getAccountByCustomerID(Long customerId) {

        return em.createNamedQuery("Account.findByCustomerId", Account.class)
                .setParameter("customerId", customerId)
                .getSingleResult();

    }

    @Override
    public List<Account> getAllAccount() {
        return em.createNamedQuery("Account.findAll", Account.class).getResultList();
    }

    @Override
    public void createAccount(Account account) {
        em.persist(account);
    }

    @Override
    public void updateAccount(Account account) {
        em.merge(account);
    }

    @Override
    public void changeStatusAccount(Long id, String accountStatus) {

    }

    @Override
    public double getInterestRate() {
        InterestRates interestRates = em.createNamedQuery("InterestRates.findByInterestType", InterestRates.class)
                .setParameter("interestType", InterestType.SAVINGS).getSingleResult();
        return interestRates.getRate();
    }
}
