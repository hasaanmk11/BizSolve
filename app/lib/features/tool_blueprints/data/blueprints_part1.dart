import '../../../shared/models/enums.dart';
import '../../../shared/models/tool_blueprint.dart';

final List<ToolBlueprint> blueprintsPart1 = const [
  ToolBlueprint(
    id: 'bp-ai-recruitment',
    title: 'AI Recruitment & Credential Verification Assistant',
    subtitle:
        'Structured candidate screening, license verification, and audit-ready shortlisting with recruiter-in-the-loop oversight.',
    category: 'Talent & Compliance',
    statusLabel: 'Conceptual Proposal',
    complexity: ComplexityLevel.medium,
    targetIndustries: [
      'Healthcare & Clinics',
      'Manufacturing',
      'Construction & Contracting',
      'Logistics & Supply Chain',
      'Education & Training',
      'Hospitality & Travel',
    ],
    targetDepartments: [DepartmentType.hr, DepartmentType.operations],
    productOverview:
        'A conceptual talent operations platform designed to reduce manual resume triage and credential-checking bottlenecks across high-volume and compliance-sensitive hiring teams. The system ingests applications and supporting certificates from existing ATS or email channels, extracts structured attributes against role-specific rubrics, cross-checks mandatory licenses or certifications against approved verification sources, and presents evidence-linked candidate packets to recruiters for final disposition.',
    targetAudience: [
      'Talent acquisition managers handling high-volume or multi-site hiring',
      'HR compliance specialists responsible for licenses, certifications, and renewals',
      'Operations supervisors hiring shift-based or field-certified personnel',
      'Department heads seeking consistent, defensible shortlisting criteria',
    ],
    userRoles: [
      {
        'role': 'Recruiter / Sourcer',
        'permissions':
            'Configure role rubrics, review ranked candidate packets, inspect extraction citations, override flags with rationale, and advance candidates to interview stages.',
      },
      {
        'role': 'Credential Compliance Officer',
        'permissions':
            'Approve verification checklists, adjudicate mismatched or expired license alerts, manage primary-source verification logs, and trigger renewal reminders.',
      },
      {
        'role': 'Hiring Manager',
        'permissions':
            'Read-only access to shortlisted candidate summaries, rubric scores, and interview feedback forms for assigned requisitions only.',
      },
      {
        'role': 'HR System Administrator',
        'permissions':
            'Manage RBAC policies, ATS/HRIS connector credentials, data retention schedules, bias-audit exports, and prompt/rubric versioning.',
      },
    ],
    functionalRequirements: [
      'Multi-channel ingestion of resumes, application forms, and credential PDFs/images (licenses, safety cards, degrees, work permits) via ATS webhooks, email dropboxes, or portal upload.',
      'OCR and structured parsing pipeline converting unstructured documents into normalized candidate profiles with field-level confidence scores and source-span citations.',
      'Role-specific rubric builder allowing hiring teams to separate mandatory knockout criteria (e.g., active license, shift eligibility) from weighted preference signals.',
      'Automated credential verification orchestrator querying approved registries or background-check vendors and flagging expirations, name mismatches, or unverifiable documents.',
      'Evidence-linked candidate briefing cards that explain every criterion match or gap directly against source text without generating opaque reject decisions.',
      'Human-in-the-loop review queue routing low-confidence extractions, ambiguous credentials, and potential disqualifications to recruiters before any status change.',
      'Adverse-impact and decision-audit logging capturing rubric versions, model versions, reviewer overrides, and timestamps for regulatory defensibility.',
      'Post-hire credential monitoring scheduler that notifies HR and operations leads ahead of license or certification expiry dates.',
    ],
    systemWorkflow: [
      'Ingestion: Application packets and supporting credential attachments arrive from ATS webhooks, career portals, or dedicated intake mailboxes and are stored in encrypted object storage with checksums.',
      'Document Classification & OCR: A document pipeline identifies file types (resume, license, certification, ID), performs layout-aware OCR on scanned uploads, and sanitizes text for downstream parsing.',
      'Structured Extraction: An LLM extraction service maps raw text into versioned JSON schemas for skills, tenure, qualifications, issuing bodies, and expiry dates while retaining page/line anchors.',
      'Rubric Evaluation & Verification: Deterministic rules validate hard requirements (e.g., expiration date vs. start date) and dispatch credential checks to proposed external registry or vendor APIs.',
      'Confidence Routing & Bias Guardrails: Items with low OCR/extraction confidence, conflicting data, or hard-knockout flags are queued for mandatory human review; protected attributes are stripped prior to scoring.',
      'Recruiter Adjudication: Recruiters review side-by-side source snippets and verification evidence, approve/override recommendations with mandatory reason codes, and trigger interview scheduling.',
      'Writeback & Lifecycle Tracking: Approved status updates and structured notes sync back to the ATS/HRIS, while active credentials enroll in scheduled expiration-monitoring workflows.',
    ],
    dataRequirements: [
      'Candidate & Application Entities: candidate_id (pseudonymized internal key), requisition_id, normalized skills/experience history, source channel, consent timestamp, and application status history.',
      'Credential & Verification Entities: document_type, issuing_authority, license_number (encrypted/tokenized), issue_date, expiry_date, verification_status, external_check_ref, and raw artifact URI.',
      'Rubric & Evaluation Entities: rubric_version_id, mandatory_rules, weighted_criteria, criterion_score, evidence_span_refs, confidence_score, and reviewer_override_reason.',
      'Audit & Fairness Log Schema: append-only event log capturing input hashes, model/prompt version, rule outcomes, human actor ID, and timestamp without storing unnecessary sensitive attributes.',
      'Retention & Deletion Policy: configurable per-jurisdiction TTL for rejected candidate artifacts, automated purge workflows honoring erasure requests, and longer archival only for verified compliance logs.',
    ],
    apiIntegrations: [
      'Proposed integration: Enterprise ATS platforms (e.g., Greenhouse, Lever, Workday Recruiting, or BambooHR) for requisition sync, candidate ingestion, and stage writeback.',
      'Proposed integration: Background check and primary-source verification vendors (e.g., Checkr, Sterling, or regional licensing board registries) via asynchronous webhook callbacks.',
      'Proposed integration: Email and calendar providers (Microsoft Graph / Google Workspace) for intake mailboxes, recruiter alerts, and interview slot coordination.',
      'Proposed integration: HRIS employee record systems for seamless handoff of verified credentials upon offer acceptance and ongoing renewal tracking.',
      'Proposed integration: Enterprise identity provider (OIDC / SAML 2.0) for SSO, SCIM provisioning, and department-scoped access control.',
    ],
    aiModelRequirements: [
      'Layout-aware OCR and document classification model for handling skewed mobile photos, stamped certificates, multi-page PDFs, and multilingual resumes.',
      'Instruction-tuned LLM with constrained JSON schema decoding for attribute extraction, strict source-span grounding, and non-speculative summarization.',
      'Deterministic rules engine separated from LLM scoring so mandatory eligibility checks (license validity, date math) remain reproducible and auditable.',
      'PII/protected-attribute redaction step prior to rubric matching to mitigate proxy bias during candidate comparison.',
      'Offline evaluation suite built from anonymized historical requisitions measuring field-level extraction accuracy, citation faithfulness, false-negative rates on qualified candidates, and subgroup parity diagnostics.',
      'Human-in-the-loop guardrails ensuring the system never autonomously rejects a candidate; recruiters confirm all adverse dispositions and provide feedback that informs rubric refinement.',
    ],
    securityConsiderations: [
      'Role-based and requisition-scoped access control (RBAC/ABAC) ensuring hiring managers only view assigned candidates and never raw identity documents.',
      'AES-256 encryption at rest (with field-level encryption for license/ID numbers) and TLS 1.3 in transit across all ingestion and connector boundaries.',
      'Tenant-isolated data partitions and per-tenant encryption keys so candidate data and custom rubrics cannot bleed across organizations or subsidiaries.',
      'PII minimization and automatic redaction of non-job-relevant personal details before sending text to external inference endpoints; preference for zero-data-retention API tiers or VPC-hosted models.',
      'Immutable audit trails covering every credential lookup, document download, rubric edit, and override action to support labor and privacy audits (e.g., GDPR, local employment laws).',
      'Upload hardening with malware scanning, MIME-type verification, file-size caps, and prompt-injection defenses treating resume text strictly as untrusted data.',
    ],
    architectureSummary:
        'An event-driven modular architecture separates untrusted document ingestion from deterministic compliance rules and LLM-assisted extraction. Asynchronous workers process uploads and external registry callbacks without blocking recruiter workflows, while an append-only audit store records every model version, verification result, and human adjudication.',
    architectureLayers: [
      BlueprintArchitectureLayer(
        layerName: 'Channels & Ingestion',
        subtitle: 'Secure intake from existing hiring systems',
        components: [
          'ATS Webhook Adapter',
          'Email Intake Dropbox',
          'Candidate Upload Portal',
          'Malware & File Validator',
        ],
        accentHex: 0xFF818CF8,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Orchestration & AI Layer',
        subtitle: 'Document parsing, grounding & redaction',
        components: [
          'Layout-Aware OCR Service',
          'PII Redaction Pipeline',
          'Schema-Constrained LLM Extractor',
          'Evaluation & Prompt Registry',
        ],
        accentHex: 0xFFA78BFA,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Core Services & Rules Engine',
        subtitle: 'Deterministic checks & connector workflows',
        components: [
          'Rubric Evaluation Engine',
          'Credential Verification Orchestrator',
          'Renewal Alert Scheduler',
          'Human Review Router',
        ],
        accentHex: 0xFF6366F1,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Data & Audit Store',
        subtitle: 'Isolated storage & immutable compliance logs',
        components: [
          'PostgreSQL (Normalized Profiles)',
          'Encrypted Object Storage (Docs)',
          'Append-Only Audit Ledger',
          'Retention Purge Worker',
        ],
        accentHex: 0xFF10B981,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Presentation & Human-in-the-Loop UI',
        subtitle: 'Evidence-first workspace for hiring teams',
        components: [
          'Recruiter Review Queue',
          'Side-by-Side Source Viewer',
          'Compliance Exception Console',
          'Bias & Audit Export Dashboard',
        ],
        accentHex: 0xFF06B6D4,
      ),
    ],
    techStack: {
      'Frontend': [
        'Flutter Web / React (Recruiter & Compliance Console)',
        'Role-scoped document viewer with highlighted source spans',
        'Design system supporting accessible review queues',
      ],
      'Backend': [
        'Python (FastAPI) or TypeScript (Node.js) modular API services',
        'Temporal / Celery-style durable workflow engine for async checks',
        'Webhook signature verification and idempotency middleware',
      ],
      'AI / ML': [
        'Enterprise OCR (e.g., Document AI / Azure AI Document Intelligence / Tesseract fallback)',
        'Hosted or VPC-deployed instruction LLM with strict JSON schema output',
        'PII NER scrubber and offline evaluation harness',
      ],
      'Data & Storage': [
        'PostgreSQL with Row-Level Security (RLS) for tenant isolation',
        'S3-compatible encrypted object store with lifecycle TTL policies',
        'Redis queue/cache for rate-limited external registry polling',
      ],
      'Infra & Observability': [
        'Dockerized services deployed on managed cloud Kubernetes or Cloud Run',
        'OpenTelemetry tracing, Prometheus/Grafana metrics, structured audit logs',
        'Secrets Manager + KMS envelope encryption with CI/CD policy gates',
      ],
    },
    roadmap: [
      BlueprintRoadmapPhase(
        phase: 'Phase 1',
        title: 'Discovery & Validation',
        duration: 'Weeks 1–3',
        deliverables: [
          'Shadow recruiters and compliance officers across sample requisitions to map bottlenecks and edge cases.',
          'Inventory ATS systems, mandatory license registries, and regional privacy/employment-law constraints.',
          'Curate a redacted golden dataset of resumes and credentials to define offline evaluation criteria.',
          'Sign off on human-in-the-loop review policies and rubric governance.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 2',
        title: 'MVP Pilot',
        duration: 'Weeks 4–8',
        deliverables: [
          'Stand up document ingestion, OCR, structured extraction, and side-by-side citation viewer for a single high-volume role family.',
          'Integrate read-only ATS sync and manual/semi-automated credential checklist tracking.',
          'Run shadow-mode comparison alongside existing manual screening to measure agreement and error modes.',
          'Collect structured recruiter feedback on override reasons and UI friction.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 3',
        title: 'Hardening & Scale',
        duration: 'Weeks 9–14',
        deliverables: [
          'Connect proposed primary-source verification vendor webhooks and bidirectional ATS stage writeback.',
          'Implement automated PII redaction, retention purge jobs, SSO/SCIM, and full adverse-impact audit exports.',
          'Harden prompt-injection defenses, retry/dead-letter handling, and observability alerting.',
          'Conduct security review, penetration testing, and legal/compliance sign-off.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 4',
        title: 'Rollout',
        duration: 'Weeks 15–18',
        deliverables: [
          'Expand across additional departments, locations, and credential types in staged waves.',
          'Deliver role-based onboarding and adjudication playbooks for recruiters and hiring managers.',
          'Establish quarterly bias-audit cadences, rubric drift reviews, and ongoing model evaluation monitoring.',
        ],
      ),
    ],
    successMetricsToValidate: [
      'Hypothesis: Compare baseline vs. pilot recruiter time spent manually reading resumes and transcribing credential fields per requisition.',
      'Hypothesis: Measure document-extraction precision and recall on a redacted golden set, especially for expiration dates and license IDs.',
      'Hypothesis: Track percentage of applications flagged for manual escalation due to missing, expired, or unreadable credentials vs. current downstream catch rate.',
      'Hypothesis: Evaluate recruiter override rate and agreement with rubric-generated evidence summaries to gauge trust and rubric calibration.',
      'Hypothesis: Monitor candidate progression parity across cohorts to validate whether structured rubrics support fairer shortlisting decisions.',
      'Hypothesis: Measure elapsed time from application receipt to verified-packet readiness for hiring manager review.',
    ],
    accentHex: 0xFFA78BFA,
    relatedProblemIds: [],
  ),
  ToolBlueprint(
    id: 'bp-invoice-processing',
    title: 'Intelligent Invoice & Reconciliation Engine',
    subtitle:
        'Automated multi-format invoice capture, 3-way PO/receipt matching, exception routing, and ERP-ready posting.',
    category: 'Finance & AP Controls',
    statusLabel: 'Conceptual Proposal',
    complexity: ComplexityLevel.medium,
    targetIndustries: [
      'Manufacturing',
      'Retail & E-Commerce',
      'Logistics & Supply Chain',
      'Construction & Contracting',
      'Hospitality & Travel',
      'Healthcare & Clinics',
    ],
    targetDepartments: [DepartmentType.finance, DepartmentType.operations],
    productOverview:
        'A conceptual accounts payable and reconciliation platform built to eliminate manual data entry, delayed month-end closes, and missed discrepancy checks across supplier invoices. It ingests PDFs, EDI feeds, and scanned bills from shared inboxes or vendor portals, extracts header and line-item structures, performs deterministic 2-way or 3-way matching against purchase orders and goods-receipt records, and routes only validated exceptions to AP clerks or approvers before posting approved entries to the ERP.',
    targetAudience: [
      'Accounts payable clerks processing high volumes of varied supplier formats',
      'Financial controllers seeking stronger pre-payment controls and close readiness',
      'Procurement and warehouse managers resolving quantity or price variances',
      'CFOs and FP&A teams requiring real-time accrual visibility',
    ],
    userRoles: [
      {
        'role': 'AP Specialist',
        'permissions':
            'Review extracted invoice lines, resolve OCR ambiguities, inspect duplicate warnings, submit matched vouchers, and request vendor clarifications.',
      },
      {
        'role': 'Department Approver / Cost Owner',
        'permissions':
            'Approve or reject non-PO invoices and tolerance exceptions within delegated spend thresholds for assigned cost centers.',
      },
      {
        'role': 'Controller / Finance Lead',
        'permissions':
            'Configure matching tolerances, GL coding policies, segregation-of-duties rules, audit exports, and ERP batch posting controls.',
      },
      {
        'role': 'System Administrator',
        'permissions':
            'Manage ERP/bank connectors, vendor master sync, webhook secrets, RBAC assignments, and archival retention settings.',
      },
    ],
    functionalRequirements: [
      'Omnichannel invoice ingestion supporting email attachments, SFTP/EDI drops, vendor portal uploads, and mobile scan captures with automatic document splitting.',
      'Header and multi-page line-item extraction (vendor tax ID, invoice number, PO ref, currency, SKU/description, quantity, unit price, tax breakdown, bank details) with bounding-box citations.',
      'Duplicate and fraud-signal detection comparing normalized invoice keys, fuzzy line-item fingerprints, amount anomalies, and unexpected vendor bank-account changes.',
      'Configurable deterministic 2-way (PO vs. Invoice) and 3-way (PO vs. Goods Receipt vs. Invoice) matching engine with percentage and absolute tolerance thresholds.',
      'AI-assisted GL account, cost-center, and tax-code suggestion grounded in historical approved postings and vendor defaults, always subject to rule validation.',
      'Exception-management workflow routing price variances, missing receipts, or tax mismatches to the exact owner with side-by-side PO/receipt/invoice diffs.',
      'Approval matrix enforcing segregation of duties (requester cannot approve own invoice) and tiered delegation limits prior to ERP voucher export.',
      'Period-end accrual snapshot report surfacing received-not-invoiced and pending-exception liabilities for finance close teams.',
    ],
    systemWorkflow: [
      'Intake & Deduplication: Invoices arrive via monitored AP mailboxes, portal uploads, or EDI adapters; file hashes and metadata checks flag exact re-submissions immediately.',
      'Preprocessing & Extraction: Documents undergo deskewing, table/OCR extraction, and schema-constrained LLM parsing to capture headers, line items, taxes, and payment terms with confidence metadata.',
      'Vendor Master & Risk Check: Extracted tax IDs, vendor names, and remittance details are matched against the ERP vendor master; unverified bank changes trigger a mandatory hold.',
      'Deterministic Matching: Rules engine fetches linked Purchase Orders and Goods Receipt Notes (GRNs) and checks quantities, unit prices, freight, taxes, and currency conversions against tolerance bands.',
      'GL Coding Suggestion: For non-PO or unmapped lines, a classification model proposes GL accounts, cost centers, and tax codes backed by historical examples and policy rules.',
      'Exception Resolution & Approval: Clean invoices inside auto-post thresholds follow configured approval policies; discrepancies route to AP clerks or buyers with diff highlights and one-click clarification templates.',
      'ERP Posting & Reconciliation Audit: Approved vouchers post idempotently to the ERP ledger with attached source PDFs, audit trails, and downstream payment-status reconciliation.',
    ],
    dataRequirements: [
      'Invoice Header & Line Entities: invoice_id, vendor_id, invoice_number, invoice_date, due_date, currency, subtotal/tax/total, po_refs, line_items array, source_bbox_refs, and extraction_confidence.',
      'Reference Entities (Synced): vendor_master (tax ID, approved bank hash, payment terms), purchase_orders, po_line_items, goods_receipt_notes, chart_of_accounts, and cost_centers.',
      'Matching & Exception Records: match_type (2-way/3-way/non-PO), variance_type, variance_amount, tolerance_rule_id, resolution_action, and assigned_owner.',
      'Control & Approval Ledger: append-only log of GL edits, bank-change holds, approver signatures, delegated authority checks, and ERP posting payload/response IDs.',
      'Retention Policy: immutable archival aligned with statutory tax and financial audit retention requirements (configurable per entity/country, e.g., multi-year WORM-capable storage).',
    ],
    apiIntegrations: [
      'Proposed integration: ERP and accounting systems (e.g., SAP S/4HANA, Oracle NetSuite, Microsoft Dynamics 365, QuickBooks Online, or Xero) for vendor master, PO/GRN sync, and voucher posting.',
      'Proposed integration: Procurement / e-invoicing networks (e.g., Coupa, Ariba, Peppol-compatible gateways) for structured XML/EDI invoice retrieval.',
      'Proposed integration: Corporate email gateways (Microsoft Graph / Gmail API) for dedicated AP intake folders and threaded vendor query replies.',
      'Proposed integration: Treasury or banking feed APIs for remittance verification and automated payment-status matching.',
      'Proposed integration: Enterprise SSO (SAML 2.0 / OIDC) and Slack/Teams notification webhooks for mobile-friendly approval nudges.',
    ],
    aiModelRequirements: [
      'Table-aware OCR specialized for multi-page invoices, nested tax schedules, merged cells, and low-quality scans across diverse vendor templates.',
      'Constrained LLM/VLM extraction pipeline enforcing strict numeric schemas, arithmetic sanity checks (line sums vs. subtotal + tax = total), and character-level source grounding.',
      'Hybrid GL coding model combining deterministic vendor-rule overrides with embedding retrieval over historical approved vouchers and calibrated confidence outputs.',
      'Anomaly scoring layer surfacing unusual invoice cadence, rounded-amount patterns, split-invoice threshold evasion, and mismatched banking coordinates.',
      'Evaluation benchmark spanning diverse supplier layouts, credit memos, partial deliveries, and foreign-currency invoices to track exact-match field accuracy and arithmetic consistency.',
      'Strict control guardrail: arithmetic validation and ERP posting checks are deterministic code—never delegated to probabilistic LLM reasoning.',
    ],
    securityConsiderations: [
      'Strict segregation of duties (SoD) and least-privilege RBAC preventing the same identity from onboarding a vendor, editing bank details, and approving payouts.',
      'Encryption at rest (AES-256) and in transit (TLS 1.3), with bank account numbers masked in UI views and verified via out-of-band confirmation workflows.',
      'Single-tenant or logically isolated multi-tenant schemas with entity-level authorization across subsidiaries and legal entities.',
      'Tamper-evident audit logs recording document checksums, extraction outputs, manual edits, approval timestamps, and ERP sync receipts for SOX-style internal controls.',
      'Data minimization ensuring vendor invoices processed through external model endpoints comply with enterprise zero-retention terms or stay inside regional VPC boundaries.',
      'Hardened intake pipeline with attachment sandboxing, executable blocking, and vendor email SPF/DKIM/DMARC verification metadata surfaced to reviewers.',
    ],
    architectureSummary:
        'A finance-grade dual-path architecture separates probabilistic document understanding from deterministic financial math and ERP ledger mutations. Extracted candidates must pass arithmetic reconciliation, vendor-master checks, and explicit approval state machines before idempotent connectors commit entries to downstream accounting systems.',
    architectureLayers: [
      BlueprintArchitectureLayer(
        layerName: 'Channels & Ingestion',
        subtitle: 'Multi-format bill capture & authenticity checks',
        components: [
          'AP Mailbox Listener',
          'EDI / XML Parser',
          'Vendor Upload Portal',
          'Email Auth & Virus Scanner',
        ],
        accentHex: 0xFF34D399,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Orchestration & AI Layer',
        subtitle: 'Table OCR, structured extraction & GL proposals',
        components: [
          'Document Splitter & Deskew',
          'Table-Aware OCR / VLM',
          'Line-Item Normalizer',
          'RAG GL-Coding Recommender',
        ],
        accentHex: 0xFF10B981,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Core Services & Rules Engine',
        subtitle: 'Deterministic matching & internal controls',
        components: [
          'Arithmetic & Tax Validator',
          '2/3-Way Match Engine',
          'Duplicate & Bank-Risk Detector',
          'SoD Approval State Machine',
        ],
        accentHex: 0xFF059669,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Data & Audit Store',
        subtitle: 'Reconciliation ledger & immutable archive',
        components: [
          'PostgreSQL (Vouchers & PO Sync)',
          'Vector Index (GL History)',
          'WORM-Capable Document Archive',
          'Outbox Event Log for ERP Sync',
        ],
        accentHex: 0xFF6366F1,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Presentation & Human-in-the-Loop UI',
        subtitle: 'Exception triage & finance oversight',
        components: [
          'Side-by-Side Bounding Box Editor',
          'PO / GRN Variance Diff View',
          'Approver Action Queue',
          'Close & Accrual Visibility Board',
        ],
        accentHex: 0xFF06B6D4,
      ),
    ],
    techStack: {
      'Frontend': [
        'Flutter Web / React with keyboard-first AP verification shortcuts',
        'PDF bounding-box canvas synchronized with editable line-item grid',
        'Mobile-responsive exception approval cards',
      ],
      'Backend': [
        'Python (FastAPI) or Go/TypeScript financial workflow services',
        'Transactional outbox pattern with durable retry queue (Temporal / SQS)',
        'Decimal-safe arithmetic library (zero floating-point math)',
      ],
      'AI / ML': [
        'Invoice-capable OCR / Document Understanding API + fallback VLM',
        'Embedding retrieval over historical approved GL coding tuples',
        'Isolation/statistical rules for duplicate and anomaly screening',
      ],
      'Data & Storage': [
        'PostgreSQL with strict foreign keys, RLS, and pgvector for coding similarity',
        'Immutable/versioned S3-compatible object storage for tax archives',
        'Redis for idempotency keys and vendor-master lookup caching',
      ],
      'Infra & Observability': [
        'Containerized microservices with regional data-residency deployment',
        'OpenTelemetry distributed tracing from email arrival to ERP voucher ID',
        'Alerting on ERP connector failures, dead-letter queues, and drift spikes',
      ],
    },
    roadmap: [
      BlueprintRoadmapPhase(
        phase: 'Phase 1',
        title: 'Discovery & Validation',
        duration: 'Weeks 1–3',
        deliverables: [
          'Analyze sample invoices across top vendors, credit memos, and recurring exception categories.',
          'Document ERP schemas, PO/GRN data quality gaps, tax rules, and approval delegation matrices.',
          'Establish golden benchmark dataset and controller-approved matching tolerances.',
          'Verify statutory archival and vendor-verification control requirements.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 2',
        title: 'MVP Pilot',
        duration: 'Weeks 4–9',
        deliverables: [
          'Deploy intake mailbox, extraction UI, duplicate detection, and 2/3-way matching for a pilot business unit or subset of suppliers.',
          'Run parallel validation against manual AP entry before enabling automated ERP draft voucher creation.',
          'Track exception categories and tune vendor-specific parsing edge cases.',
          'Validate SoD approval workflows with department cost owners.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 3',
        title: 'Hardening & Scale',
        duration: 'Weeks 10–15',
        deliverables: [
          'Activate bidirectional ERP posting via transactional outbox with automated reconciliation checks.',
          'Add RAG-based GL coding suggestions, bank-change holds, and accrual reporting views.',
          'Complete security audit, disaster-recovery testing, and controller internal-control sign-off.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 4',
        title: 'Rollout',
        duration: 'Weeks 16–20',
        deliverables: [
          'Onboard remaining legal entities, currencies, EDI channels, and cost centers.',
          'Train AP teams and approvers on exception triage and vendor self-service policies.',
          'Institute ongoing monitoring for extraction accuracy drift, new vendor formats, and close timelines.',
        ],
      ),
    ],
    successMetricsToValidate: [
      'Hypothesis: Compare baseline vs. pilot manual effort per invoice from receipt to ERP-ready voucher status.',
      'Hypothesis: Measure header and line-item exact-match extraction accuracy (including tax totals and PO references) across unseen vendor templates.',
      'Hypothesis: Track proportion of clean invoices requiring zero manual field edits vs. those routed to exception queues.',
      'Hypothesis: Evaluate duplicate-invoice and discrepancy catch rates prior to payment run vs. historical post-payment adjustments.',
      'Hypothesis: Assess elapsed approval cycle time and percentage of invoices closed before period-end cutoff.',
      'Hypothesis: Validate GL-coding suggestion acceptance rate by AP reviewers without manual reclassification.',
    ],
    accentHex: 0xFF10B981,
    relatedProblemIds: [],
  ),
  ToolBlueprint(
    id: 'bp-customer-support',
    title: 'AI Omnichannel Support & Triage Assistant',
    subtitle:
        'Unified ticket triage, grounded knowledge-base drafting, SLA-aware routing, and agent-approved resolution workflows.',
    category: 'Customer Experience & Support',
    statusLabel: 'Conceptual Proposal',
    complexity: ComplexityLevel.medium,
    targetIndustries: [
      'Retail & E-Commerce',
      'Healthcare & Clinics',
      'Hospitality & Travel',
      'Real Estate & Property',
      'Logistics & Supply Chain',
      'Education & Training',
    ],
    targetDepartments: [DepartmentType.operations, DepartmentType.sales],
    productOverview:
        'A conceptual support operations platform designed to help customer service teams manage fragmented inquiries across email, chat, messaging apps, and web portals. Incoming messages are normalized, classified by intent, urgency, and sentiment, enriched with customer and policy context, and paired with citation-grounded draft replies. Routine informational queries can follow guarded self-service paths when confidence is high, while sensitive, billing, or escalated cases route directly to specialized agents with concise handoff briefs.',
    targetAudience: [
      'Customer support leads balancing ticket backlogs and SLA commitments',
      'Frontline agents handling repetitive status, policy, and troubleshooting inquiries',
      'Operations managers coordinating escalations across fulfillment, billing, or clinic desks',
      'Knowledge managers keeping SOPs, FAQs, and policy articles current',
    ],
    userRoles: [
      {
        'role': 'Support Agent',
        'permissions':
            'View unified conversation timelines, edit and send AI-drafted replies, inspect KB citations, request internal escalations, and flag outdated knowledge articles.',
      },
      {
        'role': 'Queue Supervisor / Team Lead',
        'permissions':
            'Monitor SLA risk, rebalance queues, review low-confidence or sensitive-topic escalations, audit response quality, and approve macro updates.',
      },
      {
        'role': 'Knowledge Manager',
        'permissions':
            'Publish, deprecate, and approve versioned KB articles, policy playbooks, and tone guidelines used by retrieval pipelines.',
      },
      {
        'role': 'Platform Administrator',
        'permissions':
            'Configure channel connectors, routing rules, guardrail thresholds, PII redaction policies, RBAC scopes, and evaluation schedules.',
      },
    ],
    functionalRequirements: [
      'Omnichannel ingestion unifying email, web chat, WhatsApp/SMS, and contact-form threads into a single identity-linked conversation timeline.',
      'Automated classification engine assigning intent, sub-topic, language, urgency/SLA tier, and customer-sentiment risk tags upon arrival.',
      'Retrieval-augmented draft generator citing exact approved KB articles, warranty/cancellation policies, and live read-only order or appointment context.',
      'Configurable deflection and auto-response guardrails restricting automated replies strictly to low-risk, high-confidence FAQ intents with explicit escape hatches to a human agent.',
      'Smart routing and escalation logic combining SLA deadlines, topic specialization, VIP/account tier, and frustration signals to assign tickets to the right queue.',
      'One-click conversation summarization and structured handoff notes for escalations to back-office, logistics, or billing teams.',
      'Knowledge-gap detector clustering unresolved tickets or heavy agent edits to propose new or updated help-center articles.',
      'Built-in QA sampling workspace comparing drafted vs. sent replies, citation adherence, and customer resolution outcomes.',
    ],
    systemWorkflow: [
      'Message Ingestion & Threading: Inbound events arrive from channel webhooks, deduplicate via message IDs, link to customer profiles, and normalize attachments into a unified schema.',
      'Safety & PII Preprocessing: Sensitive strings (payment card patterns, national IDs, health identifiers) are masked or tokenized before classification and retrieval calls.',
      'Intent, Urgency & Context Enrichment: Classifier tags topic, language, SLA risk, and emotion cues while authorized read-only connectors fetch recent order, booking, or account status.',
      'Grounded Retrieval (RAG): Hybrid lexical + vector search retrieves top approved policy passages, respecting tenant, region, brand, and publication-status filters.',
      'Draft Generation & Guardrail Checks: An LLM composes a structured response referencing retrieved source IDs; verification checks screen for ungrounded commitments (e.g., unauthorized refunds), prohibited terms, and tone.',
      'Routing & Human Resolution: High-risk or low-confidence cases land in prioritized agent queues with pre-filled drafts and context cards; approved low-risk FAQs optionally trigger guarded self-service replies.',
      'Feedback Loop & KB Hygiene: Agent edits, send/reject signals, CSAT responses, and escalation reasons feed evaluation logs and surface candidate knowledge-base updates.',
    ],
    dataRequirements: [
      'Conversation & Message Entities: thread_id, channel, customer_id, message_direction, redacted_body, attachment_refs, timestamps, language, and assigned_queue_id.',
      'Triage & Metadata Entities: predicted_intent, confidence_score, urgency_tier, sentiment_signal, sla_due_at, escalation_flag, and routing_rule_version.',
      'Knowledge & Citation Entities: article_id, version_id, tenant/region_scope, effective_date, chunk_embedding, source_url, and approval_status.',
      'Draft & QA Entities: draft_text, cited_chunk_ids, guardrail_verdict, agent_edit_distance, final_sent_action, and resolution_outcome.',
      'Retention Policy: configurable retention for raw transcripts and attachments, scheduled PII anonymization for historical analytics, and immediate deletion support for data-subject requests.',
    ],
    apiIntegrations: [
      'Proposed integration: Helpdesk/ticketing suites (e.g., Zendesk, Freshdesk, Intercom, or Salesforce Service Cloud) for bidirectional ticket sync and agent-sidebar embedding.',
      'Proposed integration: Messaging & telephony gateways (e.g., Twilio, WhatsApp Business API, Microsoft Graph, Gmail API) for omnichannel intake and outbound delivery.',
      'Proposed integration: Back-office systems of record (e.g., Shopify, Stripe, ERP/WMS, or clinic scheduling APIs) via scoped read-only endpoints for live status lookup.',
      'Proposed integration: Knowledge repositories (e.g., Confluence, Notion, SharePoint, or native help-center CMS) for scheduled incremental indexing.',
      'Proposed integration: Identity provider (OIDC / SAML 2.0) and internal alert tools (Slack / Teams) for SLA-breach escalation notifications.',
    ],
    aiModelRequirements: [
      'Fast multilingual classification model for intent detection, language routing, urgency scoring, and safety/compliance topic flagging.',
      'Hybrid RAG pipeline (BM25 + dense embeddings + reranker) with metadata filtering so deprecated or wrong-region policies are never retrieved.',
      'Citation-grounded LLM configured to abstain ("insufficient policy context — escalating to specialist") instead of fabricating promises or refund amounts.',
      'Post-generation policy verifier checking drafts for hallucinated commitments, leaked internal notes, unauthorized discount offers, and PII exposure.',
      'Continuous evaluation suite testing golden conversation sets for intent macro-F1, retrieval recall, groundedness/faithfulness, abstention behavior, and tone consistency.',
      'Human-in-the-loop boundary: irreversible actions (refunds, cancellations, clinical guidance, contract exceptions) require explicit human confirmation and system-of-record authorization.',
    ],
    securityConsiderations: [
      'Channel-level authentication and customer verification checks before exposing any account-specific order, billing, or booking information in replies.',
      'Strict RBAC separating frontline agents, supervisors, and knowledge editors, with internal whisper notes isolated from customer-visible streams.',
      'Tenant- and brand-isolated vector namespaces so knowledge articles or ticket context from one customer group can never leak into another.',
      'Automated PII scrubbing prior to LLM inference and telemetry logging; zero-data-retention model configurations where external APIs are used.',
      'Prompt-injection and jailbreak defenses treating inbound customer messages as untrusted input—no free-form tool execution triggered directly by message text.',
      'Encryption at rest (AES-256) and in transit (TLS 1.3), plus immutable audit trails of drafted vs. actually transmitted communications.',
    ],
    architectureSummary:
        'A real-time event-driven support hub unifies diverse messaging channels behind a canonical thread model. A low-latency triage and hybrid RAG pipeline prepares verified, citation-backed drafts inside an agent-first workspace, while policy verifiers and scoped read-only adapters prevent ungrounded claims or unauthorized actions.',
    architectureLayers: [
      BlueprintArchitectureLayer(
        layerName: 'Channels & Ingestion',
        subtitle: 'Normalized omnichannel intake & webhooks',
        components: [
          'Email / Chat / WhatsApp Adapters',
          'Helpdesk Bidirectional Sync',
          'Customer Identity Resolver',
          'Rate Limiter & Deduplicator',
        ],
        accentHex: 0xFF22D3EE,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Orchestration & AI Layer',
        subtitle: 'Triage, hybrid RAG & policy verification',
        components: [
          'PII Redaction Proxy',
          'Intent & Urgency Classifier',
          'Hybrid KB Retriever & Reranker',
          'Grounded Draft & Guardrail Checker',
        ],
        accentHex: 0xFF06B6D4,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Core Services & Rules Engine',
        subtitle: 'SLA routing & scoped context enrichment',
        components: [
          'SLA Timer & Queue Router',
          'Read-Only Context Adapters',
          'Escalation & Handoff Builder',
          'Knowledge-Gap Aggregator',
        ],
        accentHex: 0xFF6366F1,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Data & Audit Store',
        subtitle: 'Threads, versioned KB index & QA logs',
        components: [
          'PostgreSQL (Threads & Policies)',
          'Isolated Vector Store (KB Chunks)',
          'Redis (Session & SLA State)',
          'Append-Only QA & Audit Log',
        ],
        accentHex: 0xFF10B981,
      ),
      BlueprintArchitectureLayer(
        layerName: 'Presentation & Human-in-the-Loop UI',
        subtitle: 'Agent copilot, supervisor & KB consoles',
        components: [
          'Unified Inbox & Copilot Sidebar',
          'Citation & Policy Diff Panel',
          'SLA & Escalation Monitor',
          'KB Governance & QA Review View',
        ],
        accentHex: 0xFFA78BFA,
      ),
    ],
    techStack: {
      'Frontend': [
        'Flutter Web / React agent inbox and embeddable helpdesk sidebar',
        'Real-time WebSocket updates for SLA counters and typing/queue state',
        'Inline citation badges opening exact policy snippets',
      ],
      'Backend': [
        'Python (FastAPI) or TypeScript (Node.js) event-driven gateway',
        'Message broker (Kafka / SQS / Pub/Sub) for channel webhook buffering',
        'Connector SDK with circuit breakers for back-office read-only APIs',
      ],
      'AI / ML': [
        'Lightweight encoder classifier for real-time intent/language triage',
        'Hybrid BM25 + dense embedding search with cross-encoder reranker',
        'Instruction-tuned LLM + deterministic policy/regex output verifier',
      ],
      'Data & Storage': [
        'PostgreSQL with RLS for threads, SLAs, and knowledge metadata',
        'pgvector or managed vector DB partitioned by tenant and region',
        'Encrypted object store for sanitized email/chat attachments',
      ],
      'Infra & Observability': [
        'Autoscaling container runtime handling peak inquiry spikes',
        'OpenTelemetry traces across retrieval, drafting, and send latency',
        'Evaluation dashboard tracking abstention rates, edits, and guardrail hits',
      ],
    },
    roadmap: [
      BlueprintRoadmapPhase(
        phase: 'Phase 1',
        title: 'Discovery & Validation',
        duration: 'Weeks 1–3',
        deliverables: [
          'Audit historical ticket exports to identify top repetitive intents, escalation bottlenecks, and knowledge gaps.',
          'Inventory active channels, SLA definitions, brand tone guides, and off-limits/regulated topics.',
          'Clean and version-tag an initial corpus of approved KB articles and build a labeled triage evaluation set.',
          'Agree on strict human-in-the-loop vs. optional FAQ auto-reply boundaries.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 2',
        title: 'MVP Pilot',
        duration: 'Weeks 4–8',
        deliverables: [
          'Launch agent-assist copilot mode (drafts only, zero auto-send) across 1–2 primary channels and a pilot support pod.',
          'Enable automated intent/urgency tagging, SLA routing, and citation-linked policy drafts.',
          'Collect agent edit telemetry, thumbs-up/down ratings, and hallucination/omission reports.',
          'Iterate on KB structure and retrieval chunking based on real agent overrides.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 3',
        title: 'Hardening & Scale',
        duration: 'Weeks 9–14',
        deliverables: [
          'Integrate scoped read-only back-office lookups (order, booking, or account status) with customer verification checks.',
          'Roll out prompt-injection defenses, PII redaction audits, omnichannel expansion, and knowledge-gap workflows.',
          'Pilot guarded auto-response strictly for vetted, low-risk informational intents with instant human escalation.',
        ],
      ),
      BlueprintRoadmapPhase(
        phase: 'Phase 4',
        title: 'Rollout',
        duration: 'Weeks 15–18',
        deliverables: [
          'Deploy across remaining regional queues, languages, and messaging channels.',
          'Establish weekly KB hygiene loops, QA sampling reviews, and supervisor coaching routines.',
          'Monitor ongoing drift across seasonal spikes and new product/policy launches.',
        ],
      ),
    ],
    successMetricsToValidate: [
      'Hypothesis: Compare baseline vs. pilot first-response time and average handling time across high-frequency ticket categories.',
      'Hypothesis: Measure agent acceptance and edit-distance ratio on AI-drafted replies to validate drafting usefulness.',
      'Hypothesis: Track groundedness, citation correctness, and abstention accuracy on weekly QA samples of sent responses.',
      'Hypothesis: Evaluate ticket routing accuracy and reduction in internal re-assignment hops between queues.',
      'Hypothesis: Monitor customer satisfaction (CSAT) and reopen rates to ensure speed improvements do not erode resolution quality.',
      'Hypothesis: Assess deflection sustainability for approved low-risk FAQs measured by lack of follow-up escalation.',
    ],
    accentHex: 0xFF06B6D4,
    relatedProblemIds: [],
  ),
];
