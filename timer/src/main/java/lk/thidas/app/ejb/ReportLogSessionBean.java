package lk.thidas.app.ejb;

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

    @Override
    public ReportLog getLatestTransactionCountReport() {
        try {

            //            TypedQuery<ReportLog> query = em.createQuery(
//                    "SELECT r FROM ReportLog r WHERE r.reportType = :reportType ORDER BY r.generatedAt DESC",
//                    ReportLog.class);
//            query.setParameter("reportType", "TRANSACTIONS_REPORT");
//            query.setMaxResults(1);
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

    @Override
    public ReportLog getLatestScheduledTransactionsCountReport() {
        try {
//            TypedQuery<ReportLog> query = em.createQuery(
//                    "SELECT r FROM ReportLog r WHERE r.reportType = :reportType ORDER BY r.generatedAt DESC",
//                    ReportLog.class);
//            query.setParameter("reportType", "SCHEDULED_TRANSACTIONS_REPORT");
//            query.setMaxResults(1);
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
}