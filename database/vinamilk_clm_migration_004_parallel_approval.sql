-- ============================================================
-- VINAMILK CLM — Migration 004: Parallel request approval
-- ------------------------------------------------------------
-- Adds independent Admin / External (partner) decisions to
-- ContractProposal, request versioning for resubmissions, and an
-- append-only event history. No table, column or row is dropped.
--
-- Prefer running setup_proposal_workflow.php (idempotent, safe to
-- re-run). This file documents the exact statements and is intended
-- for a ONE-TIME manual run in phpMyAdmin.
-- ============================================================

USE vinamilk_clm;

-- 1. Independent review decisions + versioning -----------------
ALTER TABLE ContractProposal
    ADD COLUMN PartnerDecision       VARCHAR(20) NOT NULL DEFAULT 'Pending',
    ADD COLUMN AdminDecision         VARCHAR(20) NOT NULL DEFAULT 'Pending',
    ADD COLUMN RequestVersion        INT         NOT NULL DEFAULT 1,
    ADD COLUMN RevisionRequestedBy   VARCHAR(16) NULL,
    ADD COLUMN RevisionNote          TEXT        NULL,
    ADD COLUMN ResubmittedAt         DATETIME    NULL,
    ADD COLUMN ResubmittedBy         INT         NULL,
    ADD COLUMN ContractCreatedAt     DATETIME    NULL,
    ADD COLUMN ContractCreationNote  TEXT        NULL;

ALTER TABLE ContractProposal
    ADD CONSTRAINT fk_proposal_resubmitter FOREIGN KEY (ResubmittedBy)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL;

CREATE INDEX idx_proposal_status         ON ContractProposal (Status);
CREATE INDEX idx_proposal_cp_status      ON ContractProposal (CounterpartyID, Status);

-- 2. Append-only history (submissions, decisions, resubmissions,
--    contract creation, signature initiation) -------------------
CREATE TABLE IF NOT EXISTS ContractProposalEvent (
    EventID          BIGINT      NOT NULL AUTO_INCREMENT,
    ProposalID       INT         NOT NULL,
    RequestVersion   INT         NOT NULL,
    EventType        VARCHAR(40) NOT NULL,
    Party            VARCHAR(16) NULL,
    ActorAccountID   INT         NULL,
    Note             TEXT        NULL,
    Details          JSON        NULL,
    CreatedAt        DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_proposal_event PRIMARY KEY (EventID),
    CONSTRAINT fk_prop_event_proposal FOREIGN KEY (ProposalID)
        REFERENCES ContractProposal (ProposalID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_prop_event_actor FOREIGN KEY (ActorAccountID)
        REFERENCES Account (AccountID) ON UPDATE CASCADE ON DELETE SET NULL,
    KEY idx_prop_event_proposal (ProposalID, EventID),
    KEY idx_prop_event_version  (ProposalID, RequestVersion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Status CHECK: extend only, never narrow -------------------
ALTER TABLE ContractProposal DROP CONSTRAINT ck_proposal_status;
ALTER TABLE ContractProposal ADD CONSTRAINT ck_proposal_status CHECK (Status IN (
    'Pending', 'PendingReview', 'PartnerApproved', 'PartnerRejected',
    'AdminApproved', 'AdminRejected', 'FullyApproved', 'RevisionRequired',
    'ContractCreated', 'Withdrawn'
));

-- 4. Backfill legacy rows (idempotent — new states do not match) -
UPDATE ContractProposal SET Status = 'PendingReview'
 WHERE Status = 'Pending';

UPDATE ContractProposal
   SET PartnerDecision = 'Approved', Status = 'PendingReview'
 WHERE Status = 'PartnerApproved';

UPDATE ContractProposal
   SET PartnerDecision = 'RevisionRequired', Status = 'RevisionRequired',
       RevisionRequestedBy = COALESCE(RevisionRequestedBy, 'partner'),
       RevisionNote = COALESCE(RevisionNote, PartnerReviewNote)
 WHERE Status = 'PartnerRejected';

UPDATE ContractProposal
   SET PartnerDecision = 'Approved', AdminDecision = 'Approved',
       Status = IF(ContractID IS NULL, 'FullyApproved', 'ContractCreated'),
       ContractCreatedAt = IF(ContractID IS NOT NULL,
                              COALESCE(ContractCreatedAt, UpdatedAt),
                              ContractCreatedAt)
 WHERE Status = 'AdminApproved';

UPDATE ContractProposal
   SET AdminDecision = 'Rejected', Status = 'RevisionRequired',
       RevisionRequestedBy = COALESCE(RevisionRequestedBy, 'admin'),
       RevisionNote = COALESCE(RevisionNote, AdminReviewNote)
 WHERE Status = 'AdminRejected';

UPDATE ContractProposal
   SET PartnerDecision = 'Approved', AdminDecision = 'Approved',
       ContractCreatedAt = COALESCE(ContractCreatedAt, UpdatedAt)
 WHERE Status = 'ContractCreated';
