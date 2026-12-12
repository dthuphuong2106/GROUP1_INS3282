-- ============================================================
-- VINAMILK CLM — Migration 006: Dual approval backfill
-- ------------------------------------------------------------
-- The Contract Request workflow now tracks TWO independent
-- conditions attached to each InternalApproval ContractRequest:
--
--   1. Legal Review            (Review table)
--   2. Admin / Manager Approval (Approval table)
--
-- New submissions already create both rows in the application.
-- This migration only backfills records that entered the workflow
-- BEFORE that change, so either approval action may be completed
-- first. It is safe to run more than once (all statements are
-- idempotent) and it never drops, truncates or deletes anything.
--
-- Run once in phpMyAdmin against the vinamilk_clm database.
-- ============================================================

USE vinamilk_clm;

-- First active Manager/Admin account used as the default approver.
SET @approver := (
    SELECT a.AccountID
    FROM Account a
    JOIN Role r ON r.RoleID = a.RoleID
    WHERE r.RoleName = 'Manager/Admin' AND a.Status = 'Active'
    ORDER BY a.AccountID ASC
    LIMIT 1
);

-- 1. Link existing pending legal reviews to their request -----
UPDATE Review r
JOIN ContractRequest cr
    ON cr.ContractID = r.ContractID
   AND cr.RequestType = 'InternalApproval'
   AND cr.Status = 'InProgress'
SET r.RequestID = cr.RequestID
WHERE r.RequestID IS NULL;

-- 2. Link existing approvals to their request -----------------
UPDATE Approval ap
JOIN ContractRequest cr
    ON cr.ContractID = ap.ContractID
   AND cr.RequestType = 'InternalApproval'
   AND cr.Status = 'InProgress'
SET ap.RequestID = cr.RequestID
WHERE ap.RequestID IS NULL;

-- 3. Create the missing Pending Admin/Manager condition -------
--    Only for active InternalApproval requests whose contract is
--    waiting for review/approval, that have no Pending approval
--    row and have not been approved in the current review round.
INSERT INTO Approval
    (ContractID, RequestID, ApproverAccountID, ApprovalLevel, ApprovalStatus, SubmittedAt)
SELECT cr.ContractID, cr.RequestID, @approver, 1, 'Pending', NOW()
FROM ContractRequest cr
JOIN Contract c ON c.ContractID = cr.ContractID
WHERE cr.RequestType = 'InternalApproval'
  AND cr.Status = 'InProgress'
  AND c.Status IN ('PendingReview', 'PendingApproval')
  AND @approver IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM Approval ap
      WHERE ap.ContractID = cr.ContractID
        AND ap.ApprovalStatus = 'Pending'
  )
  AND NOT EXISTS (
      SELECT 1 FROM Approval ap2
      WHERE ap2.ContractID = cr.ContractID
        AND ap2.ApprovalStatus = 'Approved'
        AND ap2.SubmittedAt >= COALESCE(
            (SELECT MAX(r.SubmittedAt) FROM Review r WHERE r.ContractID = cr.ContractID),
            '1970-01-01'
        )
  );
