-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'MANAGER', 'KAM', 'FINANCE');

-- CreateEnum
CREATE TYPE "PromotionStatus" AS ENUM ('DRAFT', 'PLANNED', 'CONFIRMED', 'EXECUTING', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "ClaimStatus" AS ENUM ('PENDING', 'MATCHED', 'APPROVED', 'DISPUTED', 'SETTLED', 'REJECTED');

-- CreateEnum
CREATE TYPE "FundType" AS ENUM ('FIXED', 'VARIABLE');

-- CreateEnum
CREATE TYPE "BudgetFundType" AS ENUM ('PROMOTIONAL', 'TACTICAL', 'FIXED_INVESTMENT', 'TRADE_SPEND', 'LISTING_FEE', 'DISPLAY');

-- CreateEnum
CREATE TYPE "BudgetApprovalStatus" AS ENUM ('DRAFT', 'SUBMITTED', 'UNDER_REVIEW', 'APPROVED', 'REJECTED', 'REVISION_NEEDED');

-- CreateEnum
CREATE TYPE "TransactionType" AS ENUM ('BUDGET_ALLOCATION', 'COMMITMENT', 'RELEASE', 'CLAIM_SETTLEMENT', 'ADJUSTMENT');

-- CreateEnum
CREATE TYPE "FileCategory" AS ENUM ('POA', 'POP', 'INVOICE', 'CONTRACT', 'REPORT', 'OTHER');

-- CreateEnum
CREATE TYPE "POAStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED');

-- CreateEnum
CREATE TYPE "POPStatus" AS ENUM ('PENDING', 'VERIFIED', 'REJECTED');

-- CreateEnum
CREATE TYPE "ApprovalRuleType" AS ENUM ('AUTO_APPROVE', 'SINGLE_APPROVAL', 'MULTI_LEVEL');

-- CreateEnum
CREATE TYPE "TacticType" AS ENUM ('DISCOUNT', 'REBATE', 'DISPLAY', 'LISTING_FEE', 'COOP_ADVERTISING', 'SAMPLING', 'OTHER');

-- CreateEnum
CREATE TYPE "Channel" AS ENUM ('MT', 'GT', 'ECOMMERCE', 'HORECA', 'OTHER');

-- CreateEnum
CREATE TYPE "PeriodType" AS ENUM ('WEEKLY', 'MONTHLY', 'QUARTERLY', 'YEARLY');

-- CreateEnum
CREATE TYPE "BaselineSourceType" AS ENUM ('HISTORICAL', 'MANUAL', 'IBP_IMPORT', 'NIELSEN', 'FORECAST', 'ADJUSTED');

-- CreateEnum
CREATE TYPE "ADLEntryType" AS ENUM ('INCLUDE', 'EXCLUDE');

-- CreateEnum
CREATE TYPE "ADLScope" AS ENUM ('COMPANY', 'CHANNEL', 'CUSTOMER');

-- CreateEnum
CREATE TYPE "FiscalPeriodStatus" AS ENUM ('OPEN', 'SOFT_CLOSE', 'HARD_CLOSE');

-- CreateEnum
CREATE TYPE "AccrualEntryType" AS ENUM ('INITIAL_RESERVE', 'MONTHLY_ACCRUAL', 'ADJUSTMENT', 'TRUE_UP', 'REVERSAL', 'SETTLEMENT');

-- CreateEnum
CREATE TYPE "AccrualCalculationMethod" AS ENUM ('TIME_BASED', 'EXECUTION_BASED', 'CLAIM_BASED', 'MANUAL');

-- CreateEnum
CREATE TYPE "AccrualStatus" AS ENUM ('PENDING', 'POSTED', 'REVERSED', 'VOIDED');

-- CreateEnum
CREATE TYPE "GLJournalSource" AS ENUM ('ACCRUAL', 'SETTLEMENT', 'ADJUSTMENT', 'REVERSAL', 'IMPORT');

-- CreateEnum
CREATE TYPE "GLJournalStatus" AS ENUM ('DRAFT', 'PENDING_APPROVAL', 'POSTED', 'REVERSED', 'VOIDED');

-- CreateEnum
CREATE TYPE "GLAccountType" AS ENUM ('ASSET', 'LIABILITY', 'EQUITY', 'REVENUE', 'EXPENSE');

-- CreateEnum
CREATE TYPE "AccrualFrequency" AS ENUM ('DAILY', 'WEEKLY', 'MONTHLY');

-- CreateEnum
CREATE TYPE "TemplateCategory" AS ENUM ('SEASONAL', 'DISPLAY', 'LISTING', 'REBATE', 'CUSTOM');

-- CreateEnum
CREATE TYPE "DeductionSource" AS ENUM ('ERP_AR', 'BANK_LOCKBOX', 'EDI_812', 'MANUAL', 'CUSTOMER_PORTAL');

-- CreateEnum
CREATE TYPE "DeductionCategory" AS ENUM ('TRADE_PROMOTION', 'PRICING', 'LOGISTICS', 'QUALITY', 'ADVERTISING', 'OTHER');

-- CreateEnum
CREATE TYPE "DeductionStatus" AS ENUM ('PENDING', 'MATCHED', 'UNDER_REVIEW', 'APPROVED', 'DISPUTED', 'RESOLVED', 'WRITTEN_OFF', 'REJECTED');

-- CreateEnum
CREATE TYPE "MatchMethod" AS ENUM ('AUTO_EXACT', 'AUTO_FUZZY', 'AUTO_AI', 'MANUAL');

-- CreateEnum
CREATE TYPE "DeductionResolution" AS ENUM ('FULL_MATCH', 'PARTIAL_MATCH', 'OVERPAYMENT', 'UNDERPAYMENT', 'INVALID', 'WRITE_OFF');

-- CreateEnum
CREATE TYPE "DisputeStatus" AS ENUM ('OPEN', 'PENDING_CUSTOMER', 'PENDING_INTERNAL', 'ESCALATED', 'RESOLVED', 'CLOSED');

-- CreateEnum
CREATE TYPE "ImportBatchStatus" AS ENUM ('PENDING', 'PROCESSING', 'COMPLETED', 'FAILED', 'PARTIAL');

-- CreateEnum
CREATE TYPE "SSOProvider" AS ENUM ('AZURE_AD', 'GOOGLE', 'OKTA', 'SAML_GENERIC');

-- CreateEnum
CREATE TYPE "MFAType" AS ENUM ('TOTP', 'SMS', 'EMAIL');

-- CreateEnum
CREATE TYPE "MFAChallengeStatus" AS ENUM ('PENDING', 'VERIFIED', 'EXPIRED', 'FAILED');

-- CreateEnum
CREATE TYPE "SOXControlType" AS ENUM ('SEGREGATION_OF_DUTIES', 'AMOUNT_THRESHOLD', 'DUAL_CONTROL', 'TIME_RESTRICTION', 'DATA_ACCESS');

-- CreateEnum
CREATE TYPE "SOXControlStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'TESTING');

-- CreateEnum
CREATE TYPE "AuditAction" AS ENUM ('CREATE', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'MFA_SETUP', 'MFA_VERIFY', 'SSO_LOGIN', 'APPROVE', 'REJECT', 'MATCH', 'WRITE_OFF', 'EXPORT', 'IMPORT', 'CONFIG_CHANGE');

-- CreateEnum
CREATE TYPE "SessionStatus" AS ENUM ('ACTIVE', 'EXPIRED', 'REVOKED');

-- CreateEnum
CREATE TYPE "ERPType" AS ENUM ('SAP_S4HANA', 'SAP_ECC', 'ORACLE_EBS', 'ORACLE_CLOUD', 'DYNAMICS_365', 'DYNAMICS_NAV', 'GENERIC_REST', 'GENERIC_SOAP');

-- CreateEnum
CREATE TYPE "ERPConnectionStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'ERROR', 'TESTING');

-- CreateEnum
CREATE TYPE "SyncDirection" AS ENUM ('INBOUND', 'OUTBOUND', 'BIDIRECTIONAL');

-- CreateEnum
CREATE TYPE "SyncFrequency" AS ENUM ('REALTIME', 'HOURLY', 'DAILY', 'WEEKLY', 'MANUAL');

-- CreateEnum
CREATE TYPE "SyncStatus" AS ENUM ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'FAILED', 'PARTIAL', 'CANCELLED');

-- CreateEnum
CREATE TYPE "EntitySyncType" AS ENUM ('CUSTOMER', 'PRODUCT', 'PRICE', 'PROMOTION', 'CLAIM', 'SETTLEMENT', 'GL_JOURNAL', 'DEDUCTION');

-- CreateEnum
CREATE TYPE "WebhookEventType" AS ENUM ('PROMOTION_CREATED', 'PROMOTION_UPDATED', 'PROMOTION_APPROVED', 'PROMOTION_REJECTED', 'PROMOTION_STARTED', 'PROMOTION_ENDED', 'CLAIM_SUBMITTED', 'CLAIM_APPROVED', 'CLAIM_REJECTED', 'CLAIM_SETTLED', 'DEDUCTION_CREATED', 'DEDUCTION_MATCHED', 'DEDUCTION_DISPUTED', 'DEDUCTION_RESOLVED', 'ACCRUAL_POSTED', 'JOURNAL_CREATED', 'JOURNAL_POSTED', 'SYNC_COMPLETED', 'SYNC_FAILED', 'INTEGRATION_ERROR');

-- CreateEnum
CREATE TYPE "WebhookDeliveryStatus" AS ENUM ('PENDING', 'DELIVERED', 'FAILED', 'RETRYING', 'ABANDONED');

-- CreateEnum
CREATE TYPE "APIKeyStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'EXPIRED', 'REVOKED');

-- CreateEnum
CREATE TYPE "DashboardType" AS ENUM ('PERSONAL', 'TEAM', 'EXECUTIVE', 'OPERATIONAL');

-- CreateEnum
CREATE TYPE "WidgetType" AS ENUM ('KPI_CARD', 'LINE_CHART', 'BAR_CHART', 'PIE_CHART', 'TABLE', 'HEATMAP', 'FUNNEL', 'GAUGE');

-- CreateEnum
CREATE TYPE "ReportFormat" AS ENUM ('PDF', 'EXCEL', 'CSV', 'JSON');

-- CreateEnum
CREATE TYPE "ReportFrequency" AS ENUM ('DAILY', 'WEEKLY', 'MONTHLY', 'QUARTERLY', 'ON_DEMAND');

-- CreateEnum
CREATE TYPE "NotificationType" AS ENUM ('PROMOTION_STATUS', 'CLAIM_UPDATE', 'FUND_ALERT', 'APPROVAL_REQUEST', 'SETTLEMENT_COMPLETE', 'SYSTEM_ALERT', 'REPORT_READY', 'DEADLINE_REMINDER');

-- CreateEnum
CREATE TYPE "NotificationChannel" AS ENUM ('IN_APP', 'EMAIL', 'PUSH', 'SMS');

-- CreateEnum
CREATE TYPE "NotificationStatus" AS ENUM ('UNREAD', 'READ', 'ARCHIVED', 'DISMISSED');

-- CreateEnum
CREATE TYPE "AlertCondition" AS ENUM ('THRESHOLD_ABOVE', 'THRESHOLD_BELOW', 'PERCENTAGE_CHANGE', 'ABSOLUTE_CHANGE', 'STATUS_CHANGE', 'DEADLINE_APPROACHING');

-- CreateEnum
CREATE TYPE "AlertSeverity" AS ENUM ('INFO', 'WARNING', 'CRITICAL', 'URGENT');

-- CreateEnum
CREATE TYPE "InsightType" AS ENUM ('RECOMMENDATION', 'ANOMALY', 'TREND', 'FORECAST', 'OPTIMIZATION');

-- CreateEnum
CREATE TYPE "DevicePlatform" AS ENUM ('IOS', 'ANDROID', 'WEB');

-- CreateEnum
CREATE TYPE "SyncQueueStatus" AS ENUM ('PENDING', 'SYNCING', 'SYNCED', 'CONFLICT', 'FAILED');

-- CreateEnum
CREATE TYPE "ClashType" AS ENUM ('TIME_OVERLAP', 'CUSTOMER_OVERLAP', 'PRODUCT_OVERLAP', 'CHANNEL_OVERLAP', 'DISCOUNT_STACK', 'EXCLUSIVITY_VIOLATION', 'MECHANIC_CONFLICT', 'BUDGET_EXCEEDED');

-- CreateEnum
CREATE TYPE "ClashSeverity" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "ClashStatus" AS ENUM ('DETECTED', 'ACKNOWLEDGED', 'RESOLVED', 'IGNORED');

