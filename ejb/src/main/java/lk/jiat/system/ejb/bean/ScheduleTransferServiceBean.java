package lk.jiat.system.ejb.bean;

import jakarta.annotation.Resource;
import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.system.core.entity.Account;
import lk.jiat.system.core.entity.Transaction;
import lk.jiat.system.core.entity.TransactionType;
import lk.jiat.system.core.model.ScheduleInfo;
import lk.jiat.system.core.service.AccountService;
import lk.jiat.system.core.service.ScheduleTransferService;
import lk.jiat.system.core.service.TransactionService;

import java.io.Serializable;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Stateless
public class ScheduleTransferServiceBean implements ScheduleTransferService {

    @Resource
    private TimerService timerService;

    @PersistenceContext
    private EntityManager em;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    public ScheduleInfo scheduleTransfer(String sourceAccountNo, String destinationAccountNo, double amount, LocalDateTime scheduleTime) {

        LocalDateTime now = LocalDateTime.now();

        Duration duration = Duration.between(now, scheduleTime);
        long delayTime = duration.toMillis();

        ScheduleInfo scheduleInfo = new ScheduleInfo(sourceAccountNo, destinationAccountNo, amount);
        TimerConfig timerConfig = new TimerConfig(scheduleInfo, false);
        timerService.createSingleActionTimer(delayTime, timerConfig);

        return scheduleInfo;

    }

    @Timeout
    public void timeout(Timer timer) {

        Serializable info = timer.getInfo();
        if (info instanceof ScheduleInfo) {
            ScheduleInfo scheduleInfo = (ScheduleInfo) timer.getInfo();

            Account sourceAcc = accountService.getAccountByAccountNo(scheduleInfo.getSourceAccountNo());
            Account destinationAcc = accountService.getAccountByAccountNo(scheduleInfo.getDestinationAccountNo());

            accountService.debitFromAccount(scheduleInfo.getSourceAccountNo(), scheduleInfo.getAmount());
            accountService.creditToAccount(scheduleInfo.getDestinationAccountNo(),scheduleInfo.getAmount());

            System.out.println("SCHEDULE TRANSFER SUCCESS");
            //transaction persist
            Transaction transaction = new Transaction();
            transaction.setAmount(scheduleInfo.getAmount());
            transaction.setDateTime(LocalDateTime.now());
            transaction.setTransactionType(TransactionType.TRANSFER);
            transaction.setSourceAccount(sourceAcc);
            transaction.setDestinationAccount(destinationAcc);

            transactionService.createTransaction(transaction);
        }

    }
}
