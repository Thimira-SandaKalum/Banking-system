package lk.jiat.system.core.model;

import java.io.Serializable;

public class ScheduleInfo implements Serializable {
    private final String sourceAccountNo;
    private final String destinationAccountNo;
    private final double amount;

    public ScheduleInfo(String sourceAccountNo, String destinationAccountNo, double amount) {
        this.sourceAccountNo = sourceAccountNo;
        this.destinationAccountNo = destinationAccountNo;
        this.amount = amount;
    }

    public String getSourceAccountNo() {
        return sourceAccountNo;
    }

    public String getDestinationAccountNo() {
        return destinationAccountNo;
    }

    public double getAmount() {
        return amount;
    }
}
