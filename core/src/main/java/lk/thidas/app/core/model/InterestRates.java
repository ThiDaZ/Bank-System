package lk.thidas.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;

@Entity
@Table(name = "interest_rates")
@NamedQueries({
        @NamedQuery(name = "InterestRates.findByInterestType", query = "SELECT i FROM InterestRates i WHERE i.interestType = :interestType")
})
public class InterestRates implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private double rate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private InterestType interestType;

    public InterestRates() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public double getRate() {
        return rate;
    }

    public void setRate(double rate) {
        this.rate = rate;
    }

    public InterestType getInterestType() {
        return interestType;
    }

    public void setInterestType(InterestType interestType) {
        this.interestType = interestType;
    }
}
