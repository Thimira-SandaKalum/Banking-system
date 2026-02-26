package lk.jiat.system.ejb.bean;

import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Transaction;
import lk.jiat.system.core.entity.TransactionType;
import lk.jiat.system.core.service.AccountService;
import lk.jiat.system.core.service.InterestService;
import lk.jiat.system.core.service.TransactionService;

import java.time.LocalDateTime;
import java.util.List;

@Singleton
public class InterestServiceBean implements InterestService {
    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    @Schedule(hour = "0", minute = "0", second = "0")
    public void calculateInterest() {
        List<Account> accounts = accountService.getAllAccounts();
        for (Account account : accounts) {
            double interest = account.getBalance() * 0.0005; // Example: 0.05% daily interest
            account.setBalance(account.getBalance() + interest);

            System.out.println("INTEREST Calculated: ");

            accountService.creditToAccount(account.getAccountNo(),account.getBalance());

            Transaction transaction = new Transaction();
            transaction.setTransactionType(TransactionType.INTERST);
            transaction.setAmount(interest);
            transaction.setDateTime(LocalDateTime.now());
            transaction.setDestinationAccount(account);

            transactionService.createTransaction(transaction);
        }
    }


}
