package lk.jiat.system.ejb.bean;

import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Transaction;
import lk.jiat.system.core.entity.TransactionType;
import lk.jiat.system.core.service.AccountService;
import lk.jiat.system.core.service.ScheduleTransferService;
import lk.jiat.system.core.service.TransactionService;
import lk.jiat.system.core.service.fundTransferService;

import java.time.LocalDateTime;

@Stateless
public class fundTransferServiceBean implements fundTransferService {
    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private ScheduleTransferService scheduleTransferService;

    @EJB
    private TransactionService transactionService;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void normalFundTransfer(String sourceAccountNo, String destinationAccountNo, double amount) {
        accountService.debitFromAccount(sourceAccountNo, amount);
        accountService.creditToAccount(destinationAccountNo, amount);

        Account sourceAccount = accountService.getAccountByAccountNo(sourceAccountNo);
        Account destinationAccount = accountService.getAccountByAccountNo(destinationAccountNo);
        // persist to transaction
        Transaction transaction = new Transaction(amount,LocalDateTime.now(),TransactionType.TRANSFER,sourceAccount,destinationAccount);
        transactionService.createTransaction(transaction);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void scheduleFundTransfer(String sourceAccountNo, String destinationAccountNo, double amount, LocalDateTime dateTime) {
        scheduleTransferService.scheduleTransfer(sourceAccountNo, destinationAccountNo, amount, dateTime);
    }
}
