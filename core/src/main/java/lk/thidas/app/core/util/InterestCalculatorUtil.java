package lk.thidas.app.core.util;


import java.math.BigDecimal;
import java.math.RoundingMode;

public class InterestCalculatorUtil {

    private static final int SCALE = 10;
    private static final int FINAL_SCALE = 2;

    /**
     * Calculates daily interest.
     *
     * @param balance        The account balance
     * @param annualRate     The fixed annual interest rate as percentage (e.g., 4.75 for 4.75%)
     * @return               The calculated interest rounded to 2 decimal places
     */
    public static double calculateDailyInterest(double balance, double annualRate) {
        if (balance <= 0 || annualRate <= 0) return 0.0;

        BigDecimal balanceBD = BigDecimal.valueOf(balance);
        BigDecimal rateBD = BigDecimal.valueOf(annualRate).divide(BigDecimal.valueOf(100), SCALE, RoundingMode.HALF_UP);
        BigDecimal dailyRateBD = rateBD.divide(BigDecimal.valueOf(365), SCALE, RoundingMode.HALF_UP);

        BigDecimal interest = balanceBD.multiply(dailyRateBD).setScale(FINAL_SCALE, RoundingMode.HALF_UP);
        return interest.doubleValue();
    }
}
