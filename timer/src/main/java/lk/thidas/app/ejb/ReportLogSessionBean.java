package lk.thidas.app.ejb;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.thidas.app.core.model.ReportLog;
import lk.thidas.app.core.service.ReportLogService;

import java.util.logging.Logger;

@Stateless
public class ReportLogSessionBean implements ReportLogService {

    Logger logger = Logger.getLogger(ReportLogSessionBean.class.getName());

    @PersistenceContext
    private EntityManager em;

    @RolesAllowed({"ADMIN"})
    @Override
    public ReportLog getLatestTransactionCountReport() {
        try {
            return em.createNamedQuery("ReportLog.findByReportType", ReportLog.class)
                    .setParameter("reportType", "TRANSACTIONS_REPORT")
                    .setMaxResults(1).getSingleResult();
        } catch (NoResultException e) {
            logger.info("No transaction count report found");
            return null;
        } catch (Exception e) {
            logger.severe("Error retrieving latest transaction count report: " + e.getMessage());
            return null;
        }
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public ReportLog getLatestScheduledTransactionsCountReport() {
        try {
            return em.createNamedQuery("ReportLog.findByReportType", ReportLog.class)
                    .setParameter("reportType", "SCHEDULED_TRANSACTIONS_REPORT")
                    .setMaxResults(1).getSingleResult();
        } catch (NoResultException e) {
            logger.info("No scheduled transactions count report found");
            return null;
        } catch (Exception e) {
            logger.severe("Error retrieving latest scheduled transactions count report: " + e.getMessage());
            return null;
        }
    }

    @RolesAllowed({"ADMIN"})
    @Override
    public ReportLog getLatestDailyInterestReport() {
        try {
            return em.createNamedQuery("ReportLog.findByReportType", ReportLog.class)
                    .setParameter("reportType", "DAILY_INTEREST_REPORT")
                    .setMaxResults(1).getSingleResult();

        }catch (NoResultException e) {
            logger.info("No daily interest report found");
            return null;
        }catch (Exception e) {
            logger.severe("Error retrieving latest daily interest report: " + e.getMessage());
            return null;
        }
    }


}