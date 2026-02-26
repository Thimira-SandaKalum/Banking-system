package lk.jiat.system.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Customer;
import lk.jiat.system.core.service.AccountService;

import java.util.List;
import java.util.Random;

@Stateless
public class AccountServiceBean implements AccountService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public void createAccount(Account account) {
        em.persist(account);
    }

    @Override
    public void updateAccount(Account account) {
        em.merge(account);
    }

    @Override
    public String generateAccountNo() {

//        Long count;

//        do {
            Random random = new Random();
            // Generate first digit (1-9 to ensure 12 digits)
            long firstDigit = 1 + random.nextInt(9);
            // Generate remaining 11 digits
            long remaining = random.nextLong() % 100000000000L;
            // Combine and format as 12-digit string
            String accountNo = String.format("%01d%011d", firstDigit, Math.abs(remaining));


//            count = em.createNamedQuery("Account.CheckAccNoCount", Long.class)
//                    .setParameter("accountNo", accountNo)
//                    .getSingleResult();
//
//        } while (count > 0);
    return accountNo;
    }

    @Override
    public List<Account> getAccountsByCustomer(Customer customer) {
        try {
            return em.createNamedQuery("Account.findByCustomer", Account.class)
                    .setParameter("customer", customer)
                    .getResultList();
        }catch (NoResultException e) {
            e.printStackTrace();
        }

        return List.of();
    }

    @Override
    public Account getAccountByAccountNo(String accountNo) {
        try{
            return em.createNamedQuery("Account.findByAccountNo", Account.class)
                    .setParameter("accountNo", accountNo)
                    .getSingleResult();
        }catch (NoResultException e) {
            e.printStackTrace();
        };
        return null;
    }

    @Override
    public List<Account> getAllAccounts() {
        try{
            return em.createNamedQuery("Account.getAll", Account.class)
                    .getResultList();
        }catch (NoResultException e) {
            e.printStackTrace();
        }
        return List.of();
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public void debitFromAccount(String accountNo, double amount) {
        try {
            Account account = em.createNamedQuery("Account.findByAccountNo", Account.class)
                    .setParameter("accountNo", accountNo)
                    .getSingleResult();
            if (account.getBalance() >= amount) {
                account.setBalance(account.getBalance() - amount);
                em.merge(account);
            }


        } catch (NoResultException e) {
            e.printStackTrace();
        }
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public void creditToAccount(String accountNo, double amount) {
        try {
            Account account = em.createNamedQuery("Account.findByAccountNo", Account.class)
                    .setParameter("accountNo", accountNo)
                    .getSingleResult();
            if (amount > 0) {
                account.setBalance(account.getBalance() + amount);
            }
            em.merge(account);

        } catch (NoResultException e) {
            e.printStackTrace();
        }

    }
}
