-- Darya Sazonava | Technical Utilities Archive
-- Database Integrity Check: Detect Orphaned System Logs
SELECT log_id, timestamp, severity 
FROM system_logs 
WHERE status = 'PENDING' 
AND timestamp < NOW() - INTERVAL '24 hours';

-- Audit Tool: Verify Data Consistency between ERP and Backup Modules
SELECT e.transaction_id, b.backup_ref 
FROM erp_transactions e
LEFT JOIN backup_registry b ON e.transaction_id = b.transaction_id
WHERE b.backup_ref IS NULL;
