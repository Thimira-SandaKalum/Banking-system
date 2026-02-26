package lk.jiat.system.core.entity;

import jakarta.persistence.*;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "accounts")
@NamedQueries({
        @NamedQuery(name="Account.checkAccNoCount",query = "SELECT COUNT(a) FROM Account a WHERE a.accountNo =:accountNo"),
        @NamedQuery(name ="Account.findByCustomer",query = "SELECT a FROM Account a WHERE a.customer=:customer"),
        @NamedQuery(name = "Account.findByAccountNo", query = "SELECT a FROM Account a WHERE a.accountNo=:accountNo"),
        @NamedQuery(name ="Account.getAll", query = "SELECT a FROM Account a")
})
public class Account implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    @Column(unique = true)
    private String accountNo;
    private double balance;
    @ManyToOne
    @JoinColumn(name = "customer_id")
    private Customer customer;
    @OneToMany(mappedBy = "sourceAccount", cascade = CascadeType.ALL)
    private List<Transaction> debitTransactions = new ArrayList<Transaction>();
    @OneToMany(mappedBy = "destinationAccount", cascade = CascadeType.ALL)
    private List<Transaction> creditTransactions = new ArrayList<Transaction>();

    public Account() {
    }

    public Account(String accountNo, double balance, Customer customer) {
        this.accountNo = accountNo;
        this.balance = balance;
        this.customer = customer;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getAccountNo() {
        return accountNo;
    }

    public void setAccountNo(String accountNo) {
        this.accountNo = accountNo;
    }

    public double getBalance() {
        return balance;
    }

    public void setBalance(double balance) {
        this.balance = balance;
    }

    public Customer getCustomer() {
        return customer;
    }

    public void setCustomer(Customer customer) {
        this.customer = customer;
    }

}