-- CreateEnum
CREATE TYPE "ChequeStatus" AS ENUM ('ISSUED', 'CLEARED', 'BOUNCED', 'VOIDED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "ScenarioStatus" AS ENUM ('DRAFT', 'RUNNING', 'COMPLETED', 'ARCHIVED');

-- CreateEnum
CREATE TYPE "DeliveryStatus" AS ENUM ('PLANNED', 'PENDING', 'CONFIRMED', 'SCHEDULED', 'PICKING', 'PACKED', 'IN_TRANSIT', 'DELIVERED', 'PARTIAL', 'RETURNED', 'FAILED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "LineStatus" AS ENUM ('PENDING', 'PICKED', 'PACKED', 'DELIVERED', 'PARTIAL', 'DAMAGED', 'RETURNED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "CommandStatus" AS ENUM ('PENDING', 'PROCESSING', 'COMPLETED', 'FAILED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "GeographicLevel" AS ENUM ('COUNTRY', 'REGION', 'PROVINCE', 'DISTRICT', 'DEALER');

-- CreateEnum
CREATE TYPE "AllocationStatus" AS ENUM ('DRAFT', 'PENDING_APPROVAL', 'APPROVED', 'REJECTED', 'LOCKED');

-- CreateEnum
CREATE TYPE "TargetMetric" AS ENUM ('CASES', 'VOLUME_LITERS', 'REVENUE_VND', 'UNITS');

-- CreateEnum
CREATE TYPE "DeliveryDay" AS ENUM ('MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY');

-- CreateEnum
CREATE TYPE "ScheduleType" AS ENUM ('ONE_TIME', 'RECURRING');

-- CreateEnum
CREATE TYPE "DeliveryFrequency" AS ENUM ('DAILY', 'WEEKLY', 'BIWEEKLY', 'MONTHLY');

-- CreateEnum
CREATE TYPE "DeliveryPriority" AS ENUM ('LOW', 'NORMAL', 'HIGH', 'URGENT');

-- CreateEnum
CREATE TYPE "VolumeContractStatus" AS ENUM ('DRAFT', 'ACTIVE', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "BonusType" AS ENUM ('FIXED', 'PERCENTAGE', 'TIERED');

-- CreateEnum
CREATE TYPE "RiskLevel" AS ENUM ('ON_TRACK', 'AT_RISK', 'CRITICAL');

-- CreateEnum
CREATE TYPE "PromoSuggestionType" AS ENUM ('PROMOTION', 'REALLOCATION', 'BASELINE_UPDATE', 'MECHANIC_CHANGE', 'TIMING_CHANGE');

-- CreateEnum
CREATE TYPE "PromoSuggestionStatus" AS ENUM ('PENDING', 'REVIEWING', 'APPROVED', 'REJECTED', 'APPLIED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "ClaimRecommendation" AS ENUM ('AUTO_APPROVE', 'APPROVE_WITH_FLAG', 'MANUAL_REVIEW', 'PARTIAL_APPROVE', 'REJECT');

-- CreateEnum
CREATE TYPE "AlertEntityType" AS ENUM ('PROMOTION', 'BUDGET', 'CLAIM', 'CONTRACT', 'STORE');

-- CreateEnum
CREATE TYPE "AnalysisResult" AS ENUM ('EXCELLENT', 'SUCCESS', 'PARTIAL', 'UNDERPERFORM', 'FAILURE');

-- CreateEnum
CREATE TYPE "PepsiCategory" AS ENUM ('BEVERAGES', 'SNACKS');

-- CreateEnum
CREATE TYPE "PepsiPackType" AS ENUM ('CAN', 'PET', 'GLASS', 'TETRA', 'BAG', 'BOX');

-- CreateEnum
CREATE TYPE "PepsiChannel" AS ENUM ('MT', 'GT', 'HORECA', 'VENDING', 'ECOMMERCE', 'WHOLESALE');

-- CreateEnum
CREATE TYPE "PepsiRegion" AS ENUM ('SOUTH', 'NORTH', 'CENTRAL', 'HIGHLAND');

-- CreateEnum
CREATE TYPE "CustomerTier" AS ENUM ('DIAMOND', 'GOLD', 'SILVER', 'BRONZE');

-- CreateTable
CREATE TABLE "Company" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "logo" TEXT,
    "settings" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Company_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "role" "Role" NOT NULL DEFAULT 'KAM',
    "avatar" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyId" TEXT NOT NULL,
    "mfaEnabled" BOOLEAN NOT NULL DEFAULT false,
    "mfaSecret" TEXT,
    "mfaBackupCodes" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "ssoId" TEXT,
    "ssoProvider" "SSOProvider",
    "lastSSOLoginAt" TIMESTAMP(3),

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Customer" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "channel" "Channel" NOT NULL DEFAULT 'MT',
    "subChannel" TEXT,
    "address" TEXT,
    "taxCode" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyId" TEXT NOT NULL,

    CONSTRAINT "Customer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Product" (
    "id" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "category" TEXT,
    "brand" TEXT,
    "cogs" DECIMAL(15,2),
    "price" DECIMAL(15,2),
    "unit" TEXT NOT NULL DEFAULT 'EA',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyId" TEXT NOT NULL,

    CONSTRAINT "Product_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Fund" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "FundType" NOT NULL DEFAULT 'FIXED',
    "year" INTEGER NOT NULL,
    "totalBudget" DECIMAL(15,2) NOT NULL,
    "committed" DECIMAL(15,2) NOT NULL DEFAULT 0,
    "available" DECIMAL(15,2) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyId" TEXT NOT NULL,
    "customerId" TEXT,

    CONSTRAINT "Fund_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Promotion" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "status" "PromotionStatus" NOT NULL DEFAULT 'DRAFT',
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "budget" DECIMAL(15,2) NOT NULL,
    "actualSpend" DECIMAL(15,2),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "customerId" TEXT NOT NULL,
    "fundId" TEXT NOT NULL,
    "createdById" TEXT NOT NULL,
    "templateId" TEXT,
    "clonedFromId" TEXT,

    CONSTRAINT "Promotion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tactic" (
    "id" TEXT NOT NULL,
    "type" "TacticType" NOT NULL,
    "mechanic" TEXT,
    "value" DECIMAL(10,2),
    "budget" DECIMAL(15,2) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "promotionId" TEXT NOT NULL,

    CONSTRAINT "Tactic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TacticItem" (
    "id" TEXT NOT NULL,
    "quantity" INTEGER,
    "discount" DECIMAL(10,2),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "tacticId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,

    CONSTRAINT "TacticItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Claim" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "amount" DECIMAL(15,2) NOT NULL,
    "status" "ClaimStatus" NOT NULL DEFAULT 'PENDING',
    "claimDate" TIMESTAMP(3) NOT NULL,
    "description" TEXT,
    "documents" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "customerId" TEXT NOT NULL,
    "promotionId" TEXT,
    "reviewedById" TEXT,

    CONSTRAINT "Claim_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Settlement" (
    "id" TEXT NOT NULL,
    "settledAmount" DECIMAL(15,2) NOT NULL,
    "variance" DECIMAL(15,2),
    "notes" TEXT,
    "settledAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "claimId" TEXT NOT NULL,

    CONSTRAINT "Settlement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Transaction" (
    "id" TEXT NOT NULL,
    "type" "TransactionType" NOT NULL,
    "amount" DECIMAL(15,2) NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fundId" TEXT NOT NULL,
    "promotionId" TEXT,
    "claimId" TEXT,

    CONSTRAINT "Transaction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "File" (
    "id" TEXT NOT NULL,
    "filename" TEXT NOT NULL,
    "originalName" TEXT NOT NULL,
    "mimeType" TEXT NOT NULL,
    "size" INTEGER NOT NULL,
    "s3Key" TEXT NOT NULL,
    "s3Bucket" TEXT NOT NULL,
    "category" "FileCategory" NOT NULL DEFAULT 'OTHER',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "uploadedById" TEXT NOT NULL,

    CONSTRAINT "File_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "POA" (
    "id" TEXT NOT NULL,
    "status" "POAStatus" NOT NULL DEFAULT 'PENDING',
    "approvedAt" TIMESTAMP(3),
    "approvedBy" TEXT,
    "rejectedAt" TIMESTAMP(3),
    "rejectedBy" TEXT,
    "rejectReason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "fileId" TEXT NOT NULL,
    "promotionId" TEXT NOT NULL,

    CONSTRAINT "POA_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "POP" (
    "id" TEXT NOT NULL,
    "status" "POPStatus" NOT NULL DEFAULT 'PENDING',
    "verifiedAt" TIMESTAMP(3),
    "verifiedBy" TEXT,
    "rejectedAt" TIMESTAMP(3),
    "rejectedBy" TEXT,
    "rejectReason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "fileId" TEXT NOT NULL,
    "claimId" TEXT NOT NULL,

    CONSTRAINT "POP_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ApprovalRule" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "type" "ApprovalRuleType" NOT NULL DEFAULT 'SINGLE_APPROVAL',
    "minAmount" DECIMAL(15,2) NOT NULL,
    "maxAmount" DECIMAL(15,2),
    "channel" "Channel",
    "approverRoles" "Role"[],
    "priority" INTEGER NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyId" TEXT NOT NULL,

    CONSTRAINT "ApprovalRule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AuthorizedDistributionList" (
    "id" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "validFrom" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "validTo" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "customerId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,

    CONSTRAINT "AuthorizedDistributionList_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ADLEntry" (
    "id" TEXT NOT NULL,
    "scope" "ADLScope" NOT NULL,
    "channel" "Channel",
    "customerId" TEXT,
    "productId" TEXT,
    "brand" TEXT,
    "category" TEXT,
    "entryType" "ADLEntryType" NOT NULL DEFAULT 'INCLUDE',
    "effectiveFrom" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "effectiveTo" TIMESTAMP(3),
    "createdById" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ADLEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PromotionTemplate" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "template" JSONB NOT NULL,
    "category" "TemplateCategory" NOT NULL DEFAULT 'CUSTOM',
    "channels" "Channel"[] DEFAULT ARRAY[]::"Channel"[],
    "isPublic" BOOLEAN NOT NULL DEFAULT false,
    "usageCount" INTEGER NOT NULL DEFAULT 0,
    "companyId" TEXT NOT NULL,
    "createdById" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PromotionTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ai_conversations" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "title" TEXT,
    "messages" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ai_conversations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ai_suggestions" (
    "id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "input" JSONB NOT NULL,
    "output" JSONB NOT NULL,
    "accepted" BOOLEAN,
    "feedback" TEXT,
    "userId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ai_suggestions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FiscalPeriod" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "month" INTEGER NOT NULL,
    "quarter" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "status" "FiscalPeriodStatus" NOT NULL DEFAULT 'OPEN',
    "closedAt" TIMESTAMP(3),
    "closedById" TEXT,
    "totalAccrued" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "totalReversed" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "totalSettled" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FiscalPeriod_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AccrualEntry" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "promotionId" TEXT NOT NULL,
    "tacticId" TEXT,
    "fiscalPeriodId" TEXT NOT NULL,
    "entryType" "AccrualEntryType" NOT NULL,
    "entryDate" TIMESTAMP(3) NOT NULL,
    "amount" DECIMAL(18,2) NOT NULL,
    "cumulativeAmount" DECIMAL(18,2) NOT NULL,
    "calculationMethod" "AccrualCalculationMethod" NOT NULL DEFAULT 'TIME_BASED',
    "calculationBasis" JSONB,
    "glJournalId" TEXT,
    "status" "AccrualStatus" NOT NULL DEFAULT 'PENDING',
    "postedAt" TIMESTAMP(3),
    "postedById" TEXT,
    "isReversal" BOOLEAN NOT NULL DEFAULT false,
    "reversedEntryId" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "AccrualEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GLJournal" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "journalNumber" TEXT NOT NULL,
    "journalDate" TIMESTAMP(3) NOT NULL,
    "fiscalPeriodId" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "source" "GLJournalSource" NOT NULL,
    "sourceRef" TEXT,
    "status" "GLJournalStatus" NOT NULL DEFAULT 'DRAFT',
    "postedAt" TIMESTAMP(3),
    "postedById" TEXT,
    "totalDebit" DECIMAL(18,2) NOT NULL,
    "totalCredit" DECIMAL(18,2) NOT NULL,
    "erpExported" BOOLEAN NOT NULL DEFAULT false,
    "erpExportedAt" TIMESTAMP(3),
    "erpReference" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "GLJournal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GLJournalLine" (
    "id" TEXT NOT NULL,
    "journalId" TEXT NOT NULL,
    "lineNumber" INTEGER NOT NULL,
    "accountCode" TEXT NOT NULL,
    "accountName" TEXT NOT NULL,
    "debitAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "creditAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "costCenter" TEXT,
    "profitCenter" TEXT,
    "customerId" TEXT,
    "productId" TEXT,
    "brandCode" TEXT,
    "channelCode" TEXT,
    "description" TEXT,

    CONSTRAINT "GLJournalLine_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GLAccount" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "GLAccountType" NOT NULL,
    "category" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isDefaultTradeExpense" BOOLEAN NOT NULL DEFAULT false,
    "isDefaultAccruedLiability" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "GLAccount_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AccrualConfig" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "tradeExpenseAccount" TEXT NOT NULL,
    "accruedLiabilityAccount" TEXT NOT NULL,
    "defaultCalculationMethod" "AccrualCalculationMethod" NOT NULL DEFAULT 'TIME_BASED',
    "accrualFrequency" "AccrualFrequency" NOT NULL DEFAULT 'MONTHLY',
    "autoCalculate" BOOLEAN NOT NULL DEFAULT true,
    "autoPost" BOOLEAN NOT NULL DEFAULT false,
    "minAccrualAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "varianceThresholdPercent" DECIMAL(5,2) NOT NULL DEFAULT 10,
    "allowBackdatedEntries" BOOLEAN NOT NULL DEFAULT false,
    "gracePeriodDays" INTEGER NOT NULL DEFAULT 5,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AccrualConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Deduction" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "deductionNumber" TEXT NOT NULL,
    "externalRef" TEXT,
    "source" "DeductionSource" NOT NULL,
    "sourceDocument" TEXT,
    "sourceDate" TIMESTAMP(3),
    "importBatchId" TEXT,
    "customerId" TEXT NOT NULL,
    "amount" DECIMAL(18,2) NOT NULL,
    "currency" TEXT NOT NULL DEFAULT 'VND',
    "deductionDate" TIMESTAMP(3) NOT NULL,
    "dueDate" TIMESTAMP(3),
    "receivedDate" TIMESTAMP(3) NOT NULL,
    "reasonCode" TEXT,
    "reasonDescription" TEXT,
    "category" "DeductionCategory" NOT NULL DEFAULT 'TRADE_PROMOTION',
    "status" "DeductionStatus" NOT NULL DEFAULT 'PENDING',
    "matchedPromotionId" TEXT,
    "matchedClaimId" TEXT,
    "matchScore" INTEGER,
    "matchMethod" "MatchMethod",
    "matchedAt" TIMESTAMP(3),
    "matchedById" TEXT,
    "resolutionType" "DeductionResolution",
    "resolvedAmount" DECIMAL(18,2),
    "varianceAmount" DECIMAL(18,2),
    "resolvedAt" TIMESTAMP(3),
    "resolvedById" TEXT,
    "resolutionNotes" TEXT,
    "writeOffReason" TEXT,
    "writeOffApprovedById" TEXT,
    "daysOutstanding" INTEGER NOT NULL DEFAULT 0,
    "agingBucket" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT,

    CONSTRAINT "Deduction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeductionDispute" (
    "id" TEXT NOT NULL,
    "deductionId" TEXT NOT NULL,
    "disputeNumber" TEXT NOT NULL,
    "disputeDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "disputeReason" TEXT NOT NULL,
    "disputeAmount" DECIMAL(18,2) NOT NULL,
    "status" "DisputeStatus" NOT NULL DEFAULT 'OPEN',
    "customerResponse" TEXT,
    "customerResponseDate" TIMESTAMP(3),
    "customerContactName" TEXT,
    "customerContactEmail" TEXT,
    "resolution" TEXT,
    "resolvedAmount" DECIMAL(18,2),
    "resolvedAt" TIMESTAMP(3),
    "resolvedById" TEXT,
    "isEscalated" BOOLEAN NOT NULL DEFAULT false,
    "escalatedAt" TIMESTAMP(3),
    "escalatedToId" TEXT,
    "escalationReason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "DeductionDispute_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeductionDocument" (
    "id" TEXT NOT NULL,
    "deductionId" TEXT NOT NULL,
    "fileName" TEXT NOT NULL,
    "fileType" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "filePath" TEXT NOT NULL,
    "documentType" TEXT NOT NULL,
    "uploadedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "uploadedById" TEXT NOT NULL,

    CONSTRAINT "DeductionDocument_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DisputeDocument" (
    "id" TEXT NOT NULL,
    "disputeId" TEXT NOT NULL,
    "fileName" TEXT NOT NULL,
    "fileType" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "filePath" TEXT NOT NULL,
    "documentType" TEXT NOT NULL,
    "uploadedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "uploadedById" TEXT NOT NULL,

    CONSTRAINT "DisputeDocument_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeductionComment" (
    "id" TEXT NOT NULL,
    "deductionId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "isInternal" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "DeductionComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeductionActivity" (
    "id" TEXT NOT NULL,
    "deductionId" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "oldValue" JSONB,
    "newValue" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "DeductionActivity_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WriteOffRule" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "maxAmount" DECIMAL(18,2) NOT NULL,
    "minAgeDays" INTEGER NOT NULL DEFAULT 90,
    "categories" "DeductionCategory"[],
    "requiresApproval" BOOLEAN NOT NULL DEFAULT true,
    "approverRoleId" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "WriteOffRule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeductionImportBatch" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "source" "DeductionSource" NOT NULL,
    "fileName" TEXT,
    "filePath" TEXT,
    "totalRecords" INTEGER NOT NULL,
    "successCount" INTEGER NOT NULL DEFAULT 0,
    "errorCount" INTEGER NOT NULL DEFAULT 0,
    "duplicateCount" INTEGER NOT NULL DEFAULT 0,
    "status" "ImportBatchStatus" NOT NULL DEFAULT 'PENDING',
    "errors" JSONB,
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "DeductionImportBatch_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SSOConfig" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "provider" "SSOProvider" NOT NULL,
    "isEnabled" BOOLEAN NOT NULL DEFAULT false,
    "entityId" TEXT,
    "ssoUrl" TEXT,
    "sloUrl" TEXT,
    "certificate" TEXT,
    "spCertificate" TEXT,
    "spPrivateKey" TEXT,
    "clientId" TEXT,
    "clientSecret" TEXT,
    "tenantId" TEXT,
    "discoveryUrl" TEXT,
    "emailAttribute" TEXT NOT NULL DEFAULT 'email',
    "nameAttribute" TEXT NOT NULL DEFAULT 'name',
    "roleAttribute" TEXT,
    "attributeMapping" JSONB,
    "autoProvision" BOOLEAN NOT NULL DEFAULT false,
    "defaultRole" "Role" NOT NULL DEFAULT 'KAM',
    "forceSSOLogin" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SSOConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MFAConfig" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "isEnabled" BOOLEAN NOT NULL DEFAULT false,
    "enforcedRoles" "Role"[] DEFAULT ARRAY[]::"Role"[],
    "allowedTypes" "MFAType"[] DEFAULT ARRAY['TOTP']::"MFAType"[],
    "totpIssuer" TEXT NOT NULL DEFAULT 'PromoMaster',
    "totpDigits" INTEGER NOT NULL DEFAULT 6,
    "totpPeriod" INTEGER NOT NULL DEFAULT 30,
    "gracePeriodDays" INTEGER NOT NULL DEFAULT 7,
    "maxAttempts" INTEGER NOT NULL DEFAULT 5,
    "lockoutMinutes" INTEGER NOT NULL DEFAULT 30,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MFAConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserMFA" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" "MFAType" NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "secret" TEXT,
    "backupCodes" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "verifiedAt" TIMESTAMP(3),
    "lastUsedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "UserMFA_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MFAChallenge" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" "MFAType" NOT NULL,
    "status" "MFAChallengeStatus" NOT NULL DEFAULT 'PENDING',
    "challengeCode" TEXT,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "attempts" INTEGER NOT NULL DEFAULT 0,
    "maxAttempts" INTEGER NOT NULL DEFAULT 5,
    "verifiedAt" TIMESTAMP(3),
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MFAChallenge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SOXControl" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "type" "SOXControlType" NOT NULL,
    "status" "SOXControlStatus" NOT NULL DEFAULT 'ACTIVE',
    "config" JSONB NOT NULL,
    "isBlocking" BOOLEAN NOT NULL DEFAULT true,
    "severity" TEXT NOT NULL DEFAULT 'HIGH',
    "lastTestedAt" TIMESTAMP(3),
    "lastTestResult" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SOXControl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SOXViolation" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "controlId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT,
    "details" JSONB,
    "wasBlocked" BOOLEAN NOT NULL DEFAULT true,
    "reviewedAt" TIMESTAMP(3),
    "reviewedById" TEXT,
    "reviewNotes" TEXT,
    "isExcepted" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SOXViolation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ImmutableAuditLog" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "action" "AuditAction" NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT,
    "description" TEXT NOT NULL,
    "oldValues" JSONB,
    "newValues" JSONB,
    "metadata" JSONB,
    "sequenceNumber" INTEGER NOT NULL,
    "previousHash" TEXT,
    "entryHash" TEXT NOT NULL,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ImmutableAuditLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserSession" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "status" "SessionStatus" NOT NULL DEFAULT 'ACTIVE',
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "deviceInfo" JSONB,
    "loginAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastActivityAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "logoutAt" TIMESTAMP(3),
    "authMethod" TEXT NOT NULL DEFAULT 'password',
    "mfaVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ERPConnection" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "erpType" "ERPType" NOT NULL,
    "status" "ERPConnectionStatus" NOT NULL DEFAULT 'INACTIVE',
    "baseUrl" TEXT NOT NULL,
    "username" TEXT,
    "password" TEXT,
    "apiKey" TEXT,
    "clientId" TEXT,
    "clientSecret" TEXT,
    "sapClient" TEXT,
    "sapSystemId" TEXT,
    "sapLanguage" TEXT DEFAULT 'EN',
    "oracleOrgId" TEXT,
    "oracleRespId" TEXT,
    "timeout" INTEGER NOT NULL DEFAULT 30000,
    "retryAttempts" INTEGER NOT NULL DEFAULT 3,
    "lastPingAt" TIMESTAMP(3),
    "lastPingStatus" BOOLEAN,
    "lastErrorMessage" TEXT,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "ERPConnection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ERPFieldMapping" (
    "id" TEXT NOT NULL,
    "connectionId" TEXT NOT NULL,
    "entityType" "EntitySyncType" NOT NULL,
    "promoMasterField" TEXT NOT NULL,
    "erpField" TEXT NOT NULL,
    "erpTable" TEXT,
    "transformType" TEXT,
    "transformConfig" JSONB,
    "direction" "SyncDirection" NOT NULL DEFAULT 'BIDIRECTIONAL',
    "isRequired" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "ERPFieldMapping_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SyncConfig" (
    "id" TEXT NOT NULL,
    "connectionId" TEXT NOT NULL,
    "entityType" "EntitySyncType" NOT NULL,
    "direction" "SyncDirection" NOT NULL,
    "frequency" "SyncFrequency" NOT NULL DEFAULT 'DAILY',
    "cronExpression" TEXT,
    "filterConditions" JSONB,
    "batchSize" INTEGER NOT NULL DEFAULT 100,
    "conflictStrategy" TEXT NOT NULL DEFAULT 'ERP_WINS',
    "lastSyncAt" TIMESTAMP(3),
    "lastSyncStatus" "SyncStatus",
    "lastSyncRecords" INTEGER,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SyncConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SyncJob" (
    "id" TEXT NOT NULL,
    "connectionId" TEXT NOT NULL,
    "configId" TEXT,
    "entityType" "EntitySyncType" NOT NULL,
    "direction" "SyncDirection" NOT NULL,
    "status" "SyncStatus" NOT NULL DEFAULT 'PENDING',
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "totalRecords" INTEGER NOT NULL DEFAULT 0,
    "processedRecords" INTEGER NOT NULL DEFAULT 0,
    "successRecords" INTEGER NOT NULL DEFAULT 0,
    "failedRecords" INTEGER NOT NULL DEFAULT 0,
    "skippedRecords" INTEGER NOT NULL DEFAULT 0,
    "errors" JSONB,
    "errorMessage" TEXT,
    "triggeredBy" TEXT NOT NULL,
    "triggeredById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SyncJob_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SyncJobLog" (
    "id" TEXT NOT NULL,
    "jobId" TEXT NOT NULL,
    "level" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "details" JSONB,
    "entityId" TEXT,
    "erpReference" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SyncJobLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EntitySyncStatus" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "connectionId" TEXT NOT NULL,
    "entityType" "EntitySyncType" NOT NULL,
    "entityId" TEXT NOT NULL,
    "erpReference" TEXT,
    "lastSyncAt" TIMESTAMP(3),
    "lastSyncDirection" "SyncDirection",
    "syncHash" TEXT,
    "hasConflict" BOOLEAN NOT NULL DEFAULT false,
    "conflictDetails" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EntitySyncStatus_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "APIKey" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "keyHash" TEXT NOT NULL,
    "keyPrefix" TEXT NOT NULL,
    "status" "APIKeyStatus" NOT NULL DEFAULT 'ACTIVE',
    "scopes" TEXT[] DEFAULT ARRAY['read']::TEXT[],
    "allowedIPs" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "allowedOrigins" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "rateLimitRequests" INTEGER NOT NULL DEFAULT 1000,
    "rateLimitWindow" INTEGER NOT NULL DEFAULT 3600,
    "expiresAt" TIMESTAMP(3),
    "lastUsedAt" TIMESTAMP(3),
    "totalRequests" BIGINT NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,
    "revokedAt" TIMESTAMP(3),
    "revokedById" TEXT,
    "revokeReason" TEXT,

    CONSTRAINT "APIKey_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "APIRequestLog" (
    "id" TEXT NOT NULL,
    "apiKeyId" TEXT,
    "method" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "queryParams" JSONB,
    "statusCode" INTEGER NOT NULL,
    "responseTime" INTEGER NOT NULL,
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "rateLimitRemaining" INTEGER,
    "errorMessage" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "APIRequestLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WebhookSubscription" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "url" TEXT NOT NULL,
    "secret" TEXT NOT NULL,
    "events" "WebhookEventType"[],
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "customHeaders" JSONB,
    "maxRetries" INTEGER NOT NULL DEFAULT 5,
    "retryDelayMs" INTEGER NOT NULL DEFAULT 60000,
    "lastDeliveryAt" TIMESTAMP(3),
    "lastDeliveryStatus" "WebhookDeliveryStatus",
    "consecutiveFailures" INTEGER NOT NULL DEFAULT 0,
    "autoDisableAfter" INTEGER NOT NULL DEFAULT 10,
    "disabledAt" TIMESTAMP(3),
    "disableReason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "WebhookSubscription_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WebhookDelivery" (
    "id" TEXT NOT NULL,
    "subscriptionId" TEXT NOT NULL,
    "eventType" "WebhookEventType" NOT NULL,
    "eventId" TEXT NOT NULL,
    "payload" JSONB NOT NULL,
    "status" "WebhookDeliveryStatus" NOT NULL DEFAULT 'PENDING',
    "attempts" INTEGER NOT NULL DEFAULT 0,
    "maxAttempts" INTEGER NOT NULL DEFAULT 5,
    "nextRetryAt" TIMESTAMP(3),
    "lastAttemptAt" TIMESTAMP(3),
    "lastResponseCode" INTEGER,
    "lastResponseBody" TEXT,
    "lastErrorMessage" TEXT,
    "deliveredAt" TIMESTAMP(3),
    "responseTime" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WebhookDelivery_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Dashboard" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "type" "DashboardType" NOT NULL DEFAULT 'PERSONAL',
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "layout" JSONB,
    "filters" JSONB,
    "refreshInterval" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Dashboard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DashboardWidget" (
    "id" TEXT NOT NULL,
    "dashboardId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "widgetType" "WidgetType" NOT NULL,
    "dataSource" TEXT NOT NULL,
    "config" JSONB NOT NULL,
    "position" JSONB NOT NULL,
    "refreshInterval" INTEGER,
    "cacheSeconds" INTEGER DEFAULT 300,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DashboardWidget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ReportDefinition" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "category" TEXT,
    "dataSource" TEXT NOT NULL,
    "columns" JSONB NOT NULL,
    "filters" JSONB,
    "groupBy" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "sortBy" JSONB,
    "calculations" JSONB,
    "defaultFormat" "ReportFormat" NOT NULL DEFAULT 'EXCEL',
    "isTemplate" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "ReportDefinition_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ReportSchedule" (
    "id" TEXT NOT NULL,
    "reportId" TEXT NOT NULL,
    "frequency" "ReportFrequency" NOT NULL,
    "cronExpression" TEXT,
    "format" "ReportFormat" NOT NULL DEFAULT 'EXCEL',
    "recipients" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "filters" JSONB,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastRunAt" TIMESTAMP(3),
    "nextRunAt" TIMESTAMP(3),
    "userId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ReportSchedule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ReportExecution" (
    "id" TEXT NOT NULL,
    "reportId" TEXT NOT NULL,
    "format" "ReportFormat" NOT NULL,
    "filters" JSONB,
    "parameters" JSONB,
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "errorMessage" TEXT,
    "fileUrl" TEXT,
    "fileSize" INTEGER,
    "rowCount" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ReportExecution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Notification" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" "NotificationType" NOT NULL,
    "channel" "NotificationChannel" NOT NULL DEFAULT 'IN_APP',
    "status" "NotificationStatus" NOT NULL DEFAULT 'UNREAD',
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "data" JSONB,
    "actionUrl" TEXT,
    "readAt" TIMESTAMP(3),
    "sentAt" TIMESTAMP(3),
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Notification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "NotificationPreference" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "notificationType" "NotificationType" NOT NULL,
    "channels" "NotificationChannel"[],
    "isEnabled" BOOLEAN NOT NULL DEFAULT true,
    "quietHoursStart" TEXT,
    "quietHoursEnd" TEXT,
    "timezone" TEXT DEFAULT 'UTC',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "NotificationPreference_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PushToken" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "platform" "DevicePlatform" NOT NULL,
    "deviceName" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastUsedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PushToken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AlertRule" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "metric" TEXT NOT NULL,
    "condition" "AlertCondition" NOT NULL,
    "threshold" DOUBLE PRECISION NOT NULL,
    "severity" "AlertSeverity" NOT NULL DEFAULT 'WARNING',
    "channels" "NotificationChannel"[],
    "recipients" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "cooldownMinutes" INTEGER NOT NULL DEFAULT 60,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastTriggeredAt" TIMESTAMP(3),
    "triggerCount" INTEGER NOT NULL DEFAULT 0,
    "entityType" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AlertRule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TriggeredAlert" (
    "id" TEXT NOT NULL,
    "ruleId" TEXT NOT NULL,
    "currentValue" DOUBLE PRECISION NOT NULL,
    "thresholdValue" DOUBLE PRECISION NOT NULL,
    "message" TEXT NOT NULL,
    "acknowledgedAt" TIMESTAMP(3),
    "acknowledgedById" TEXT,
    "acknowledgeNote" TEXT,
    "entityType" TEXT,
    "entityId" TEXT,
    "title" TEXT,
    "severity" "AlertSeverity",
    "status" TEXT,
    "resolvedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "TriggeredAlert_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Insight" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "type" "InsightType" NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "details" JSONB,
    "metric" TEXT,
    "impact" TEXT,
    "confidence" DOUBLE PRECISION,
    "actionable" BOOLEAN NOT NULL DEFAULT true,
    "actionTaken" BOOLEAN NOT NULL DEFAULT false,
    "dismissedAt" TIMESTAMP(3),
    "relatedEntityType" TEXT,
    "relatedEntityId" TEXT,
    "validUntil" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Insight_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ForecastModel" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "metric" TEXT NOT NULL,
    "algorithm" TEXT NOT NULL DEFAULT 'linear_regression',
    "parameters" JSONB,
    "trainingDataStart" TIMESTAMP(3),
    "trainingDataEnd" TIMESTAMP(3),
    "accuracy" DOUBLE PRECISION,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "lastTrainedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ForecastModel_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Forecast" (
    "id" TEXT NOT NULL,
    "modelId" TEXT NOT NULL,
    "periodStart" TIMESTAMP(3) NOT NULL,
    "periodEnd" TIMESTAMP(3) NOT NULL,
    "predictedValue" DOUBLE PRECISION NOT NULL,
    "confidenceLow" DOUBLE PRECISION,
    "confidenceHigh" DOUBLE PRECISION,
    "actualValue" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Forecast_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OfflineSyncQueue" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT,
    "action" TEXT NOT NULL,
    "payload" JSONB NOT NULL,
    "status" "SyncQueueStatus" NOT NULL DEFAULT 'PENDING',
    "conflictData" JSONB,
    "errorMessage" TEXT,
    "clientTimestamp" TIMESTAMP(3) NOT NULL,
    "syncedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OfflineSyncQueue_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserDevice" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "deviceId" TEXT NOT NULL,
    "platform" "DevicePlatform" NOT NULL,
    "deviceName" TEXT,
    "appVersion" TEXT,
    "osVersion" TEXT,
    "lastSyncAt" TIMESTAMP(3),
    "lastActiveAt" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "UserDevice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PromotionClash" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "promotionAId" TEXT NOT NULL,
    "promotionBId" TEXT NOT NULL,
    "clashType" "ClashType" NOT NULL,
    "severity" "ClashSeverity" NOT NULL DEFAULT 'MEDIUM',
    "status" "ClashStatus" NOT NULL DEFAULT 'DETECTED',
    "overlapStartDate" TIMESTAMP(3),
    "overlapEndDate" TIMESTAMP(3),
    "overlapDays" INTEGER,
    "affectedProducts" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "affectedCustomer" TEXT,
    "combinedDiscount" DECIMAL(10,2),
    "estimatedImpact" DECIMAL(18,2),
    "resolvedAt" TIMESTAMP(3),
    "resolvedById" TEXT,
    "resolutionNote" TEXT,
    "detectedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "description" TEXT,
    "details" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PromotionClash_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClashRule" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "clashType" "ClashType" NOT NULL,
    "severity" "ClashSeverity" NOT NULL DEFAULT 'MEDIUM',
    "config" JSONB NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isBlocking" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ClashRule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "baselines" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "customerId" TEXT,
    "productId" TEXT,
    "channel" "Channel",
    "category" TEXT,
    "brand" TEXT,
    "region" TEXT,
    "periodType" "PeriodType" NOT NULL DEFAULT 'MONTHLY',
    "periodYear" INTEGER NOT NULL,
    "periodMonth" INTEGER,
    "periodWeek" INTEGER,
    "periodQuarter" INTEGER,
    "baselineVolume" DECIMAL(18,2) NOT NULL,
    "baselineRevenue" DECIMAL(18,2) NOT NULL,
    "baselineUnits" INTEGER,
    "baselineCases" DECIMAL(18,2),
    "avgPricePerUnit" DECIMAL(18,4),
    "avgPricePerCase" DECIMAL(18,4),
    "sourceType" "BaselineSourceType" NOT NULL DEFAULT 'HISTORICAL',
    "calculationMethod" TEXT,
    "historicalPeriods" INTEGER,
    "calculationDetails" JSONB,
    "isLocked" BOOLEAN NOT NULL DEFAULT false,
    "lockedAt" TIMESTAMP(3),
    "lockedById" TEXT,
    "lockReason" TEXT,
    "notes" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,
    "updatedById" TEXT,

    CONSTRAINT "baselines_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ChequebookEntry" (
    "id" TEXT NOT NULL,
    "chequeNumber" TEXT NOT NULL,
    "payeeId" TEXT NOT NULL,
    "amount" DECIMAL(15,2) NOT NULL,
    "issueDate" TIMESTAMP(3) NOT NULL,
    "dueDate" TIMESTAMP(3) NOT NULL,
    "status" "ChequeStatus" NOT NULL DEFAULT 'ISSUED',
    "clearedAt" TIMESTAMP(3),
    "voidedAt" TIMESTAMP(3),
    "voidReason" TEXT,
    "claimId" TEXT,
    "bankAccount" TEXT,
    "memo" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ChequebookEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TemplateVersion" (
    "id" TEXT NOT NULL,
    "templateId" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "changes" JSONB,
    "snapshot" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "TemplateVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Scenario" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "baselineId" TEXT,
    "status" "ScenarioStatus" NOT NULL DEFAULT 'DRAFT',
    "parameters" JSONB NOT NULL,
    "assumptions" JSONB,
    "results" JSONB,
    "comparison" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "Scenario_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ScenarioVersion" (
    "id" TEXT NOT NULL,
    "scenarioId" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "parameters" JSONB NOT NULL,
    "results" JSONB,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "ScenarioVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeliveryOrder" (
    "id" TEXT NOT NULL,
    "orderNumber" TEXT NOT NULL,
    "promotionId" TEXT,
    "customerId" TEXT NOT NULL,
    "status" "DeliveryStatus" NOT NULL DEFAULT 'PENDING',
    "scheduledDate" TIMESTAMP(3) NOT NULL,
    "deliveredAt" TIMESTAMP(3),
    "deliveryAddress" TEXT,
    "contactPerson" TEXT,
    "contactPhone" TEXT,
    "trackingInfo" JSONB,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "DeliveryOrder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeliveryLine" (
    "id" TEXT NOT NULL,
    "deliveryOrderId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "deliveredQty" INTEGER NOT NULL DEFAULT 0,
    "damagedQty" INTEGER NOT NULL DEFAULT 0,
    "status" "LineStatus" NOT NULL DEFAULT 'PENDING',
    "notes" TEXT,

    CONSTRAINT "DeliveryLine_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SellTracking" (
    "id" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "period" TEXT NOT NULL,
    "sellInQty" INTEGER NOT NULL DEFAULT 0,
    "sellInValue" DECIMAL(15,2) NOT NULL DEFAULT 0,
    "sellOutQty" INTEGER NOT NULL DEFAULT 0,
    "sellOutValue" DECIMAL(15,2) NOT NULL DEFAULT 0,
    "stockQty" INTEGER NOT NULL DEFAULT 0,
    "stockValue" DECIMAL(15,2) NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SellTracking_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "InventorySnapshot" (
    "id" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "snapshotDate" TIMESTAMP(3) NOT NULL,
    "quantity" INTEGER NOT NULL,
    "value" DECIMAL(15,2) NOT NULL,
    "location" TEXT,
    "batchNumber" TEXT,
    "expiryDate" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "InventorySnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AIInsight" (
    "id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "data" JSONB,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "actionable" BOOLEAN NOT NULL DEFAULT false,
    "action" TEXT,
    "entityType" TEXT,
    "entityId" TEXT,
    "priority" INTEGER NOT NULL DEFAULT 0,
    "isRead" BOOLEAN NOT NULL DEFAULT false,
    "isDismissed" BOOLEAN NOT NULL DEFAULT false,
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT,

    CONSTRAINT "AIInsight_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VoiceCommand" (
    "id" TEXT NOT NULL,
    "audioUrl" TEXT,
    "transcript" TEXT NOT NULL,
    "intent" TEXT,
    "entities" JSONB,
    "action" TEXT,
    "status" "CommandStatus" NOT NULL DEFAULT 'PENDING',
    "result" JSONB,
    "errorMessage" TEXT,
    "processingTime" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT NOT NULL,

    CONSTRAINT "VoiceCommand_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GeographicUnit" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "nameEn" TEXT,
    "level" "GeographicLevel" NOT NULL,
    "parentId" TEXT,
    "latitude" DOUBLE PRECISION,
    "longitude" DOUBLE PRECISION,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "GeographicUnit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Budget" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "category" TEXT,
    "fundType" "BudgetFundType" NOT NULL DEFAULT 'PROMOTIONAL',
    "year" INTEGER NOT NULL,
    "quarter" INTEGER,
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "totalAmount" DECIMAL(18,2) NOT NULL,
    "allocatedAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "spentAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "approvalStatus" "BudgetApprovalStatus" NOT NULL DEFAULT 'DRAFT',
    "approvalLevel" INTEGER NOT NULL DEFAULT 0,
    "currentLevel" INTEGER NOT NULL DEFAULT 0,
    "status" TEXT NOT NULL DEFAULT 'DRAFT',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "constraints" JSONB,
    "previousPeriodId" TEXT,
    "companyId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" TEXT,

    CONSTRAINT "Budget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BudgetAllocation" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "budgetId" TEXT NOT NULL,
    "geographicUnitId" TEXT NOT NULL,
    "parentId" TEXT,
    "allocatedAmount" DECIMAL(18,2) NOT NULL,
    "spentAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "childrenAllocated" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "availableToAllocate" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "status" "AllocationStatus" NOT NULL DEFAULT 'DRAFT',
    "approvedBy" TEXT,
    "approvedAt" TIMESTAMP(3),
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" TEXT,

    CONSTRAINT "BudgetAllocation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BudgetApproval" (
    "id" TEXT NOT NULL,
    "budgetId" TEXT NOT NULL,
    "level" INTEGER NOT NULL,
    "role" TEXT NOT NULL,
    "status" "BudgetApprovalStatus" NOT NULL DEFAULT 'UNDER_REVIEW',
    "reviewerId" TEXT,
    "reviewerName" TEXT,
    "comments" TEXT,
    "submittedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BudgetApproval_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FundActivity" (
    "id" TEXT NOT NULL,
    "budgetId" TEXT NOT NULL,
    "budgetAllocationId" TEXT,
    "promotionId" TEXT,
    "activityType" TEXT NOT NULL,
    "activityName" TEXT NOT NULL,
    "activityCode" TEXT,
    "allocatedAmount" DECIMAL(18,2) NOT NULL,
    "spentAmount" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "revenueGenerated" DECIMAL(18,2),
    "unitsImpacted" INTEGER,
    "roi" DECIMAL(8,4),
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'PLANNED',
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" TEXT,

    CONSTRAINT "FundActivity_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Target" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "year" INTEGER NOT NULL,
    "quarter" INTEGER,
    "month" INTEGER,
    "totalTarget" DECIMAL(18,2) NOT NULL,
    "totalAchieved" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "metric" "TargetMetric" NOT NULL DEFAULT 'CASES',
    "status" TEXT NOT NULL DEFAULT 'DRAFT',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" TEXT,

    CONSTRAINT "Target_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TargetAllocation" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "targetId" TEXT NOT NULL,
    "geographicUnitId" TEXT NOT NULL,
    "parentId" TEXT,
    "targetValue" DECIMAL(18,2) NOT NULL,
    "achievedValue" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "metric" "TargetMetric" NOT NULL DEFAULT 'CASES',
    "childrenTarget" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "progressPercent" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "status" "AllocationStatus" NOT NULL DEFAULT 'DRAFT',
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdBy" TEXT,

    CONSTRAINT "TargetAllocation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "sell_in" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "transactionCode" TEXT NOT NULL,
    "transactionDate" TIMESTAMP(3) NOT NULL,
    "promotionId" TEXT,
    "customerId" TEXT NOT NULL,
    "channelId" TEXT,
    "regionId" TEXT,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "quantityCase" DECIMAL(18,2),
    "grossValue" DECIMAL(18,2) NOT NULL,
    "discountValue" DECIMAL(18,2),
    "netValue" DECIMAL(18,2) NOT NULL,
    "sourceSystem" TEXT,
    "sourceReference" TEXT,
    "periodYear" INTEGER NOT NULL,
    "periodMonth" INTEGER NOT NULL,
    "periodWeek" INTEGER NOT NULL,
    "importedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "importedById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "sell_in_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "sell_out" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "transactionCode" TEXT NOT NULL,
    "transactionDate" TIMESTAMP(3) NOT NULL,
    "promotionId" TEXT,
    "customerId" TEXT NOT NULL,
    "channelId" TEXT,
    "regionId" TEXT,
    "productId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "quantityCase" DECIMAL(18,2),
    "sellingPrice" DECIMAL(18,2) NOT NULL,
    "totalValue" DECIMAL(18,2) NOT NULL,
    "sourceSystem" TEXT,
    "sourceReference" TEXT,
    "periodYear" INTEGER NOT NULL,
    "periodMonth" INTEGER NOT NULL,
    "periodWeek" INTEGER NOT NULL,
    "importedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "importedById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "sell_out_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "customer_inventory" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "snapshotDate" TIMESTAMP(3) NOT NULL,
    "customerId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "openingStock" INTEGER NOT NULL DEFAULT 0,
    "receivedQty" INTEGER NOT NULL DEFAULT 0,
    "soldQty" INTEGER NOT NULL DEFAULT 0,
    "adjustments" INTEGER NOT NULL DEFAULT 0,
    "closingStock" INTEGER NOT NULL DEFAULT 0,
    "avgDailySales" DECIMAL(18,2),
    "daysOfStock" INTEGER,
    "stockValue" DECIMAL(18,2),
    "periodYear" INTEGER NOT NULL,
    "periodMonth" INTEGER NOT NULL,
    "periodWeek" INTEGER,
    "sourceSystem" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "customer_inventory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "delivery_profiles" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "deliveryAddress" TEXT,
    "deliveryCity" TEXT,
    "deliveryRegion" TEXT,
    "deliveryZone" TEXT,
    "contactPerson" TEXT,
    "contactPhone" TEXT,
    "contactEmail" TEXT,
    "preferredDays" "DeliveryDay"[] DEFAULT ARRAY[]::"DeliveryDay"[],
    "preferredTimeStart" TEXT,
    "preferredTimeEnd" TEXT,
    "standardLeadTime" INTEGER NOT NULL DEFAULT 2,
    "expressLeadTime" INTEGER,
    "maxDeliveriesPerWeek" INTEGER,
    "maxUnitsPerDelivery" INTEGER,
    "warehouseCapacity" INTEGER,
    "requiresAppointment" BOOLEAN NOT NULL DEFAULT false,
    "requiresPOD" BOOLEAN NOT NULL DEFAULT true,
    "specialInstructions" TEXT,
    "blackoutDates" TIMESTAMP(3)[] DEFAULT ARRAY[]::TIMESTAMP(3)[],
    "holidaySchedule" TEXT,
    "routeCode" TEXT,
    "routeSequence" INTEGER,
    "distanceFromDC" DECIMAL(10,2),
    "avgDeliveryTime" DECIMAL(5,2),
    "onTimeRate" DECIMAL(5,2),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "delivery_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "delivery_schedules" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "profileId" TEXT NOT NULL,
    "scheduleType" "ScheduleType" NOT NULL DEFAULT 'RECURRING',
    "frequency" "DeliveryFrequency",
    "dayOfWeek" "DeliveryDay",
    "dayOfMonth" INTEGER,
    "weekOfMonth" INTEGER,
    "specificDate" TIMESTAMP(3),
    "timeWindowStart" TEXT,
    "timeWindowEnd" TEXT,
    "estimatedUnits" INTEGER,
    "estimatedValue" DECIMAL(18,2),
    "priority" "DeliveryPriority" NOT NULL DEFAULT 'NORMAL',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "effectiveFrom" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "effectiveTo" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "delivery_schedules_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "promotion_deliveries" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "promotionId" TEXT NOT NULL,
    "profileId" TEXT NOT NULL,
    "plannedDate" TIMESTAMP(3) NOT NULL,
    "actualDate" TIMESTAMP(3),
    "plannedUnits" INTEGER NOT NULL,
    "actualUnits" INTEGER,
    "plannedValue" DECIMAL(18,2) NOT NULL,
    "actualValue" DECIMAL(18,2),
    "status" "DeliveryStatus" NOT NULL DEFAULT 'PLANNED',
    "priority" "DeliveryPriority" NOT NULL DEFAULT 'NORMAL',
    "deliveryNote" TEXT,
    "podReference" TEXT,
    "podSignedAt" TIMESTAMP(3),
    "podSignedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "promotion_deliveries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "volume_contracts" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "status" "VolumeContractStatus" NOT NULL DEFAULT 'DRAFT',
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "targetVolume" DECIMAL(18,2) NOT NULL,
    "currentVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "bonusType" "BonusType" NOT NULL DEFAULT 'PERCENTAGE',
    "bonusValue" DECIMAL(18,2) NOT NULL,
    "bonusCondition" JSONB,
    "channel" "PepsiChannel",
    "region" "PepsiRegion",
    "categories" "PepsiCategory"[] DEFAULT ARRAY[]::"PepsiCategory"[],
    "riskLevel" "RiskLevel" NOT NULL DEFAULT 'ON_TRACK',
    "completionRate" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "notes" TEXT,
    "metadata" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "volume_contracts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "volume_contract_milestones" (
    "id" TEXT NOT NULL,
    "contractId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "targetVolume" DECIMAL(18,2) NOT NULL,
    "achievedVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "deadline" TIMESTAMP(3) NOT NULL,
    "achievedDate" TIMESTAMP(3),
    "bonusAmount" DECIMAL(18,2),
    "isAchieved" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "volume_contract_milestones_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "volume_contract_progress" (
    "id" TEXT NOT NULL,
    "contractId" TEXT NOT NULL,
    "month" INTEGER NOT NULL,
    "year" INTEGER NOT NULL,
    "volume" DECIMAL(18,2) NOT NULL,
    "revenue" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "target" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "cumVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "cumTarget" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "gapPercent" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "volume_contract_progress_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "promo_suggestions" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "customerId" TEXT,
    "contractId" TEXT,
    "type" "PromoSuggestionType" NOT NULL,
    "status" "PromoSuggestionStatus" NOT NULL DEFAULT 'PENDING',
    "priority" INTEGER NOT NULL DEFAULT 5,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "rationale" TEXT,
    "suggestedConfig" JSONB,
    "impactEstimate" JSONB,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "dataInputs" JSONB,
    "modelVersion" TEXT,
    "reviewedBy" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "reviewNotes" TEXT,
    "appliedAt" TIMESTAMP(3),
    "promotionId" TEXT,
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "promo_suggestions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "claim_ai_matches" (
    "id" TEXT NOT NULL,
    "claimId" TEXT NOT NULL,
    "recommendation" "ClaimRecommendation" NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "matchScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "matchedPromotionId" TEXT,
    "matchedAmount" DECIMAL(18,2),
    "variance" DECIMAL(18,2),
    "variancePercent" DOUBLE PRECISION,
    "flags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "riskFactors" JSONB,
    "reasoning" TEXT,
    "modelVersion" TEXT,
    "processedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewedBy" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "finalDecision" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "claim_ai_matches_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "post_promotion_analyses" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "promotionId" TEXT NOT NULL,
    "result" "AnalysisResult" NOT NULL,
    "overallScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "totalSpend" DECIMAL(18,2) NOT NULL,
    "incrementalRevenue" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "roi" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "costPerUnit" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "baselineVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "actualVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "incrementalVolume" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "upliftPercent" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "executionScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "storeCompliance" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "onTimeDelivery" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "keyFindings" JSONB,
    "recommendations" JSONB,
    "lessonsLearned" JSONB,
    "baselineUpdate" JSONB,
    "generatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "post_promotion_analyses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pepsi_products" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "sku" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "nameVi" TEXT,
    "category" "PepsiCategory" NOT NULL,
    "brand" TEXT NOT NULL,
    "packType" "PepsiPackType" NOT NULL,
    "packSize" TEXT,
    "unitsPerCase" INTEGER NOT NULL DEFAULT 24,
    "basePrice" DECIMAL(18,2) NOT NULL,
    "costPrice" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "pepsi_products_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pepsi_stores" (
    "id" TEXT NOT NULL,
    "companyId" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "address" TEXT,
    "district" TEXT,
    "city" TEXT,
    "region" "PepsiRegion",
    "channel" "PepsiChannel",
    "tier" "CustomerTier" NOT NULL DEFAULT 'SILVER',
    "monthlyTarget" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "monthlyActual" DECIMAL(18,2) NOT NULL DEFAULT 0,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "latitude" DOUBLE PRECISION,
    "longitude" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "pepsi_stores_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Company_code_key" ON "Company"("code");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "User_companyId_idx" ON "User"("companyId");

-- CreateIndex
CREATE INDEX "Customer_companyId_idx" ON "Customer"("companyId");

-- CreateIndex
CREATE INDEX "Customer_companyId_channel_idx" ON "Customer"("companyId", "channel");

-- CreateIndex
CREATE INDEX "Customer_companyId_isActive_idx" ON "Customer"("companyId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "Customer_companyId_code_key" ON "Customer"("companyId", "code");

-- CreateIndex
CREATE INDEX "Product_companyId_idx" ON "Product"("companyId");

-- CreateIndex
CREATE UNIQUE INDEX "Product_companyId_sku_key" ON "Product"("companyId", "sku");

-- CreateIndex
CREATE INDEX "Fund_companyId_idx" ON "Fund"("companyId");

-- CreateIndex
CREATE INDEX "Fund_customerId_idx" ON "Fund"("customerId");

-- CreateIndex
CREATE INDEX "Fund_companyId_year_isActive_idx" ON "Fund"("companyId", "year", "isActive");

-- CreateIndex
CREATE INDEX "Fund_companyId_type_idx" ON "Fund"("companyId", "type");

-- CreateIndex
CREATE UNIQUE INDEX "Fund_companyId_code_year_key" ON "Fund"("companyId", "code", "year");

-- CreateIndex
CREATE INDEX "Promotion_customerId_idx" ON "Promotion"("customerId");

-- CreateIndex
CREATE INDEX "Promotion_fundId_idx" ON "Promotion"("fundId");

-- CreateIndex
CREATE INDEX "Promotion_status_idx" ON "Promotion"("status");

-- CreateIndex
CREATE INDEX "Promotion_startDate_endDate_idx" ON "Promotion"("startDate", "endDate");

-- CreateIndex
CREATE INDEX "Promotion_customerId_status_startDate_idx" ON "Promotion"("customerId", "status", "startDate");

-- CreateIndex
CREATE INDEX "Promotion_customerId_startDate_endDate_idx" ON "Promotion"("customerId", "startDate", "endDate");

-- CreateIndex
CREATE INDEX "Promotion_status_startDate_endDate_idx" ON "Promotion"("status", "startDate", "endDate");

-- CreateIndex
CREATE INDEX "Tactic_promotionId_idx" ON "Tactic"("promotionId");

-- CreateIndex
CREATE INDEX "TacticItem_tacticId_idx" ON "TacticItem"("tacticId");

-- CreateIndex
CREATE INDEX "TacticItem_productId_idx" ON "TacticItem"("productId");

-- CreateIndex
CREATE INDEX "Claim_customerId_idx" ON "Claim"("customerId");

-- CreateIndex
CREATE INDEX "Claim_promotionId_idx" ON "Claim"("promotionId");

-- CreateIndex
CREATE INDEX "Claim_status_idx" ON "Claim"("status");

-- CreateIndex
CREATE INDEX "Claim_status_claimDate_idx" ON "Claim"("status", "claimDate");

-- CreateIndex
CREATE INDEX "Claim_customerId_status_idx" ON "Claim"("customerId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "Settlement_claimId_key" ON "Settlement"("claimId");

-- CreateIndex
CREATE INDEX "Transaction_fundId_idx" ON "Transaction"("fundId");

-- CreateIndex
CREATE INDEX "Transaction_promotionId_idx" ON "Transaction"("promotionId");

-- CreateIndex
CREATE INDEX "Transaction_claimId_idx" ON "Transaction"("claimId");

-- CreateIndex
CREATE INDEX "Transaction_createdAt_idx" ON "Transaction"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "File_s3Key_key" ON "File"("s3Key");

-- CreateIndex
CREATE INDEX "File_uploadedById_idx" ON "File"("uploadedById");

-- CreateIndex
CREATE INDEX "File_category_idx" ON "File"("category");

-- CreateIndex
CREATE UNIQUE INDEX "POA_fileId_key" ON "POA"("fileId");

-- CreateIndex
CREATE INDEX "POA_promotionId_idx" ON "POA"("promotionId");

-- CreateIndex
CREATE INDEX "POA_status_idx" ON "POA"("status");

-- CreateIndex
CREATE UNIQUE INDEX "POP_fileId_key" ON "POP"("fileId");

-- CreateIndex
CREATE INDEX "POP_claimId_idx" ON "POP"("claimId");

-- CreateIndex
CREATE INDEX "POP_status_idx" ON "POP"("status");

-- CreateIndex
CREATE INDEX "ApprovalRule_companyId_idx" ON "ApprovalRule"("companyId");

-- CreateIndex
CREATE INDEX "ApprovalRule_minAmount_idx" ON "ApprovalRule"("minAmount");

-- CreateIndex
CREATE INDEX "ApprovalRule_isActive_idx" ON "ApprovalRule"("isActive");

-- CreateIndex
CREATE UNIQUE INDEX "ApprovalRule_companyId_name_key" ON "ApprovalRule"("companyId", "name");

-- CreateIndex
CREATE INDEX "AuthorizedDistributionList_customerId_idx" ON "AuthorizedDistributionList"("customerId");

-- CreateIndex
CREATE INDEX "AuthorizedDistributionList_productId_idx" ON "AuthorizedDistributionList"("productId");

-- CreateIndex
CREATE INDEX "AuthorizedDistributionList_companyId_idx" ON "AuthorizedDistributionList"("companyId");

-- CreateIndex
CREATE UNIQUE INDEX "AuthorizedDistributionList_customerId_productId_key" ON "AuthorizedDistributionList"("customerId", "productId");

-- CreateIndex
CREATE INDEX "ADLEntry_companyId_scope_channel_idx" ON "ADLEntry"("companyId", "scope", "channel");

-- CreateIndex
CREATE INDEX "ADLEntry_companyId_customerId_productId_idx" ON "ADLEntry"("companyId", "customerId", "productId");

-- CreateIndex
CREATE INDEX "ADLEntry_companyId_brand_idx" ON "ADLEntry"("companyId", "brand");

-- CreateIndex
CREATE INDEX "ADLEntry_companyId_category_idx" ON "ADLEntry"("companyId", "category");

-- CreateIndex
CREATE INDEX "ADLEntry_effectiveFrom_effectiveTo_idx" ON "ADLEntry"("effectiveFrom", "effectiveTo");

-- CreateIndex
CREATE INDEX "PromotionTemplate_companyId_category_idx" ON "PromotionTemplate"("companyId", "category");

-- CreateIndex
CREATE INDEX "PromotionTemplate_companyId_isPublic_idx" ON "PromotionTemplate"("companyId", "isPublic");

-- CreateIndex
CREATE INDEX "ai_conversations_userId_idx" ON "ai_conversations"("userId");

-- CreateIndex
CREATE INDEX "ai_suggestions_type_createdAt_idx" ON "ai_suggestions"("type", "createdAt");

-- CreateIndex
CREATE INDEX "FiscalPeriod_companyId_status_idx" ON "FiscalPeriod"("companyId", "status");

-- CreateIndex
CREATE INDEX "FiscalPeriod_companyId_year_quarter_idx" ON "FiscalPeriod"("companyId", "year", "quarter");

-- CreateIndex
CREATE UNIQUE INDEX "FiscalPeriod_companyId_year_month_key" ON "FiscalPeriod"("companyId", "year", "month");

-- CreateIndex
CREATE INDEX "AccrualEntry_companyId_promotionId_idx" ON "AccrualEntry"("companyId", "promotionId");

-- CreateIndex
CREATE INDEX "AccrualEntry_companyId_fiscalPeriodId_idx" ON "AccrualEntry"("companyId", "fiscalPeriodId");

-- CreateIndex
CREATE INDEX "AccrualEntry_companyId_status_idx" ON "AccrualEntry"("companyId", "status");

-- CreateIndex
CREATE INDEX "AccrualEntry_companyId_entryDate_idx" ON "AccrualEntry"("companyId", "entryDate");

-- CreateIndex
CREATE UNIQUE INDEX "GLJournal_journalNumber_key" ON "GLJournal"("journalNumber");

-- CreateIndex
CREATE INDEX "GLJournal_companyId_fiscalPeriodId_idx" ON "GLJournal"("companyId", "fiscalPeriodId");

-- CreateIndex
CREATE INDEX "GLJournal_companyId_journalDate_idx" ON "GLJournal"("companyId", "journalDate");

-- CreateIndex
CREATE INDEX "GLJournal_companyId_status_idx" ON "GLJournal"("companyId", "status");

-- CreateIndex
CREATE INDEX "GLJournalLine_journalId_idx" ON "GLJournalLine"("journalId");

-- CreateIndex
CREATE INDEX "GLJournalLine_accountCode_idx" ON "GLJournalLine"("accountCode");

-- CreateIndex
CREATE INDEX "GLAccount_companyId_type_idx" ON "GLAccount"("companyId", "type");

-- CreateIndex
CREATE UNIQUE INDEX "GLAccount_companyId_code_key" ON "GLAccount"("companyId", "code");

-- CreateIndex
CREATE UNIQUE INDEX "AccrualConfig_companyId_key" ON "AccrualConfig"("companyId");

-- CreateIndex
CREATE INDEX "Deduction_companyId_customerId_idx" ON "Deduction"("companyId", "customerId");

-- CreateIndex
CREATE INDEX "Deduction_companyId_status_idx" ON "Deduction"("companyId", "status");

-- CreateIndex
CREATE INDEX "Deduction_companyId_deductionDate_idx" ON "Deduction"("companyId", "deductionDate");

-- CreateIndex
CREATE INDEX "Deduction_companyId_agingBucket_idx" ON "Deduction"("companyId", "agingBucket");

-- CreateIndex
CREATE INDEX "Deduction_matchedPromotionId_idx" ON "Deduction"("matchedPromotionId");

-- CreateIndex
CREATE INDEX "Deduction_matchedClaimId_idx" ON "Deduction"("matchedClaimId");

-- CreateIndex
CREATE UNIQUE INDEX "Deduction_companyId_deductionNumber_key" ON "Deduction"("companyId", "deductionNumber");

-- CreateIndex
CREATE UNIQUE INDEX "DeductionDispute_disputeNumber_key" ON "DeductionDispute"("disputeNumber");

-- CreateIndex
CREATE INDEX "DeductionDispute_deductionId_idx" ON "DeductionDispute"("deductionId");

-- CreateIndex
CREATE INDEX "DeductionDispute_status_idx" ON "DeductionDispute"("status");

-- CreateIndex
CREATE INDEX "DeductionDocument_deductionId_idx" ON "DeductionDocument"("deductionId");

-- CreateIndex
CREATE INDEX "DisputeDocument_disputeId_idx" ON "DisputeDocument"("disputeId");

-- CreateIndex
CREATE INDEX "DeductionComment_deductionId_idx" ON "DeductionComment"("deductionId");

-- CreateIndex
CREATE INDEX "DeductionActivity_deductionId_idx" ON "DeductionActivity"("deductionId");

-- CreateIndex
CREATE INDEX "DeductionActivity_createdAt_idx" ON "DeductionActivity"("createdAt");

-- CreateIndex
CREATE INDEX "WriteOffRule_companyId_isActive_idx" ON "WriteOffRule"("companyId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "WriteOffRule_companyId_name_key" ON "WriteOffRule"("companyId", "name");

-- CreateIndex
CREATE INDEX "DeductionImportBatch_companyId_status_idx" ON "DeductionImportBatch"("companyId", "status");

-- CreateIndex
CREATE INDEX "DeductionImportBatch_createdAt_idx" ON "DeductionImportBatch"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "SSOConfig_companyId_key" ON "SSOConfig"("companyId");

-- CreateIndex
CREATE INDEX "SSOConfig_provider_idx" ON "SSOConfig"("provider");

-- CreateIndex
CREATE UNIQUE INDEX "MFAConfig_companyId_key" ON "MFAConfig"("companyId");

-- CreateIndex
CREATE INDEX "UserMFA_userId_isActive_idx" ON "UserMFA"("userId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "UserMFA_userId_type_key" ON "UserMFA"("userId", "type");

-- CreateIndex
CREATE INDEX "MFAChallenge_userId_status_idx" ON "MFAChallenge"("userId", "status");

-- CreateIndex
CREATE INDEX "MFAChallenge_expiresAt_idx" ON "MFAChallenge"("expiresAt");

-- CreateIndex
CREATE INDEX "SOXControl_companyId_type_status_idx" ON "SOXControl"("companyId", "type", "status");

-- CreateIndex
CREATE UNIQUE INDEX "SOXControl_companyId_code_key" ON "SOXControl"("companyId", "code");

-- CreateIndex
CREATE INDEX "SOXViolation_companyId_controlId_idx" ON "SOXViolation"("companyId", "controlId");

-- CreateIndex
CREATE INDEX "SOXViolation_companyId_userId_idx" ON "SOXViolation"("companyId", "userId");

-- CreateIndex
CREATE INDEX "SOXViolation_createdAt_idx" ON "SOXViolation"("createdAt");

-- CreateIndex
CREATE INDEX "ImmutableAuditLog_companyId_entityType_entityId_idx" ON "ImmutableAuditLog"("companyId", "entityType", "entityId");

-- CreateIndex
CREATE INDEX "ImmutableAuditLog_companyId_userId_idx" ON "ImmutableAuditLog"("companyId", "userId");

-- CreateIndex
CREATE INDEX "ImmutableAuditLog_companyId_action_idx" ON "ImmutableAuditLog"("companyId", "action");

-- CreateIndex
CREATE INDEX "ImmutableAuditLog_companyId_timestamp_idx" ON "ImmutableAuditLog"("companyId", "timestamp");

-- CreateIndex
CREATE UNIQUE INDEX "ImmutableAuditLog_companyId_sequenceNumber_key" ON "ImmutableAuditLog"("companyId", "sequenceNumber");

-- CreateIndex
CREATE UNIQUE INDEX "UserSession_token_key" ON "UserSession"("token");

-- CreateIndex
CREATE INDEX "UserSession_userId_status_idx" ON "UserSession"("userId", "status");

-- CreateIndex
CREATE INDEX "UserSession_companyId_status_idx" ON "UserSession"("companyId", "status");

-- CreateIndex
CREATE INDEX "UserSession_expiresAt_idx" ON "UserSession"("expiresAt");

-- CreateIndex
CREATE INDEX "UserSession_token_idx" ON "UserSession"("token");

-- CreateIndex
CREATE INDEX "ERPConnection_companyId_status_idx" ON "ERPConnection"("companyId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "ERPConnection_companyId_name_key" ON "ERPConnection"("companyId", "name");

-- CreateIndex
CREATE INDEX "ERPFieldMapping_connectionId_entityType_idx" ON "ERPFieldMapping"("connectionId", "entityType");

-- CreateIndex
CREATE UNIQUE INDEX "ERPFieldMapping_connectionId_entityType_promoMasterField_key" ON "ERPFieldMapping"("connectionId", "entityType", "promoMasterField");

-- CreateIndex
CREATE INDEX "SyncConfig_connectionId_isActive_idx" ON "SyncConfig"("connectionId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "SyncConfig_connectionId_entityType_direction_key" ON "SyncConfig"("connectionId", "entityType", "direction");

-- CreateIndex
CREATE INDEX "SyncJob_connectionId_status_idx" ON "SyncJob"("connectionId", "status");

-- CreateIndex
CREATE INDEX "SyncJob_entityType_status_idx" ON "SyncJob"("entityType", "status");

-- CreateIndex
CREATE INDEX "SyncJob_startedAt_idx" ON "SyncJob"("startedAt");

-- CreateIndex
CREATE INDEX "SyncJobLog_jobId_level_idx" ON "SyncJobLog"("jobId", "level");

-- CreateIndex
CREATE INDEX "SyncJobLog_createdAt_idx" ON "SyncJobLog"("createdAt");

-- CreateIndex
CREATE INDEX "EntitySyncStatus_connectionId_entityType_idx" ON "EntitySyncStatus"("connectionId", "entityType");

-- CreateIndex
CREATE INDEX "EntitySyncStatus_hasConflict_idx" ON "EntitySyncStatus"("hasConflict");

-- CreateIndex
CREATE UNIQUE INDEX "EntitySyncStatus_companyId_entityType_entityId_key" ON "EntitySyncStatus"("companyId", "entityType", "entityId");

-- CreateIndex
CREATE UNIQUE INDEX "APIKey_keyHash_key" ON "APIKey"("keyHash");

-- CreateIndex
CREATE INDEX "APIKey_companyId_status_idx" ON "APIKey"("companyId", "status");

-- CreateIndex
CREATE INDEX "APIKey_keyPrefix_idx" ON "APIKey"("keyPrefix");

-- CreateIndex
CREATE INDEX "APIRequestLog_apiKeyId_createdAt_idx" ON "APIRequestLog"("apiKeyId", "createdAt");

-- CreateIndex
CREATE INDEX "APIRequestLog_path_createdAt_idx" ON "APIRequestLog"("path", "createdAt");

-- CreateIndex
CREATE INDEX "APIRequestLog_statusCode_idx" ON "APIRequestLog"("statusCode");

-- CreateIndex
CREATE INDEX "WebhookSubscription_companyId_isActive_idx" ON "WebhookSubscription"("companyId", "isActive");

-- CreateIndex
CREATE UNIQUE INDEX "WebhookDelivery_eventId_key" ON "WebhookDelivery"("eventId");

-- CreateIndex
CREATE INDEX "WebhookDelivery_subscriptionId_status_idx" ON "WebhookDelivery"("subscriptionId", "status");

-- CreateIndex
CREATE INDEX "WebhookDelivery_eventType_createdAt_idx" ON "WebhookDelivery"("eventType", "createdAt");

-- CreateIndex
CREATE INDEX "WebhookDelivery_status_nextRetryAt_idx" ON "WebhookDelivery"("status", "nextRetryAt");

-- CreateIndex
CREATE INDEX "Dashboard_companyId_userId_idx" ON "Dashboard"("companyId", "userId");

-- CreateIndex
CREATE INDEX "Dashboard_type_idx" ON "Dashboard"("type");

-- CreateIndex
CREATE INDEX "DashboardWidget_dashboardId_idx" ON "DashboardWidget"("dashboardId");

-- CreateIndex
CREATE INDEX "ReportDefinition_companyId_category_idx" ON "ReportDefinition"("companyId", "category");

-- CreateIndex
CREATE INDEX "ReportSchedule_reportId_isActive_idx" ON "ReportSchedule"("reportId", "isActive");

-- CreateIndex
CREATE INDEX "ReportSchedule_nextRunAt_idx" ON "ReportSchedule"("nextRunAt");

-- CreateIndex
CREATE INDEX "ReportExecution_reportId_status_idx" ON "ReportExecution"("reportId", "status");

-- CreateIndex
CREATE INDEX "ReportExecution_createdAt_idx" ON "ReportExecution"("createdAt");

-- CreateIndex
CREATE INDEX "Notification_userId_status_idx" ON "Notification"("userId", "status");

-- CreateIndex
CREATE INDEX "Notification_companyId_type_idx" ON "Notification"("companyId", "type");

-- CreateIndex
CREATE INDEX "Notification_createdAt_idx" ON "Notification"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "NotificationPreference_userId_notificationType_key" ON "NotificationPreference"("userId", "notificationType");

-- CreateIndex
CREATE UNIQUE INDEX "PushToken_token_key" ON "PushToken"("token");

-- CreateIndex
CREATE INDEX "PushToken_userId_isActive_idx" ON "PushToken"("userId", "isActive");

-- CreateIndex
CREATE INDEX "AlertRule_companyId_isActive_idx" ON "AlertRule"("companyId", "isActive");

-- CreateIndex
CREATE INDEX "AlertRule_metric_idx" ON "AlertRule"("metric");

-- CreateIndex
CREATE INDEX "AlertRule_entityType_idx" ON "AlertRule"("entityType");

-- CreateIndex
CREATE INDEX "TriggeredAlert_ruleId_createdAt_idx" ON "TriggeredAlert"("ruleId", "createdAt");

-- CreateIndex
CREATE INDEX "TriggeredAlert_acknowledgedAt_idx" ON "TriggeredAlert"("acknowledgedAt");

-- CreateIndex
CREATE INDEX "TriggeredAlert_entityType_entityId_idx" ON "TriggeredAlert"("entityType", "entityId");

-- CreateIndex
CREATE INDEX "TriggeredAlert_status_idx" ON "TriggeredAlert"("status");

-- CreateIndex
CREATE INDEX "Insight_companyId_type_idx" ON "Insight"("companyId", "type");

-- CreateIndex
CREATE INDEX "Insight_createdAt_idx" ON "Insight"("createdAt");

-- CreateIndex
CREATE INDEX "Insight_actionable_actionTaken_idx" ON "Insight"("actionable", "actionTaken");

-- CreateIndex
CREATE INDEX "ForecastModel_companyId_metric_idx" ON "ForecastModel"("companyId", "metric");

-- CreateIndex
CREATE INDEX "Forecast_modelId_periodStart_idx" ON "Forecast"("modelId", "periodStart");

-- CreateIndex
CREATE INDEX "OfflineSyncQueue_userId_status_idx" ON "OfflineSyncQueue"("userId", "status");

-- CreateIndex
CREATE INDEX "OfflineSyncQueue_createdAt_idx" ON "OfflineSyncQueue"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "UserDevice_deviceId_key" ON "UserDevice"("deviceId");

-- CreateIndex
CREATE INDEX "UserDevice_userId_isActive_idx" ON "UserDevice"("userId", "isActive");

-- CreateIndex
CREATE INDEX "PromotionClash_companyId_status_idx" ON "PromotionClash"("companyId", "status");

-- CreateIndex
CREATE INDEX "PromotionClash_companyId_severity_idx" ON "PromotionClash"("companyId", "severity");

-- CreateIndex
CREATE INDEX "PromotionClash_promotionAId_idx" ON "PromotionClash"("promotionAId");

-- CreateIndex
CREATE INDEX "PromotionClash_promotionBId_idx" ON "PromotionClash"("promotionBId");

-- CreateIndex
CREATE INDEX "PromotionClash_detectedAt_idx" ON "PromotionClash"("detectedAt");

-- CreateIndex
CREATE UNIQUE INDEX "PromotionClash_promotionAId_promotionBId_clashType_key" ON "PromotionClash"("promotionAId", "promotionBId", "clashType");

-- CreateIndex
CREATE INDEX "ClashRule_companyId_isActive_idx" ON "ClashRule"("companyId", "isActive");

-- CreateIndex
CREATE INDEX "ClashRule_clashType_idx" ON "ClashRule"("clashType");

-- CreateIndex
CREATE UNIQUE INDEX "ClashRule_companyId_name_key" ON "ClashRule"("companyId", "name");

-- CreateIndex
CREATE INDEX "baselines_companyId_periodYear_periodMonth_idx" ON "baselines"("companyId", "periodYear", "periodMonth");

-- CreateIndex
CREATE INDEX "baselines_companyId_customerId_periodYear_idx" ON "baselines"("companyId", "customerId", "periodYear");

-- CreateIndex
CREATE INDEX "baselines_companyId_productId_periodYear_idx" ON "baselines"("companyId", "productId", "periodYear");

-- CreateIndex
CREATE INDEX "baselines_companyId_channel_periodYear_idx" ON "baselines"("companyId", "channel", "periodYear");

-- CreateIndex
CREATE INDEX "baselines_companyId_isLocked_idx" ON "baselines"("companyId", "isLocked");

-- CreateIndex
CREATE UNIQUE INDEX "baselines_companyId_customerId_productId_channel_category_b_key" ON "baselines"("companyId", "customerId", "productId", "channel", "category", "brand", "region", "periodType", "periodYear", "periodMonth", "periodWeek", "periodQuarter");

-- CreateIndex
CREATE UNIQUE INDEX "ChequebookEntry_chequeNumber_key" ON "ChequebookEntry"("chequeNumber");

-- CreateIndex
CREATE INDEX "ChequebookEntry_payeeId_idx" ON "ChequebookEntry"("payeeId");

-- CreateIndex
CREATE INDEX "ChequebookEntry_status_idx" ON "ChequebookEntry"("status");

-- CreateIndex
CREATE INDEX "ChequebookEntry_issueDate_idx" ON "ChequebookEntry"("issueDate");

-- CreateIndex
CREATE INDEX "TemplateVersion_templateId_idx" ON "TemplateVersion"("templateId");

-- CreateIndex
CREATE UNIQUE INDEX "TemplateVersion_templateId_version_key" ON "TemplateVersion"("templateId", "version");

-- CreateIndex
CREATE INDEX "Scenario_status_idx" ON "Scenario"("status");

-- CreateIndex
CREATE INDEX "Scenario_baselineId_idx" ON "Scenario"("baselineId");

-- CreateIndex
CREATE INDEX "ScenarioVersion_scenarioId_idx" ON "ScenarioVersion"("scenarioId");

-- CreateIndex
CREATE UNIQUE INDEX "ScenarioVersion_scenarioId_version_key" ON "ScenarioVersion"("scenarioId", "version");

-- CreateIndex
CREATE UNIQUE INDEX "DeliveryOrder_orderNumber_key" ON "DeliveryOrder"("orderNumber");

-- CreateIndex
CREATE INDEX "DeliveryOrder_customerId_idx" ON "DeliveryOrder"("customerId");

-- CreateIndex
CREATE INDEX "DeliveryOrder_promotionId_idx" ON "DeliveryOrder"("promotionId");

-- CreateIndex
CREATE INDEX "DeliveryOrder_status_idx" ON "DeliveryOrder"("status");

-- CreateIndex
CREATE INDEX "DeliveryOrder_scheduledDate_idx" ON "DeliveryOrder"("scheduledDate");

-- CreateIndex
CREATE INDEX "DeliveryLine_deliveryOrderId_idx" ON "DeliveryLine"("deliveryOrderId");

-- CreateIndex
CREATE INDEX "DeliveryLine_productId_idx" ON "DeliveryLine"("productId");

-- CreateIndex
CREATE INDEX "SellTracking_customerId_idx" ON "SellTracking"("customerId");

-- CreateIndex
CREATE INDEX "SellTracking_productId_idx" ON "SellTracking"("productId");

-- CreateIndex
CREATE INDEX "SellTracking_period_idx" ON "SellTracking"("period");

-- CreateIndex
CREATE UNIQUE INDEX "SellTracking_customerId_productId_period_key" ON "SellTracking"("customerId", "productId", "period");

-- CreateIndex
CREATE INDEX "InventorySnapshot_customerId_idx" ON "InventorySnapshot"("customerId");

-- CreateIndex
CREATE INDEX "InventorySnapshot_productId_idx" ON "InventorySnapshot"("productId");

-- CreateIndex
CREATE INDEX "InventorySnapshot_snapshotDate_idx" ON "InventorySnapshot"("snapshotDate");

-- CreateIndex
CREATE INDEX "AIInsight_type_idx" ON "AIInsight"("type");

-- CreateIndex
CREATE INDEX "AIInsight_userId_idx" ON "AIInsight"("userId");

-- CreateIndex
CREATE INDEX "AIInsight_isRead_idx" ON "AIInsight"("isRead");

-- CreateIndex
CREATE INDEX "AIInsight_createdAt_idx" ON "AIInsight"("createdAt");

-- CreateIndex
CREATE INDEX "VoiceCommand_userId_idx" ON "VoiceCommand"("userId");

-- CreateIndex
CREATE INDEX "VoiceCommand_status_idx" ON "VoiceCommand"("status");

-- CreateIndex
CREATE INDEX "VoiceCommand_createdAt_idx" ON "VoiceCommand"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "GeographicUnit_code_key" ON "GeographicUnit"("code");

-- CreateIndex
CREATE INDEX "GeographicUnit_parentId_idx" ON "GeographicUnit"("parentId");

-- CreateIndex
CREATE INDEX "GeographicUnit_level_idx" ON "GeographicUnit"("level");

-- CreateIndex
CREATE INDEX "GeographicUnit_code_idx" ON "GeographicUnit"("code");

-- CreateIndex
CREATE UNIQUE INDEX "Budget_code_key" ON "Budget"("code");

-- CreateIndex
CREATE UNIQUE INDEX "Budget_previousPeriodId_key" ON "Budget"("previousPeriodId");

-- CreateIndex
CREATE INDEX "Budget_year_quarter_idx" ON "Budget"("year", "quarter");

-- CreateIndex
CREATE INDEX "Budget_status_idx" ON "Budget"("status");

-- CreateIndex
CREATE INDEX "Budget_approvalStatus_idx" ON "Budget"("approvalStatus");

-- CreateIndex
CREATE INDEX "Budget_companyId_idx" ON "Budget"("companyId");

-- CreateIndex
CREATE INDEX "Budget_fundType_idx" ON "Budget"("fundType");

-- CreateIndex
CREATE UNIQUE INDEX "BudgetAllocation_code_key" ON "BudgetAllocation"("code");

-- CreateIndex
CREATE INDEX "BudgetAllocation_budgetId_idx" ON "BudgetAllocation"("budgetId");

-- CreateIndex
CREATE INDEX "BudgetAllocation_parentId_idx" ON "BudgetAllocation"("parentId");

-- CreateIndex
CREATE INDEX "BudgetAllocation_geographicUnitId_idx" ON "BudgetAllocation"("geographicUnitId");

-- CreateIndex
CREATE INDEX "BudgetAllocation_status_idx" ON "BudgetAllocation"("status");

-- CreateIndex
CREATE UNIQUE INDEX "BudgetAllocation_budgetId_geographicUnitId_key" ON "BudgetAllocation"("budgetId", "geographicUnitId");

-- CreateIndex
CREATE INDEX "BudgetApproval_budgetId_idx" ON "BudgetApproval"("budgetId");

-- CreateIndex
CREATE INDEX "BudgetApproval_status_idx" ON "BudgetApproval"("status");

-- CreateIndex
CREATE INDEX "BudgetApproval_level_idx" ON "BudgetApproval"("level");

-- CreateIndex
CREATE INDEX "FundActivity_budgetId_idx" ON "FundActivity"("budgetId");

-- CreateIndex
CREATE INDEX "FundActivity_budgetAllocationId_idx" ON "FundActivity"("budgetAllocationId");

-- CreateIndex
CREATE INDEX "FundActivity_activityType_idx" ON "FundActivity"("activityType");

-- CreateIndex
CREATE INDEX "FundActivity_status_idx" ON "FundActivity"("status");

-- CreateIndex
CREATE INDEX "FundActivity_promotionId_idx" ON "FundActivity"("promotionId");

-- CreateIndex
CREATE UNIQUE INDEX "Target_code_key" ON "Target"("code");

-- CreateIndex
CREATE INDEX "Target_year_quarter_idx" ON "Target"("year", "quarter");

-- CreateIndex
CREATE INDEX "Target_status_idx" ON "Target"("status");

-- CreateIndex
CREATE UNIQUE INDEX "TargetAllocation_code_key" ON "TargetAllocation"("code");

-- CreateIndex
CREATE INDEX "TargetAllocation_targetId_idx" ON "TargetAllocation"("targetId");

-- CreateIndex
CREATE INDEX "TargetAllocation_parentId_idx" ON "TargetAllocation"("parentId");

-- CreateIndex
CREATE INDEX "TargetAllocation_geographicUnitId_idx" ON "TargetAllocation"("geographicUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "TargetAllocation_targetId_geographicUnitId_key" ON "TargetAllocation"("targetId", "geographicUnitId");

-- CreateIndex
CREATE UNIQUE INDEX "sell_in_transactionCode_key" ON "sell_in"("transactionCode");

-- CreateIndex
CREATE INDEX "sell_in_companyId_transactionDate_idx" ON "sell_in"("companyId", "transactionDate");

-- CreateIndex
CREATE INDEX "sell_in_companyId_promotionId_idx" ON "sell_in"("companyId", "promotionId");

-- CreateIndex
CREATE INDEX "sell_in_companyId_customerId_productId_idx" ON "sell_in"("companyId", "customerId", "productId");

-- CreateIndex
CREATE INDEX "sell_in_companyId_periodYear_periodMonth_idx" ON "sell_in"("companyId", "periodYear", "periodMonth");

-- CreateIndex
CREATE UNIQUE INDEX "sell_out_transactionCode_key" ON "sell_out"("transactionCode");

-- CreateIndex
CREATE INDEX "sell_out_companyId_transactionDate_idx" ON "sell_out"("companyId", "transactionDate");

-- CreateIndex
CREATE INDEX "sell_out_companyId_promotionId_idx" ON "sell_out"("companyId", "promotionId");

-- CreateIndex
CREATE INDEX "sell_out_companyId_customerId_productId_idx" ON "sell_out"("companyId", "customerId", "productId");

-- CreateIndex
CREATE INDEX "sell_out_companyId_periodYear_periodMonth_idx" ON "sell_out"("companyId", "periodYear", "periodMonth");

-- CreateIndex
CREATE INDEX "customer_inventory_companyId_snapshotDate_idx" ON "customer_inventory"("companyId", "snapshotDate");

-- CreateIndex
CREATE INDEX "customer_inventory_companyId_customerId_idx" ON "customer_inventory"("companyId", "customerId");

-- CreateIndex
CREATE UNIQUE INDEX "customer_inventory_companyId_customerId_productId_snapshotD_key" ON "customer_inventory"("companyId", "customerId", "productId", "snapshotDate");

-- CreateIndex
CREATE UNIQUE INDEX "delivery_profiles_customerId_key" ON "delivery_profiles"("customerId");

-- CreateIndex
CREATE INDEX "delivery_profiles_companyId_isActive_idx" ON "delivery_profiles"("companyId", "isActive");

-- CreateIndex
CREATE INDEX "delivery_profiles_companyId_routeCode_idx" ON "delivery_profiles"("companyId", "routeCode");

-- CreateIndex
CREATE INDEX "delivery_schedules_companyId_profileId_idx" ON "delivery_schedules"("companyId", "profileId");

-- CreateIndex
CREATE INDEX "delivery_schedules_companyId_scheduleType_idx" ON "delivery_schedules"("companyId", "scheduleType");

-- CreateIndex
CREATE INDEX "promotion_deliveries_companyId_promotionId_idx" ON "promotion_deliveries"("companyId", "promotionId");

-- CreateIndex
CREATE INDEX "promotion_deliveries_companyId_profileId_idx" ON "promotion_deliveries"("companyId", "profileId");

-- CreateIndex
CREATE INDEX "promotion_deliveries_companyId_plannedDate_idx" ON "promotion_deliveries"("companyId", "plannedDate");

-- CreateIndex
CREATE INDEX "promotion_deliveries_companyId_status_idx" ON "promotion_deliveries"("companyId", "status");

-- CreateIndex
CREATE INDEX "volume_contracts_companyId_idx" ON "volume_contracts"("companyId");

-- CreateIndex
CREATE INDEX "volume_contracts_customerId_idx" ON "volume_contracts"("customerId");

-- CreateIndex
CREATE INDEX "volume_contracts_status_idx" ON "volume_contracts"("status");

-- CreateIndex
CREATE INDEX "volume_contracts_startDate_endDate_idx" ON "volume_contracts"("startDate", "endDate");

-- CreateIndex
CREATE UNIQUE INDEX "volume_contracts_companyId_code_key" ON "volume_contracts"("companyId", "code");

-- CreateIndex
CREATE INDEX "volume_contract_milestones_contractId_idx" ON "volume_contract_milestones"("contractId");

-- CreateIndex
CREATE INDEX "volume_contract_milestones_deadline_idx" ON "volume_contract_milestones"("deadline");

-- CreateIndex
CREATE INDEX "volume_contract_progress_contractId_idx" ON "volume_contract_progress"("contractId");

-- CreateIndex
CREATE UNIQUE INDEX "volume_contract_progress_contractId_year_month_key" ON "volume_contract_progress"("contractId", "year", "month");

-- CreateIndex
CREATE INDEX "promo_suggestions_companyId_idx" ON "promo_suggestions"("companyId");

-- CreateIndex
CREATE INDEX "promo_suggestions_customerId_idx" ON "promo_suggestions"("customerId");

-- CreateIndex
CREATE INDEX "promo_suggestions_contractId_idx" ON "promo_suggestions"("contractId");

-- CreateIndex
CREATE INDEX "promo_suggestions_status_idx" ON "promo_suggestions"("status");

-- CreateIndex
CREATE INDEX "promo_suggestions_type_status_idx" ON "promo_suggestions"("type", "status");

-- CreateIndex
CREATE UNIQUE INDEX "claim_ai_matches_claimId_key" ON "claim_ai_matches"("claimId");

-- CreateIndex
CREATE INDEX "claim_ai_matches_recommendation_idx" ON "claim_ai_matches"("recommendation");

-- CreateIndex
CREATE INDEX "claim_ai_matches_confidence_idx" ON "claim_ai_matches"("confidence");

-- CreateIndex
CREATE INDEX "claim_ai_matches_processedAt_idx" ON "claim_ai_matches"("processedAt");

-- CreateIndex
CREATE UNIQUE INDEX "post_promotion_analyses_promotionId_key" ON "post_promotion_analyses"("promotionId");

-- CreateIndex
CREATE INDEX "post_promotion_analyses_companyId_idx" ON "post_promotion_analyses"("companyId");

-- CreateIndex
CREATE INDEX "post_promotion_analyses_result_idx" ON "post_promotion_analyses"("result");

-- CreateIndex
CREATE INDEX "post_promotion_analyses_generatedAt_idx" ON "post_promotion_analyses"("generatedAt");

-- CreateIndex
CREATE INDEX "pepsi_products_companyId_idx" ON "pepsi_products"("companyId");

-- CreateIndex
CREATE INDEX "pepsi_products_category_idx" ON "pepsi_products"("category");

-- CreateIndex
CREATE INDEX "pepsi_products_brand_idx" ON "pepsi_products"("brand");

-- CreateIndex
CREATE UNIQUE INDEX "pepsi_products_companyId_sku_key" ON "pepsi_products"("companyId", "sku");

-- CreateIndex
CREATE INDEX "pepsi_stores_companyId_idx" ON "pepsi_stores"("companyId");

-- CreateIndex
CREATE INDEX "pepsi_stores_customerId_idx" ON "pepsi_stores"("customerId");

-- CreateIndex
CREATE INDEX "pepsi_stores_region_idx" ON "pepsi_stores"("region");

-- CreateIndex
CREATE INDEX "pepsi_stores_channel_idx" ON "pepsi_stores"("channel");

-- CreateIndex
CREATE UNIQUE INDEX "pepsi_stores_companyId_code_key" ON "pepsi_stores"("companyId", "code");

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Customer" ADD CONSTRAINT "Customer_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Product" ADD CONSTRAINT "Product_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Fund" ADD CONSTRAINT "Fund_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Fund" ADD CONSTRAINT "Fund_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Promotion" ADD CONSTRAINT "Promotion_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Promotion" ADD CONSTRAINT "Promotion_fundId_fkey" FOREIGN KEY ("fundId") REFERENCES "Fund"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Promotion" ADD CONSTRAINT "Promotion_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tactic" ADD CONSTRAINT "Tactic_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TacticItem" ADD CONSTRAINT "TacticItem_tacticId_fkey" FOREIGN KEY ("tacticId") REFERENCES "Tactic"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TacticItem" ADD CONSTRAINT "TacticItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Claim" ADD CONSTRAINT "Claim_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Claim" ADD CONSTRAINT "Claim_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Claim" ADD CONSTRAINT "Claim_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Settlement" ADD CONSTRAINT "Settlement_claimId_fkey" FOREIGN KEY ("claimId") REFERENCES "Claim"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaction" ADD CONSTRAINT "Transaction_fundId_fkey" FOREIGN KEY ("fundId") REFERENCES "Fund"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaction" ADD CONSTRAINT "Transaction_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaction" ADD CONSTRAINT "Transaction_claimId_fkey" FOREIGN KEY ("claimId") REFERENCES "Claim"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "File" ADD CONSTRAINT "File_uploadedById_fkey" FOREIGN KEY ("uploadedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "POA" ADD CONSTRAINT "POA_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES "File"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "POA" ADD CONSTRAINT "POA_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "POP" ADD CONSTRAINT "POP_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES "File"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "POP" ADD CONSTRAINT "POP_claimId_fkey" FOREIGN KEY ("claimId") REFERENCES "Claim"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApprovalRule" ADD CONSTRAINT "ApprovalRule_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuthorizedDistributionList" ADD CONSTRAINT "AuthorizedDistributionList_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuthorizedDistributionList" ADD CONSTRAINT "AuthorizedDistributionList_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuthorizedDistributionList" ADD CONSTRAINT "AuthorizedDistributionList_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ADLEntry" ADD CONSTRAINT "ADLEntry_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ADLEntry" ADD CONSTRAINT "ADLEntry_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ADLEntry" ADD CONSTRAINT "ADLEntry_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ADLEntry" ADD CONSTRAINT "ADLEntry_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PromotionTemplate" ADD CONSTRAINT "PromotionTemplate_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PromotionTemplate" ADD CONSTRAINT "PromotionTemplate_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ai_conversations" ADD CONSTRAINT "ai_conversations_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FiscalPeriod" ADD CONSTRAINT "FiscalPeriod_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FiscalPeriod" ADD CONSTRAINT "FiscalPeriod_closedById_fkey" FOREIGN KEY ("closedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_tacticId_fkey" FOREIGN KEY ("tacticId") REFERENCES "Tactic"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_fiscalPeriodId_fkey" FOREIGN KEY ("fiscalPeriodId") REFERENCES "FiscalPeriod"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_glJournalId_fkey" FOREIGN KEY ("glJournalId") REFERENCES "GLJournal"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_postedById_fkey" FOREIGN KEY ("postedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_reversedEntryId_fkey" FOREIGN KEY ("reversedEntryId") REFERENCES "AccrualEntry"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualEntry" ADD CONSTRAINT "AccrualEntry_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLJournal" ADD CONSTRAINT "GLJournal_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLJournal" ADD CONSTRAINT "GLJournal_fiscalPeriodId_fkey" FOREIGN KEY ("fiscalPeriodId") REFERENCES "FiscalPeriod"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLJournal" ADD CONSTRAINT "GLJournal_postedById_fkey" FOREIGN KEY ("postedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLJournal" ADD CONSTRAINT "GLJournal_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLJournalLine" ADD CONSTRAINT "GLJournalLine_journalId_fkey" FOREIGN KEY ("journalId") REFERENCES "GLJournal"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GLAccount" ADD CONSTRAINT "GLAccount_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AccrualConfig" ADD CONSTRAINT "AccrualConfig_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_matchedPromotionId_fkey" FOREIGN KEY ("matchedPromotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_matchedClaimId_fkey" FOREIGN KEY ("matchedClaimId") REFERENCES "Claim"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_matchedById_fkey" FOREIGN KEY ("matchedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_resolvedById_fkey" FOREIGN KEY ("resolvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_writeOffApprovedById_fkey" FOREIGN KEY ("writeOffApprovedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Deduction" ADD CONSTRAINT "Deduction_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDispute" ADD CONSTRAINT "DeductionDispute_deductionId_fkey" FOREIGN KEY ("deductionId") REFERENCES "Deduction"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDispute" ADD CONSTRAINT "DeductionDispute_resolvedById_fkey" FOREIGN KEY ("resolvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDispute" ADD CONSTRAINT "DeductionDispute_escalatedToId_fkey" FOREIGN KEY ("escalatedToId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDispute" ADD CONSTRAINT "DeductionDispute_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDocument" ADD CONSTRAINT "DeductionDocument_deductionId_fkey" FOREIGN KEY ("deductionId") REFERENCES "Deduction"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionDocument" ADD CONSTRAINT "DeductionDocument_uploadedById_fkey" FOREIGN KEY ("uploadedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DisputeDocument" ADD CONSTRAINT "DisputeDocument_disputeId_fkey" FOREIGN KEY ("disputeId") REFERENCES "DeductionDispute"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DisputeDocument" ADD CONSTRAINT "DisputeDocument_uploadedById_fkey" FOREIGN KEY ("uploadedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionComment" ADD CONSTRAINT "DeductionComment_deductionId_fkey" FOREIGN KEY ("deductionId") REFERENCES "Deduction"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionComment" ADD CONSTRAINT "DeductionComment_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionActivity" ADD CONSTRAINT "DeductionActivity_deductionId_fkey" FOREIGN KEY ("deductionId") REFERENCES "Deduction"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionActivity" ADD CONSTRAINT "DeductionActivity_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WriteOffRule" ADD CONSTRAINT "WriteOffRule_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WriteOffRule" ADD CONSTRAINT "WriteOffRule_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionImportBatch" ADD CONSTRAINT "DeductionImportBatch_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeductionImportBatch" ADD CONSTRAINT "DeductionImportBatch_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SSOConfig" ADD CONSTRAINT "SSOConfig_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MFAConfig" ADD CONSTRAINT "MFAConfig_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserMFA" ADD CONSTRAINT "UserMFA_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MFAChallenge" ADD CONSTRAINT "MFAChallenge_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SOXControl" ADD CONSTRAINT "SOXControl_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SOXViolation" ADD CONSTRAINT "SOXViolation_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SOXViolation" ADD CONSTRAINT "SOXViolation_controlId_fkey" FOREIGN KEY ("controlId") REFERENCES "SOXControl"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SOXViolation" ADD CONSTRAINT "SOXViolation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SOXViolation" ADD CONSTRAINT "SOXViolation_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ImmutableAuditLog" ADD CONSTRAINT "ImmutableAuditLog_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ImmutableAuditLog" ADD CONSTRAINT "ImmutableAuditLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserSession" ADD CONSTRAINT "UserSession_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserSession" ADD CONSTRAINT "UserSession_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ERPConnection" ADD CONSTRAINT "ERPConnection_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ERPConnection" ADD CONSTRAINT "ERPConnection_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ERPFieldMapping" ADD CONSTRAINT "ERPFieldMapping_connectionId_fkey" FOREIGN KEY ("connectionId") REFERENCES "ERPConnection"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SyncConfig" ADD CONSTRAINT "SyncConfig_connectionId_fkey" FOREIGN KEY ("connectionId") REFERENCES "ERPConnection"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SyncJob" ADD CONSTRAINT "SyncJob_connectionId_fkey" FOREIGN KEY ("connectionId") REFERENCES "ERPConnection"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SyncJob" ADD CONSTRAINT "SyncJob_configId_fkey" FOREIGN KEY ("configId") REFERENCES "SyncConfig"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SyncJobLog" ADD CONSTRAINT "SyncJobLog_jobId_fkey" FOREIGN KEY ("jobId") REFERENCES "SyncJob"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "APIKey" ADD CONSTRAINT "APIKey_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "APIKey" ADD CONSTRAINT "APIKey_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "APIKey" ADD CONSTRAINT "APIKey_revokedById_fkey" FOREIGN KEY ("revokedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "APIRequestLog" ADD CONSTRAINT "APIRequestLog_apiKeyId_fkey" FOREIGN KEY ("apiKeyId") REFERENCES "APIKey"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WebhookSubscription" ADD CONSTRAINT "WebhookSubscription_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WebhookSubscription" ADD CONSTRAINT "WebhookSubscription_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WebhookDelivery" ADD CONSTRAINT "WebhookDelivery_subscriptionId_fkey" FOREIGN KEY ("subscriptionId") REFERENCES "WebhookSubscription"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Dashboard" ADD CONSTRAINT "Dashboard_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Dashboard" ADD CONSTRAINT "Dashboard_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DashboardWidget" ADD CONSTRAINT "DashboardWidget_dashboardId_fkey" FOREIGN KEY ("dashboardId") REFERENCES "Dashboard"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReportDefinition" ADD CONSTRAINT "ReportDefinition_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReportDefinition" ADD CONSTRAINT "ReportDefinition_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReportSchedule" ADD CONSTRAINT "ReportSchedule_reportId_fkey" FOREIGN KEY ("reportId") REFERENCES "ReportDefinition"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReportSchedule" ADD CONSTRAINT "ReportSchedule_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReportExecution" ADD CONSTRAINT "ReportExecution_reportId_fkey" FOREIGN KEY ("reportId") REFERENCES "ReportDefinition"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Notification" ADD CONSTRAINT "Notification_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Notification" ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NotificationPreference" ADD CONSTRAINT "NotificationPreference_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PushToken" ADD CONSTRAINT "PushToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AlertRule" ADD CONSTRAINT "AlertRule_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AlertRule" ADD CONSTRAINT "AlertRule_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TriggeredAlert" ADD CONSTRAINT "TriggeredAlert_ruleId_fkey" FOREIGN KEY ("ruleId") REFERENCES "AlertRule"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TriggeredAlert" ADD CONSTRAINT "TriggeredAlert_acknowledgedById_fkey" FOREIGN KEY ("acknowledgedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Insight" ADD CONSTRAINT "Insight_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ForecastModel" ADD CONSTRAINT "ForecastModel_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Forecast" ADD CONSTRAINT "Forecast_modelId_fkey" FOREIGN KEY ("modelId") REFERENCES "ForecastModel"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OfflineSyncQueue" ADD CONSTRAINT "OfflineSyncQueue_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserDevice" ADD CONSTRAINT "UserDevice_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PromotionClash" ADD CONSTRAINT "PromotionClash_promotionAId_fkey" FOREIGN KEY ("promotionAId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PromotionClash" ADD CONSTRAINT "PromotionClash_promotionBId_fkey" FOREIGN KEY ("promotionBId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PromotionClash" ADD CONSTRAINT "PromotionClash_resolvedById_fkey" FOREIGN KEY ("resolvedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ClashRule" ADD CONSTRAINT "ClashRule_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_lockedById_fkey" FOREIGN KEY ("lockedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "baselines" ADD CONSTRAINT "baselines_updatedById_fkey" FOREIGN KEY ("updatedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ChequebookEntry" ADD CONSTRAINT "ChequebookEntry_payeeId_fkey" FOREIGN KEY ("payeeId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ChequebookEntry" ADD CONSTRAINT "ChequebookEntry_claimId_fkey" FOREIGN KEY ("claimId") REFERENCES "Claim"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TemplateVersion" ADD CONSTRAINT "TemplateVersion_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES "PromotionTemplate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Scenario" ADD CONSTRAINT "Scenario_baselineId_fkey" FOREIGN KEY ("baselineId") REFERENCES "baselines"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Scenario" ADD CONSTRAINT "Scenario_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ScenarioVersion" ADD CONSTRAINT "ScenarioVersion_scenarioId_fkey" FOREIGN KEY ("scenarioId") REFERENCES "Scenario"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeliveryOrder" ADD CONSTRAINT "DeliveryOrder_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeliveryOrder" ADD CONSTRAINT "DeliveryOrder_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeliveryLine" ADD CONSTRAINT "DeliveryLine_deliveryOrderId_fkey" FOREIGN KEY ("deliveryOrderId") REFERENCES "DeliveryOrder"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DeliveryLine" ADD CONSTRAINT "DeliveryLine_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SellTracking" ADD CONSTRAINT "SellTracking_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SellTracking" ADD CONSTRAINT "SellTracking_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InventorySnapshot" ADD CONSTRAINT "InventorySnapshot_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InventorySnapshot" ADD CONSTRAINT "InventorySnapshot_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AIInsight" ADD CONSTRAINT "AIInsight_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VoiceCommand" ADD CONSTRAINT "VoiceCommand_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GeographicUnit" ADD CONSTRAINT "GeographicUnit_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "GeographicUnit"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Budget" ADD CONSTRAINT "Budget_previousPeriodId_fkey" FOREIGN KEY ("previousPeriodId") REFERENCES "Budget"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Budget" ADD CONSTRAINT "Budget_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BudgetAllocation" ADD CONSTRAINT "BudgetAllocation_budgetId_fkey" FOREIGN KEY ("budgetId") REFERENCES "Budget"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BudgetAllocation" ADD CONSTRAINT "BudgetAllocation_geographicUnitId_fkey" FOREIGN KEY ("geographicUnitId") REFERENCES "GeographicUnit"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BudgetAllocation" ADD CONSTRAINT "BudgetAllocation_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "BudgetAllocation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BudgetApproval" ADD CONSTRAINT "BudgetApproval_budgetId_fkey" FOREIGN KEY ("budgetId") REFERENCES "Budget"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FundActivity" ADD CONSTRAINT "FundActivity_budgetId_fkey" FOREIGN KEY ("budgetId") REFERENCES "Budget"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FundActivity" ADD CONSTRAINT "FundActivity_budgetAllocationId_fkey" FOREIGN KEY ("budgetAllocationId") REFERENCES "BudgetAllocation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TargetAllocation" ADD CONSTRAINT "TargetAllocation_targetId_fkey" FOREIGN KEY ("targetId") REFERENCES "Target"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TargetAllocation" ADD CONSTRAINT "TargetAllocation_geographicUnitId_fkey" FOREIGN KEY ("geographicUnitId") REFERENCES "GeographicUnit"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TargetAllocation" ADD CONSTRAINT "TargetAllocation_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "TargetAllocation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_in" ADD CONSTRAINT "sell_in_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_in" ADD CONSTRAINT "sell_in_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_in" ADD CONSTRAINT "sell_in_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_out" ADD CONSTRAINT "sell_out_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_out" ADD CONSTRAINT "sell_out_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sell_out" ADD CONSTRAINT "sell_out_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "customer_inventory" ADD CONSTRAINT "customer_inventory_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "customer_inventory" ADD CONSTRAINT "customer_inventory_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "delivery_profiles" ADD CONSTRAINT "delivery_profiles_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "delivery_schedules" ADD CONSTRAINT "delivery_schedules_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES "delivery_profiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "promotion_deliveries" ADD CONSTRAINT "promotion_deliveries_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "promotion_deliveries" ADD CONSTRAINT "promotion_deliveries_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES "delivery_profiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "volume_contracts" ADD CONSTRAINT "volume_contracts_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "volume_contract_milestones" ADD CONSTRAINT "volume_contract_milestones_contractId_fkey" FOREIGN KEY ("contractId") REFERENCES "volume_contracts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "volume_contract_progress" ADD CONSTRAINT "volume_contract_progress_contractId_fkey" FOREIGN KEY ("contractId") REFERENCES "volume_contracts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "promo_suggestions" ADD CONSTRAINT "promo_suggestions_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "claim_ai_matches" ADD CONSTRAINT "claim_ai_matches_claimId_fkey" FOREIGN KEY ("claimId") REFERENCES "Claim"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "post_promotion_analyses" ADD CONSTRAINT "post_promotion_analyses_promotionId_fkey" FOREIGN KEY ("promotionId") REFERENCES "Promotion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pepsi_stores" ADD CONSTRAINT "pepsi_stores_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
