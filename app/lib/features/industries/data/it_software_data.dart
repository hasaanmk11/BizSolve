import '../../../shared/models/business_problem.dart';
import '../../../shared/models/department.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/industry.dart';
import '../../../shared/models/tool_solution.dart';

final Industry itSoftwareIndustry = Industry(
  id: 'it-software',
  name: 'IT & Software',
  shortName: 'IT & Software',
  tagline: 'B2B SaaS platforms, product engineering teams, and enterprise software vendors.',
  description:
      'Software companies move fast across distributed engineering squads, product-led and enterprise sales motions, technical marketing, cloud infrastructure, and complex recurring or usage-based billing models.',
  businessOverview:
      'IT and SaaS businesses succeed when engineering velocity, enterprise trust, cloud efficiency, and recurring revenue accuracy scale together. Yet rapid growth routinely fragments knowledge across Git repos, Slack channels, CRM notes, security portals, observability stacks, and billing ledgers. Operational drag accumulates in technical interviewing fatigue, slow security questionnaires, broken demo sandboxes, alert fatigue, SaaS seat sprawl, unattributed cloud spikes, and manual ASC 606 reconciliations—all high-leverage workflows suited to targeted automation and AI assistance.',
  keyThemes: const [
    'Technical hiring quality, onboarding speed, and squad health',
    'Enterprise deal velocity across security reviews, demos, and POCs',
    'Changelog storytelling, developer advocacy, and PLG signal capture',
    'Alert hygiene, postmortem follow-through, and SaaS asset control',
    'Tenant-level FinOps, usage-based billing, and ASC 606 accuracy',
  ],
  accentHex: 0xFF8B5CF6,
  secondaryHex: 0xFF06B6D4,
  departments: const [
    DepartmentSection(
      id: 'it-software-hr',
      industryId: 'it-software',
      type: DepartmentType.hr,
      overview:
          'HR, Talent, and Engineering Enablement teams compete for specialized technical talent, ramp new developers across complex codebases, monitor squad burnout, and keep skills and contractor access aligned with fast-moving roadmaps.',
      problems: [
        BusinessProblem(
          id: 'ITS-HR-01',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.hr,
          title: 'Engineering Candidate Technical Screening Fatigue & Rubric Drift',
          summary:
              'Senior engineers burn sprint capacity conducting repetitive early-stage technical screens with inconsistent note quality and drifting evaluation standards across interviewers.',
          detailedExplanation:
              'Whenever an engineering org opens multiple backend, frontend, infrastructure, or ML roles, hiring teams pull top senior engineers out of architecture and shipping work to run initial coding and system-design screens. Because interviewers improvise questions, score notes unevenly inside the ATS, and delay debriefs, strong candidates drop out to faster competitors while subjective bias creeps into panel calibrations.',
          currentWorkflow:
              'Recruiters forward resumes directly to hiring managers, schedule ad-hoc 60-minute engineer-led screens, collect brief unstructured feedback paragraphs days later, and debate conflicting "gut-feel" signals during weekly hiring debriefs.',
          rootCause:
              'No structured, role-calibrated pre-screen workflow captures objective technical signals and standardizes scorecard evidence before consuming senior engineer panel hours.',
          businessImpact:
              'Drains scarce senior engineering focus from product delivery, slows time-to-offer for competitive candidates, and increases mis-hire risk from inconsistent scoring.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.weekly,
          category: 'Technical Recruiting',
          solution: ToolSolution(
            toolName: 'CodeRubric Screen',
            tagline: 'Structured technical pre-screens and calibrated interviewer scorecards.',
            problemItSolves:
                'Protects senior engineering time from repetitive first-round screens while bringing consistency and evidence to hiring debriefs.',
            targetUsers: [
              'Engineering Managers',
              'Technical Recruiters',
              'Staff & Senior Engineers',
              'VPs of Engineering',
            ],
            mainObjective:
                'Collect structured, job-relevant technical signal early and standardize scorecard synthesis across every interview panel.',
            howItWorks: [
              'Define role-specific competencies and realistic problem scenarios (debugging, PR review, architecture trade-offs).',
              'Deliver asynchronous, time-boxed work-sample challenges tailored to stack and seniority level.',
              'Summarize code readability, test coverage, edge-case handling, and reasoning trade-offs against the rubric.',
              'Guide live panel interviewers with suggested follow-up probes grounded in the candidate’s submission.',
              'Aggregate panel feedback into a balanced evidence brief flagging rubric disagreement for focused debriefs.',
            ],
            keyFeatures: [
              'Realistic PR-review and debugging scenarios replacing generic trivia puzzles',
              'Automated rubric-anchored evidence extraction from candidate submissions and notes',
              'Interviewer calibration tracker highlighting drifting grading tendencies',
              'ATS-synced debrief briefs keeping panels focused on objective trade-offs',
            ],
            requiredInputData: [
              'Role competencies, seniority leveling rubrics, and approved scenario library',
              'Candidate work-sample submissions and reviewer transcripts',
              'ATS pipeline stage and interviewer scorecard data',
            ],
            processingLogic: [
              'Evaluate submission artifacts against role rubric dimensions with transparent evidence citations.',
              'Detect missing feedback fields and nudge reviewers prior to debrief meetings.',
              'Surface divergence points where panelists rated the same competency differently.',
            ],
            expectedOutput: [
              'Calibrated candidate competency brief ahead of live technical panels',
              'Focused interviewer follow-up prompts personalized to the candidate’s work',
              'Consolidated debrief packet highlighting clear hire signals and open questions',
            ],
            aiCapabilities:
                'Reviews PR-style code submissions and interview transcripts against defined rubric anchors, citing exact lines or discussion moments while keeping final hiring decisions firmly human-led.',
            thirdPartyIntegrations: [
              'Greenhouse / Lever / Ashby',
              'GitHub / GitLab Sandboxes',
              'Slack / Zoom Transcripts',
            ],
            expectedBusinessImpact: [
              'More focused senior engineering hours protected for core product work',
              'Faster, more consistent hiring-panel calibrations across roles',
              'Stronger candidate experience with practical, job-relevant technical evaluations',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Isolated Code Runner',
              'LLM Rubric Synthesizer',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-ai-recruitment',
          ),
        ),
        BusinessProblem(
          id: 'ITS-HR-02',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.hr,
          title: 'Developer Onboarding Across Fragmented Repos, Runbooks & Tribal Knowledge',
          summary:
              'New engineers spend weeks piecing together outdated wiki pages, broken local-setup scripts, and Slack threads while repeatedly interrupting teammates for context.',
          detailedExplanation:
              'In growing software organizations, architecture decisions live in old RFC docs, local environment gotchas sit in buried Slack replies, deployment quirks hide inside CI YAML files, and ownership tables go stale after every re-org. New hires struggle to ship their first meaningful pull request confidently, while mentors lose flow state answering the same recurring questions every cohort.',
          currentWorkflow:
              'Managers assign an onboarding buddy and paste links to a sprawling Notion/Confluence space. New hires hit broken env variables, search Slack blindly, wait for replies from senior engineers, and rely on shadowing calls to learn service boundaries.',
          rootCause:
              'Engineering knowledge is scattered across disconnected tools with no automated freshness checks or contextual, permission-aware Q&A entry point.',
          businessImpact:
              'Stretches developer ramp time, fractures mentor focus during busy sprints, and propagates outdated technical practices when stale runbooks go uncorrected.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Engineering Onboarding',
          solution: ToolSolution(
            toolName: 'RepoRamp Guide',
            tagline: 'Permission-aware engineering onboarding copilot and doc-freshness tracker.',
            problemItSolves:
                'Guides new developers from local setup to first PR while cutting repetitive interruption questions for senior engineers.',
            targetUsers: [
              'Newly Hired Engineers',
              'Onboarding Buddies',
              'Engineering Managers',
              'Developer Experience (DevEx) Teams',
            ],
            mainObjective:
                'Unify repos, ADRs, runbooks, and service catalogs into a living onboarding guide that flags stale docs automatically.',
            howItWorks: [
              'Index approved repositories, architecture decision records (ADRs), Notion/Confluence docs, and service ownership metadata.',
              'Generate a personalized first-30-day learning path mapped to the hire’s squad, stack, and core services.',
              'Answer contextual onboarding questions ("Where is billing webhook retry logic?", "How do I seed staging?") with direct file and doc citations.',
              'Detect docs referencing renamed repos, deprecated flags, or departed owners and route lightweight update PRs/tasks.',
              'Track common unanswered new-hire questions to help DevEx close documentation gaps.',
            ],
            keyFeatures: [
              'Cited Q&A spanning repos, READMEs, ADRs, and internal wiki spaces',
              'Squad-specific starter checklist linking repos, dashboards, and starter tickets',
              'Automated stale-doc detection triggered by merged pull requests',
              'Permission-aware indexing honoring existing repository access scopes',
            ],
            requiredInputData: [
              'Connected GitHub/GitLab repositories and README/ADR folders',
              'Confluence/Notion engineering handbooks and service catalogs',
              'Historical PRs and approved engineering Q&A threads',
            ],
            processingLogic: [
              'Chunk and index code documentation, architecture specs, and runbooks incrementally on merge.',
              'Retrieve grounded context respecting user RBAC permissions before generating cited answers.',
              'Cross-check doc file paths and owner tags against live repo structure to flag drift.',
            ],
            expectedOutput: [
              'Interactive, squad-tailored developer onboarding roadmap',
              'Instant, citation-backed answers inside Slack or web portal',
              'Automated doc-freshness PR queue keeping runbooks aligned with code',
            ],
            aiCapabilities:
                'Retrieval-augmented generation synthesizes answers across code comments, ADRs, and wikis with clickable citations, and identifies stale instructions whenever underlying services change.',
            thirdPartyIntegrations: [
              'GitHub / GitLab',
              'Notion / Confluence / Backstage',
              'Slack / Linear / Jira',
            ],
            expectedBusinessImpact: [
              'Smoother ramp to first meaningful commit with fewer environment blockers',
              'Protected focus time for senior mentors answering fewer repeat setup questions',
              'Healthier, continuously updated engineering documentation',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Vector Search & RAG Pipeline',
              'GitHub Webhooks',
              'PostgreSQL / pgvector',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'ITS-HR-03',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.hr,
          title: 'Unstructured On-Call Burnout Signals & Squad Capacity Imbalance',
          summary:
              'After-hours pages, chronic PR-review load, and constant urgent bug interrupts accumulate unevenly on a few reliable engineers before leadership notices attrition risk.',
          detailedExplanation:
              'Engineering managers rely on brief 1:1 check-ins and sporadic engagement surveys that often miss quiet operational overload. Meanwhile, objective signals already exist inside PagerDuty wake-ups, late-night commits, overflowing PR review queues, and unplanned hotfix tickets—showing certain individuals carrying disproportionate maintenance load while roadmap delivery stalls.',
          currentWorkflow:
              'People leaders only discover burnout once an engineer announces fatigue, declines promotion scope, or gives notice—then scramble to audit pager logs and rebalance squad rotations reactively.',
          rootCause:
              'On-call load, review burden, and unplanned interrupt ratios are spread across separate tools with no privacy-respecting aggregation for team health.',
          businessImpact:
              'Drives preventable attrition of institutional-knowledge holders, lowers sprint predictability, and concentrates operational risk in single points of failure.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'Retention & Wellbeing',
          solution: ToolSolution(
            toolName: 'SquadLoad Health',
            tagline: 'Privacy-safe operational load trends spotting on-call strain early.',
            problemItSolves:
                'Highlights unsustainable pager, interrupt, and review imbalances at the squad level so managers rebalance before burnout hits.',
            targetUsers: [
              'Engineering Managers',
              'VPs of Engineering',
              'HR Business Partners',
              'SRE Leads',
            ],
            mainObjective:
                'Surface actionable squad-level workload imbalance—never punitive surveillance—across on-call pages, PR reviews, and unplanned interrupts.',
            howItWorks: [
              'Ingest anonymized or team-aggregated metrics from PagerDuty/Opsgenie, GitHub PR reviews, and Jira/Linear issue types.',
              'Track ratios of planned roadmap work versus unplanned bugs, escalations, and off-hours pages.',
              'Alert managers when specific services or rotations trigger repeated sleep-disrupting incidents.',
              'Identify single-owner bottlenecks where too few people review or deploy critical repos.',
              'Recommend concrete fixes: rotation swaps, reliability sprints, cross-training pairs, or alert tuning.',
            ],
            keyFeatures: [
              'Aggregated on-call disruption index measuring off-hours and weekend page spikes',
              'Roadmap-vs-interrupt balance view per squad and service',
              'Bus-factor alerts surfacing repositories overly reliant on one reviewer',
              'Strict privacy guardrails prohibiting individual keystroke or ranking scorecards',
            ],
            requiredInputData: [
              'On-call schedule and incident alert timestamps',
              'Issue-tracker labels separating planned work from unplanned bugs/support',
              'Repository PR review counts aggregated to team health indicators',
            ],
            processingLogic: [
              'Aggregate off-hours incident volume and consecutive heavy-load rotations by team/service.',
              'Calculate rolling concentration indices for critical-path code reviews.',
              'Generate manager action cues tied directly to service stability and rotation health.',
            ],
            expectedOutput: [
              'Monthly squad sustainability report pairing workload signals with reliability needs',
              'Service-level alert-burden leaderboard guiding tech-debt allocation',
              'Balanced cross-training suggestions to reduce single-owner bottlenecks',
            ],
            aiCapabilities:
                'Detects compounding overload trends across incident spikes, review concentration, and unplanned support creep, translating raw metrics into constructive planning recommendations.',
            thirdPartyIntegrations: [
              'PagerDuty / Opsgenie / Incident.io',
              'GitHub / GitLab',
              'Jira / Linear',
              'Slack / Culture Amp',
            ],
            expectedBusinessImpact: [
              'Earlier rebalancing of painful on-call rotations before valued engineers disengage',
              'Stronger justification for allocating sprint capacity to reliability debt',
              'Lower key-person dependency on critical repositories',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python Analytics API',
              'PostgreSQL',
              'Privacy Aggregation Layer',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'ITS-HR-04',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.hr,
          title: 'Stale Role-Leveling Matrices & Technical Skill-Gap Blind Spots',
          summary:
              'Fast-evolving stacks leave HR and engineering leaders guessing which skills exist internally versus which roadmap bets require external hiring or targeted upskilling.',
          detailedExplanation:
              'As products adopt new cloud architectures, security standards, data pipelines, or AI workflows, competency matrices written years earlier quickly drift out of date. Managers run annual career reviews off vague bullet points, employees lack transparent growth expectations, and hiring teams default to external recruiting without realizing internal engineers already have adjacent skills.',
          currentWorkflow:
              'HR keeps static engineering career-ladder spreadsheets; managers manually copy bullets during review season; and workforce planning debates hiring requisitions without an accurate inventory of internal stack strengths.',
          rootCause:
              'Career frameworks and skill inventories are updated manually once a year and remain disconnected from actual projects, certifications, and roadmap demands.',
          businessImpact:
              'Slows internal mobility, fuels ambiguity during promotion cycles, and triggers avoidable external recruiting spend when upskilling could close gaps.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.quarterly,
          category: 'Talent Development',
          solution: ToolSolution(
            toolName: 'SkillLadder Map',
            tagline: 'Living engineering competency matrices mapped to upcoming roadmap needs.',
            problemItSolves:
                'Turns stale career-ladder spreadsheets into a dynamic skills inventory supporting fair promotions and smarter internal mobility.',
            targetUsers: [
              'HR & People Ops Leaders',
              'Engineering Directors',
              'Individual Contributors',
              'Talent Acquisition Leads',
            ],
            mainObjective:
              'Keep engineering skill inventories current, tie upcoming roadmap requirements to real internal capability, and clarify growth paths for staff.',
            howItWorks: [
              'Import existing engineering career ladders, leveling criteria, and self-reported skill profiles.',
              'Map quarterly product-roadmap themes to required technical capabilities (e.g., Kubernetes, SOC2 hardening, ML evals).',
              'Highlight capability gaps alongside internal adjacent-skill candidates ready for stretch projects.',
              'Provide transparent level-progression checklists backed by concrete project examples.',
              'Suggest targeted internal pairings, workshops, or external hiring specs where genuine gaps exist.',
            ],
            keyFeatures: [
              'Dynamic engineering role matrix tailored by discipline (BE, FE, SRE, Data, Security)',
              'Roadmap-to-skill gap analyzer distinguishing hire vs. upskill choices',
              'Employee growth view connecting current skills to next-level milestones',
              'Internal mobility suggestions for newly opened squad roles',
            ],
            requiredInputData: [
              'Existing career ladders and competency definitions',
              'Voluntary engineer skill profiles and completed certifications',
              'Upcoming quarterly engineering roadmap initiatives',
            ],
            processingLogic: [
              'Parse roadmap briefs into normalized technical competency tags.',
              'Cross-reference required tags against aggregated internal proficiency distributions.',
              'Match employees expressing growth interest with adjacent stretch opportunities.',
            ],
            expectedOutput: [
              'Quarterly capability-readiness heatmap aligned to product roadmap',
              'Clear, fair career-progression workbooks for review cycles',
              'Shortlist of internal mobility or mentorship matches ahead of new reqs',
            ],
            aiCapabilities:
                'Normalizes free-form project descriptions and roadmap specs into a consistent skills taxonomy and recommends realistic upskilling pathways bridging adjacent technologies.',
            thirdPartyIntegrations: [
              'Lattice / Culture Amp / Workday',
              'Productboard / Linear Roadmaps',
              'Greenhouse / Lever',
            ],
            expectedBusinessImpact: [
              'Clearer, more equitable promotion discussions grounded in updated criteria',
              'Stronger internal mobility and targeted upskilling ahead of costly external searches',
              'Better alignment between headcount planning and technical roadmap reality',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM Taxonomy Mapper',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-ai-recruitment',
          ),
        ),
        BusinessProblem(
          id: 'ITS-HR-05',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.hr,
          title: 'Contractor & EOR Access Provisioning Lag During Sprint Staffing',
          summary:
              'External contractors and international EOR hires routinely stall waiting for manual repo, VPN, SSO, and staging approvals—or retain lingering permissions after engagements end.',
          detailedExplanation:
              'Software companies frequently blend full-time staff with specialized contractors, fractional designers, and Employer-of-Record (EOR) hires across time zones. Because non-employee records follow separate spreadsheets and approval chains outside the main HRIS, IT either provisions access late—leaving paid contractors idle—or forgets to revoke credentials promptly when SOWs expire, failing SOC 2 access-review audits.',
          currentWorkflow:
              'Managers open separate Slack requests for contractor Okta accounts, GitHub seats, VPN keys, and Jira access. End dates sit buried in PDF Statements of Work inside procurement folders, leaving IT scrambling during quarterly SOC 2 audits to hunt down lingering active logins.',
          rootCause:
              'Contractor contract dates, manager sponsorships, and least-privilege IAM group provisioning are not linked inside one lifecycle workflow.',
          businessImpact:
              'Wastes billable sprint days waiting on access approvals and exposes sensitive codebases and customer data to SOC 2 compliance exceptions.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.weekly,
          category: 'Workforce Operations',
          solution: ToolSolution(
            toolName: 'AccessLifecycle Flow',
            tagline: 'Automated SOW-bound provisioning and zero-drift offboarding for contractors.',
            problemItSolves:
                'Ties contractor and EOR tool access directly to signed contract dates, least-privilege roles, and automated expiry.',
            targetUsers: [
              'IT / Security Administrators',
              'HR & People Operations',
              'Engineering Managers',
              'GRC / Compliance Auditors',
            ],
            mainObjective:
              'Accelerate day-one contractor access securely while guaranteeing automatic revocation the moment contracts expire or sponsors change.',
            howItWorks: [
              'Ingest signed SOW/EOR start dates, end dates, sponsoring manager, and role template.',
              'Trigger least-privilege provisioning approvals across SSO, Git, cloud sandboxes, and collaboration tools.',
              'Notify managers ahead of contract expiry to confirm renewal or schedule automatic deprovisioning.',
              'Revoke active tokens, VPN certs, and SaaS seats automatically at contract end.',
              'Generate clean, timestamped access-review logs for SOC 2 and ISO 27001 audits.',
            ],
            keyFeatures: [
              'SOW-to-IAM lifecycle automation with hard contract end-date triggers',
              'Role-based least-privilege access bundles for contractors and designers',
              'Automated renewal check-ins sent to sponsors before expiry',
              'Audit-ready access grant and revocation evidence trail',
            ],
            requiredInputData: [
              'Contractor SOW/EOR records (dates, sponsor, scope)',
              'Role-to-application access templates',
              'Identity provider (Okta/Entra) and Git/cloud seat APIs',
            ],
            processingLogic: [
              'Extract contract metadata and verify manager sponsorship.',
              'Orchestrate idempotent grant/revoke API calls across connected identity tools.',
              'Flag orphan accounts missing active SOWs or departed sponsors.',
            ],
            expectedOutput: [
              'Day-one ready contractor accounts scoped tightly to approved systems',
              'Automated offboarding confirmation receipts per expired contract',
              'One-click quarterly access-review pack for compliance audits',
            ],
            aiCapabilities:
                'Deterministic automation powers core provisioning and offboarding without relying on generative AI: rule-based IAM group orchestration, hard SOW expiry triggers, and automated orphan-account audits.',
            thirdPartyIntegrations: [
              'Okta / Microsoft Entra ID / Google Workspace',
              'Deel / Remote / Rippling',
              'GitHub / AWS IAM / Jira',
              'Vanta / Drata',
            ],
            expectedBusinessImpact: [
              'Faster productive start for specialized contractors and global EOR talent',
              'Elimination of lingering orphaned contractor logins after engagements close',
              'Cleaner, lower-effort quarterly SOC 2 and ISO 27001 access reviews',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Node.js / TypeScript',
              'IAM Provisioning Workers',
              'PostgreSQL',
            ],
            isAiPowered: false,
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'it-software-sales',
      industryId: 'it-software',
      type: DepartmentType.sales,
      overview:
          'B2B software sales teams balance complex enterprise technical diligence—security reviews, custom sandboxes, and POCs—with fast product-led expansion loops and disciplined multi-year contract approvals.',
      problems: [
        BusinessProblem(
          id: 'ITS-SAL-01',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.sales,
          title: 'Enterprise Technical Security-Questionnaire & InfoSec Review Bottlenecks',
          summary:
              'Hundreds of spreadsheet security questions stall late-stage enterprise deals while lean InfoSec and solutions-engineering teams hunt for prior approved answers.',
          detailedExplanation:
              'Almost every mid-market and enterprise software purchase triggers a dense Excel spreadsheet, OneTrust portal, or custom CAIQ/SIG questionnaire covering encryption, sub-processors, RBAC, SOC 2 controls, data residency, and incident SLAs. Because answers shift slightly as the product evolves and live across old spreadsheets, Slack threads, and GRC docs, deals sit parked in procurement for weeks awaiting manual completion.',
          currentWorkflow:
              'Account Executives drop massive Excel questionnaires into a #security-reviews Slack channel. Solutions engineers and security leads dig through old deal folders, copy-paste responses that may be outdated, debate nuanced wording, and scramble to hit buyer deadlines.',
          rootCause:
              'Security posture truth, approved control wording, and historical buyer answers lack a centralized, versioned knowledge hub with cited auto-drafting.',
          businessImpact:
              'Stretches enterprise sales cycles unnecessarily right before signature, pulls scarce InfoSec engineers off hardening work, and risks inconsistent contractual commitments.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.weekly,
          category: 'Enterprise Deal Execution',
          solution: ToolSolution(
            toolName: 'SecuAnswer Vault',
            tagline: 'Citation-backed security-questionnaire drafting from verified compliance docs.',
            problemItSolves:
                'Removes the late-stage deal bottleneck caused by manually completing repetitive enterprise InfoSec spreadsheets and portals.',
            targetUsers: [
              'Solutions Engineers',
              'Information Security Leads',
              'Enterprise Account Executives',
              'GRC Managers',
            ],
            mainObjective:
                'Auto-draft accurate, citation-backed responses inside buyer spreadsheets and portals while flagging genuinely novel or policy-sensitive questions for rapid security sign-off.',
            howItWorks: [
              'Centralize verified SOC 2/ISO reports, architecture diagrams, sub-processor lists, pen-test summaries, and approved Q&A banks.',
              'Upload buyer Excel/CSV questionnaires or browser-imported portal questions.',
              'Match each item against verified answers, generating precise draft replies with exact source citations and confidence indicators.',
              'Route only low-confidence, custom, or roadmap-related questions to security reviewers in Slack.',
              'Preserve finalized, approved answers back into the versioned vault and track answer expiration.',
            ],
            keyFeatures: [
              'Spreadsheet format-preserving Excel import/export and portal helper',
              'Strict source citations and confidence bands guarding against hallucinated claims',
              'Delta-only InfoSec review queue keeping security teams focused on edge cases',
              'Expiration reminders when underlying policies or sub-processors change',
            ],
            requiredInputData: [
              'Current SOC 2 / ISO 27001 / DPA / privacy docs and approved Q&A library',
              'Inbound buyer questionnaire files (XLSX, CSV, DOCX)',
              'Product architecture and hosting-region facts',
            ],
            processingLogic: [
              'Parse nested questionnaire rows including conditional follow-ups and dropdown constraints.',
              'Retrieve semantically matching verified claims with strict grounding constraints.',
              'Assign review status (auto-confident vs. needs InfoSec sign-off) and export cleanly to original sheet layout.',
            ],
            expectedOutput: [
              'Completed buyer-ready questionnaire preserving original workbook structure',
              'Reviewer audit sheet detailing source citations for every response',
              'Self-serve Trust Center link sharing pre-approved security artifacts',
            ],
            aiCapabilities:
                'Semantic retrieval maps varied buyer phrasings to exact verified control statements, enforcing strict citation grounding so unverified security promises are never fabricated.',
            thirdPartyIntegrations: [
              'Vanta / Drata / SafeBase',
              'Salesforce / HubSpot',
              'Slack / Microsoft Teams',
              'Google Drive / SharePoint',
            ],
            expectedBusinessImpact: [
              'Shorter late-stage procurement delays on competitive enterprise renewals and new logos',
              'Substantial protection of InfoSec and solutions-engineering focus hours',
              'Higher consistency and auditability across public security commitments',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Grounded RAG + Citation Verifier',
              'Excel/XLSX Parser',
              'PostgreSQL / pgvector',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'ITS-SAL-02',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.sales,
          title: 'Demo-Environment Provisioning Failures & Stale Seed Data on Live Calls',
          summary:
              'Shared sales sandboxes drift out of sync, expose broken charts or yesterday’s prospect data, and force solutions engineers to scramble before executive demos.',
          detailedExplanation:
              'Live technical demos make or break B2B software evaluations. Yet shared demo tenants routinely accumulate cluttered test records, broken integrations, expired sample API tokens, and stale dates. Provisioning a clean, industry-tailored sandbox for a high-stakes call often requires engineering favors or fragile reset scripts—risking awkward live glitches right in front of buying committees.',
          currentWorkflow:
              'Solutions engineers manually delete leftover rows in a shared sandbox 20 minutes before a call, swap placeholder logos by hand, or ping platform engineers on Slack when sample metrics look empty or broken.',
          rootCause:
              'Demo tenants lack ephemeral, automated snapshot provisioning with industry-specific realistic seed data and pre-call health checks.',
          businessImpact:
              'Undermines buyer confidence during crucial technical evaluations, steals preparation hours from solutions engineers, and creates avoidable rework for product engineers.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.daily,
          category: 'Solutions Engineering',
          solution: ToolSolution(
            toolName: 'SandboxReady SE',
            tagline: 'One-click, persona-seeded demo sandboxes with automated pre-call health checks.',
            problemItSolves:
                'Eliminates stale data, leftover prospect edits, and broken live charts during high-stakes software demos.',
            targetUsers: [
              'Solutions Engineers',
              'Account Executives',
              'DevOps / Platform Engineers',
            ],
            mainObjective:
              'Spin up fresh, realistic, industry-matched demo environments automatically before scheduled calls and tear them down cleanly afterward.',
            howItWorks: [
              'Connect calendar bookings and CRM opportunity vertical/use-case tags.',
              'Provision an isolated ephemeral tenant or reset a dedicated sandbox from verified golden snapshots.',
              'Generate realistic, non-sensitive synthetic datasets tailored to the prospect’s industry (e.g., logistics, healthcare, retail) with current dates.',
              'Run automated smoke tests confirming logins, dashboards, webhooks, and sample workflows pass before the call.',
              'Send the SE a green-light link and auto-expire unused sandboxes to keep cloud costs tight.',
            ],
            keyFeatures: [
              'Industry-vertical synthetic seed-data templates with rolling current dates',
              'Pre-call synthetic smoke test alerting SEs before a buyer ever sees a glitch',
              'Calendar-linked spin-up and auto-teardown lifecycle rules',
              'Shareable interactive post-call leave-behind sandbox with scoped reset',
            ],
            requiredInputData: [
              'CRM opportunity metadata (industry, persona, product modules)',
              'Application golden-seed schemas and feature-flag sets',
              'SE calendar schedules',
            ],
            processingLogic: [
              'Trigger provisioning workflows ahead of tagged demo events.',
              'Hydrate schema tables with coherent, domain-authentic synthetic records linked across foreign keys.',
              'Execute headless UI/API health checks and alert Slack immediately on any failure.',
            ],
            expectedOutput: [
              'Ready, health-checked demo tenant URL customized to the prospect’s vertical',
              'Pre-demo verification status card in Slack',
              'Automated cleanup logs keeping cloud sandbox waste low',
            ],
            aiCapabilities:
                'Generates realistic, internally consistent vertical sample data (names, scenarios, tickets, conversations) tailored cleanly to the buyer’s industry without ever touching real customer data.',
            thirdPartyIntegrations: [
              'Salesforce / HubSpot / Chili Piper',
              'Kubernetes / Docker / Terraform',
              'Playwright Smoke Checks',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Stronger buyer confidence from polished, domain-relevant live demos',
              'Less frantic manual prep and engineering interrupts ahead of executive calls',
              'Tighter hygiene eliminating leaked data or broken charts from shared tenants',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Synthetic Data Generator',
              'Container Orchestration API',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'ITS-SAL-03',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.sales,
          title: 'Missed Product-Qualified Expansion & Usage-Threshold Upsell Signals',
          summary:
              'Self-serve teams rapidly add seats, hit API quotas, or enable enterprise-grade features without sales or CS spotting the expansion window in time.',
          detailedExplanation:
              'In product-led and hybrid SaaS motions, the strongest pipeline often sits inside existing free or starter workspaces. Yet raw telemetry lives in warehouses (Snowflake, BigQuery, Segment) while account owners live in Salesforce or HubSpot. Without automated synthesis joining multi-user clustering, seat saturation, and support/docs spikes, sales misses warm expansion timing and only notices once procurement issues a surprise consolidation notice.',
          currentWorkflow:
              'Analysts occasionally dump static warehouse extracts into Google Sheets; reps ignore unranked rows with vague usage counts and stick to cold outbound calls instead of engaging already-convinced internal champions.',
          rootCause:
              'Product telemetry, corporate domain enrichment, and CRM ownership are disconnected, lacking clear contextual "why reach out now" briefs.',
          businessImpact:
              'Leaves warm land-and-expand revenue untapped, allows multiple shadow workspaces inside one enterprise to stay unmerged, and drags down net-dollar retention.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.continuous,
          category: 'Product-Led Expansion',
          solution: ToolSolution(
            toolName: 'SignalExpand PLG',
            tagline: 'Turns live product-usage spikes into crisp, CRM-ready expansion plays.',
            problemItSolves:
                'Bridges raw product telemetry and account reps so high-intent workspace expansion signals get worked while momentum is hot.',
            targetUsers: [
              'Account Executives',
              'Customer Success Managers',
              'RevOps Leads',
              'VP of Sales',
            ],
            mainObjective:
                'Identify high-conviction PQL and PQA expansion moments automatically and deliver concise, personalized outreach briefs inside the CRM.',
            howItWorks: [
              'Stream key telemetry events: seat saturation, API/usage quota warnings, SSO/audit-log clicks, and multi-team signups sharing a corporate domain.',
              'Roll fragmented free workspaces up to unified parent company accounts.',
              'Score expansion readiness combining usage velocity, feature depth, and firmographic fit.',
              'Push prioritized alerts to the right AE/CSM with an exact narrative explaining what the team achieved.',
              'Draft tailored outreach grounded in actual usage milestones without sounding intrusive.',
            ],
            keyFeatures: [
              'Domain-level workspace rollup detecting shadow team adoption inside enterprises',
              'Threshold and velocity scoring separating genuine expansion from one-day spikes',
              'CRM-native play cards summarizing champions, active modules, and quota proximity',
              'Closed-loop tracking showing which signals convert cleanly to upgrades',
            ],
            requiredInputData: [
              'Product telemetry streams (Segment, Amplitude, Snowflake, BigQuery)',
              'CRM accounts, owners, and active subscription tiers',
              'Pricing-tier limits and enterprise feature-gate definitions',
            ],
            processingLogic: [
              'Aggregate user and workspace telemetry daily/hourly against parent corporate domains.',
              'Evaluate multi-signal rules (e.g., rapid invites + enterprise-feature paywall hit).',
              'Deduplicate active opportunities and route enriched alerts to the assigned owner.',
            ],
            expectedOutput: [
              'Prioritized daily expansion queue inside Salesforce, HubSpot, or Slack',
              'Contextual outreach brief naming top features used and upgrade trigger',
              'Signal-to-pipeline conversion analytics guiding RevOps tuning',
            ],
            aiCapabilities:
                'Learns combinations of adoption behaviors correlated with historical upgrades and translates raw event metrics into natural, helpful rep talking points.',
            thirdPartyIntegrations: [
              'Snowflake / BigQuery / Segment',
              'Salesforce / HubSpot',
              'Slack / Outreach / Salesloft',
            ],
            expectedBusinessImpact: [
              'Timelier outreach to accounts actively outgrowing current plans',
              'Better visibility into consolidated enterprise footprint across fragmented free teams',
              'Higher rep focus on warm, data-backed expansion opportunities',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Reverse-ETL Sync Engine',
              'PostgreSQL / Warehouse Connector',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'ITS-SAL-04',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.sales,
          title: 'Unstructured POC Success Criteria & Delayed Technical Win Handoffs',
          summary:
              'Evaluations drag on indefinitely without agreed exit criteria, while crucial integration notes and promised customizations get lost between sales and onboarding CS teams.',
          detailedExplanation:
              'Enterprise software POCs routinely sprawl when teams dive into sandbox trials without documented technical success criteria, milestone dates, or named buyer stakeholders. Even after a deal closes, implementation engineers have to re-ask the customer questions already answered on discovery calls because requirements stay trapped inside call recordings and scattered Slack messages.',
          currentWorkflow:
              'AEs and SEs track POC progress in informal Slack notes, forget to tie test milestones to executive sponsors, and paste a brief bullet summary into the CRM closed-won handoff—leaving onboarding teams blindsided.',
          rootCause:
              'No structured Mutual Action Plan and automated call-to-handoff brief connects discovery, POC milestones, and post-sale implementation.',
          businessImpact:
              'Drags out evaluation cycles with stalling "just testing" accounts and mars post-sale time-to-value with repeated discovery questions.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.weekly,
          category: 'Proof of Concept Management',
          solution: ToolSolution(
            toolName: 'POCTrack Mutual',
            tagline: 'Structured technical evaluations and zero-loss sales-to-CS handoffs.',
            problemItSolves:
                'Keeps software POCs anchored to agreed exit criteria and transfers rich technical context seamlessly into onboarding.',
            targetUsers: [
              'Solutions Engineers',
              'Account Executives',
              'Implementation Engineers',
              'Customer Success Managers',
            ],
            mainObjective:
              'Turn every trial or POC into a shared, milestone-backed evaluation that feeds an exhaustive, accurate handoff packet automatically at close.',
            howItWorks: [
              'Generate a shared Mutual Action Plan outlining technical test cases, owners, security checks, and target decision dates.',
              'Ingest call transcripts, Slack Connect threads, and sandbox milestone events to update test status automatically.',
              'Flag stalling evaluations missing executive-sponsor alignment or overdue customer tasks.',
              'Compile a structured closed-won handoff dossier summarizing architecture, promised workflows, key blockers overcome, and stakeholder map.',
            ],
            keyFeatures: [
              'Shared customer-facing POC checklist and success-criteria tracker',
              'Automatic extraction of commitments, blockers, and technical requirements from call logs',
              'Stall-risk alerts when key evaluation criteria go untouched',
              'One-click closed-won implementation dossier pushed to CS/Onboarding',
            ],
            requiredInputData: [
              'Call transcripts (Gong, Chorus, Zoom) and Slack Connect threads',
              'CRM opportunity metadata and stakeholder roles',
              'Standard technical POC templates by product tier',
            ],
            processingLogic: [
              'Extract agreed test criteria, objections, integration requirements, and verbal commitments from calls.',
              'Track status changes across shared checklist items and surface slippage alerts.',
              'Synthesize verified discovery and POC context into structured CS handoff templates.',
            ],
            expectedOutput: [
              'Live shared POC tracker keeping buyers and sellers aligned',
              'Mid-cycle deal-health summary highlighting missing technical sign-offs',
              'Complete post-sale implementation blueprint eliminating repeat discovery',
            ],
            aiCapabilities:
                'Extracts concrete technical commitments, stack dependencies, and open objections directly from meeting transcripts, verifying every item against the agreed evaluation scope.',
            thirdPartyIntegrations: [
              'Gong / Zoom / Teams Transcripts',
              'Salesforce / HubSpot',
              'Slack Connect',
              'Asana / Rocketlane / GuideCX',
            ],
            expectedBusinessImpact: [
              'Tighter, more predictable POC timelines with clear technical exit criteria',
              'Smoother post-sale onboarding with zero dropped promises or repeated interviews',
              'Stronger executive alignment before procurement starts',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM Transcript Extractor',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'ITS-SAL-05',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.sales,
          title: 'Multi-Year Order Form, Tiered Discount & Legal Redline Approval Drift',
          summary:
              'Non-standard payment terms, ramp schedules, and custom legal redlines bounce across Slack, email, and DocuSign—slowing quarter-end closes and introducing billing mismatches.',
          detailedExplanation:
              'Software deal complexity spikes rapidly on multi-year contracts involving annual ramp pricing, usage overages, opt-out clauses, or non-standard indemnity language. When reps manually edit Word order forms and chase approvals from Finance, RevOps, and Legal across disjointed threads, errors creep into signed PDFs that later break automated billing and revenue recognition.',
          currentWorkflow:
              'Reps download a Word template, tweak pricing tiers or ramp dates, send screenshots in Slack for VP approval, wait for legal email redlines, and upload the executed PDF to CRM where Finance manually rekeys subscription terms.',
          rootCause:
              'Quote configuration, tiered approval rules, legal clause redlines, and signed-contract metadata extraction lack a unified Deal Desk workflow.',
          businessImpact:
              'Creates quarter-end signature crunches, erodes gross margin via inconsistent unapproved discounting, and plants downstream billing/ASC 606 errors.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.monthly,
          category: 'Deal Desk & Quoting',
          solution: ToolSolution(
            toolName: 'DealDesk Guard',
            tagline: 'Rule-routed order forms, margin checks, and clean legal redline tracking.',
            problemItSolves:
                'Removes approval chaos on complex multi-year SaaS quotes while preventing billing mismatches in executed order forms.',
            targetUsers: [
              'Deal Desk Analysts',
              'Finance & Legal Approvers',
              'Sales Directors',
              'RevOps Teams',
            ],
            mainObjective:
              'Route every non-standard discount, ramp, or contract term straight to the right approver and verify clean billing-ready order-form metadata before signature.',
            howItWorks: [
              'Build multi-year, ramp, and usage-tier quotes against approved SKU catalogs.',
              'Trigger parallel Slack/web approvals automatically only when discounts, payment terms, or clauses breach guardrails.',
              'Compare buyer Word redlines against approved fallback clause playbooks, surfacing high-risk deviations.',
              'Extract structured billing terms (ramp start dates, uplift caps, overage rates, notice windows) directly from executed PDFs.',
            ],
            keyFeatures: [
              'Approval routing matrix parameterized by discount band, contract length, and payment term',
              'Clause-diff assistant comparing customer redlines against legal fallback positions',
              'Order-form linting verifying math, SKUs, and tax/billing fields prior to signature',
              'Structured sync of signed terms into billing and revenue systems',
            ],
            requiredInputData: [
              'Product SKU catalog, pricing tiers, and discount-approval matrix',
              'Legal fallback clause playbook',
              'Draft/redlined DOCX order forms and MSA documents',
            ],
            processingLogic: [
              'Validate quote line-item math, ramp totals, and margin guardrails deterministically.',
              'Diff incoming redlines against approved templates and classify risk tier.',
              'Emit structured subscription JSON upon e-signature completion.',
            ],
            expectedOutput: [
              'Audited quote approval packet cutting out redundant Slack chasing',
              'Annotated redline risk summary ready for fast legal sign-off',
              'Clean signed-contract payload feeding billing and ASC 606 schedules',
            ],
            aiCapabilities:
                'Compares incoming Word/PDF redlines semantically against legal fallback playbooks and extracts tricky ramp, renewal, and non-standard notice clauses cleanly at execution.',
            thirdPartyIntegrations: [
              'Salesforce CPQ / HubSpot',
              'DocuSign / Ironclad',
              'Stripe Billing / Chargebee / Zuora',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Faster approval cycles on complex enterprise deals—especially at quarter-end',
              'Stronger discount and margin discipline across sales teams',
              'Far fewer billing surprises caused by typos or untracked special terms',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Document Diff & Extraction Engine',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'it-software-marketing',
      industryId: 'it-software',
      type: DepartmentType.marketing,
      overview:
          'Software and developer marketing teams translate rapid product shipping into clear release stories, authentic developer content, accurate multi-touch attribution, and sharp competitive positioning.',
      problems: [
        BusinessProblem(
          id: 'ITS-MKT-01',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.marketing,
          title: 'Technical Changelog-to-Release Marketing Lag & Audience Disconnect',
          summary:
              'Engineering ships meaningful features weekly, yet product marketing falls behind turning terse PRs and release notes into clear customer stories, docs updates, and sales enablement.',
          detailedExplanation:
              'In high-velocity SaaS companies, code ships far faster than storytelling. Product managers close dozens of Linear or Jira tickets labeled with cryptic engineering jargon; marketing learns about key features days after launch; and customers never discover capabilities that could boost adoption, retention, or upgrades.',
          currentWorkflow:
              'Product marketers troll through merged PR lists and Slack #shipped channels at month-end, ping busy engineers asking "what does this actually mean for users?", and scramble to write changelogs, email digests, and sales blurbs retroactively.',
          rootCause:
              'There is no automated translation layer transforming verified engineering release artifacts into audience-specific drafts ahead of launch.',
          businessImpact:
              'Leaves shipped value invisible to existing customers and prospects, frustrates engineering teams who want usage on new features, and weakens sales demo relevance.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Product Marketing',
          solution: ToolSolution(
            toolName: 'ShipNote Studio',
            tagline: 'Turns merged PRs and tickets into audience-ready release stories automatically.',
            problemItSolves:
                'Closes the gap between fast engineering shipping and clear, timely communication for users, developers, and sales.',
            targetUsers: [
              'Product Marketing Managers',
              'Product Managers',
              'Technical Writers',
              'Customer Success Teams',
            ],
            mainObjective:
              'Transform verified PRs, release tags, and specs into cohesive, jargon-free drafts across changelogs, in-app modals, email digests, docs, and sales notes.',
            howItWorks: [
              'Ingest tagged merged PRs, GitHub Releases, Linear/Jira epics, and product spec links.',
              'Cluster related engineering commits into user-meaningful themes rather than listing raw bug fixes.',
              'Ask brief clarifying questions in Slack if customer benefit or breaking-change impact is ambiguous.',
              'Generate tailored drafts for public changelogs, technical API notes, customer newsletters, and internal sales battle-notes.',
              'Route drafts for lightweight PMM review and schedule synchronized publishing.',
            ],
            keyFeatures: [
              'Smart grouping of multiple commits/PRs into coherent customer-facing features',
              'Multi-audience rewriting (exec value vs. end-user workflow vs. developer API diff)',
              'Breaking-change and deprecation callout detector',
              'Direct publishing previews for changelog widgets, email, and internal Slack',
            ],
            requiredInputData: [
              'Merged PR titles, descriptions, release tags, and linked issue specs',
              'Brand voice guidelines and product persona glossary',
              'Audience template rules (public changelog, docs, CSM brief, social)',
            ],
            processingLogic: [
              'Filter internal refactors and flag customer-visible changes or deprecations.',
              'Synthesize problem-solution narratives grounded strictly in linked PRs and specs.',
              'Format drafts to each channel’s tone and length constraints pending human approval.',
            ],
            expectedOutput: [
              'Ready-to-review public changelog and release digest',
              'Developer-accurate API diff and migration bullets',
              'Concise internal Slack enablement note for sales and CS teams',
            ],
            aiCapabilities:
                'Translates dense technical diffs and PR threads into accurate, clear customer value language without fabricating unsupported capabilities or hiding breaking changes.',
            thirdPartyIntegrations: [
              'GitHub / GitLab Releases',
              'Linear / Jira / Notion',
              'Beamer / LaunchNotes / Intercom',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Consistent release cadence showcasing ongoing product innovation',
              'Higher feature discovery and adoption across existing customer accounts',
              'Less retroactive scrambling by product marketers chasing engineering explanations',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM Release Synthesizer',
              'GitHub & Linear Webhooks',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'ITS-MKT-02',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.marketing,
          title: 'Developer Community Issue, Forum & Discord Signal-to-Content Gap',
          summary:
              'Recurring setup struggles, clever workarounds, and feature questions buried in GitHub Issues, Discord, and forums never become structured guides, docs, or tutorials.',
          detailedExplanation:
              'Developer-focused products thrive on authentic community ecosystems—GitHub Discussions, Discord servers, Slack communities, Stack Overflow, and Reddit. Every day, users reveal exact friction points, confusing error messages, and real integration patterns there. Yet community threads vanish rapidly into scrollback, causing dozens of future developers to hit the exact same roadblock.',
          currentWorkflow:
              'DevRel engineers reply thoughtfully inside ephemeral Discord chats or closed GitHub issues, rarely having time to synthesize recurring themes back into permanent docs, cookbook recipes, blog posts, or roadmap feedback.',
          rootCause:
              'Community threads lack continuous topic clustering and automated drafting linking repeated questions straight to docs gaps and content backlogs.',
          businessImpact:
              'Multiplies repetitive community support load, weakens organic technical SEO visibility, and slows product activation when docs miss real-world friction.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.continuous,
          category: 'Developer Relations',
          solution: ToolSolution(
            toolName: 'DevPulse Content',
            tagline: 'Turns community friction and Discord threads into high-signal docs and tutorials.',
            problemItSolves:
                'Captures recurring questions from developer channels so solved problems become searchable docs, FAQs, and technical guides.',
            targetUsers: [
              'Developer Advocates (DevRel)',
              'Technical Writers',
              'Community Managers',
              'Product Managers',
            ],
            mainObjective:
              'Cluster live community issues by root theme, prioritize documentation gaps by recurrence, and draft accurate technical cookbook articles from proven answers.',
            howItWorks: [
              'Ingest public GitHub Issues/Discussions, Discord support channels, community forums, and Discourse threads.',
              'De-identify user details and cluster recurring questions, SDK errors, and integration requests.',
              'Cross-check existing documentation to distinguish missing docs from unclear existing sections.',
              'Generate draft FAQ entries, troubleshooting recipes, or tutorial outlines grounded in verified maintainer answers.',
              'Feed ranked product-friction themes directly into product triage meetings.',
            ],
            keyFeatures: [
              'Cross-channel topic clustering spanning Discord, GitHub, and forums',
              'Automated "already documented vs. missing doc" gap detection',
              'Draft PR generator turning verified maintainer replies into docs/cookbook pages',
              'Weekly product-friction digest highlighting noisy SDK errors or confusing flows',
            ],
            requiredInputData: [
              'GitHub Issues/Discussions and community forum API streams',
              'Discord/Slack community Q&A channels (with consent policies)',
              'Current docs repository for gap checking',
            ],
            processingLogic: [
              'Embed and cluster threads sharing underlying error codes or integration goals.',
              'Compare cluster solutions against indexed docs to spot coverage gaps.',
              'Synthesize structured drafts referencing verified maintainer replies.',
            ],
            expectedOutput: [
              'Ranked weekly docs-gap and technical-content backlog',
              'Draft Markdown guides and troubleshooting FAQs ready for PR review',
              'Aggregated community sentiment and friction summary for product teams',
            ],
            aiCapabilities:
                'Clusters technically synonymous developer questions across differing error phrasings and distills rambling multi-turn chat threads into crisp, reproducible docs steps.',
            thirdPartyIntegrations: [
              'GitHub API / Discourse / Stack Overflow',
              'Discord / Slack Communities',
              'Docusaurus / Mintlify / ReadMe',
            ],
            expectedBusinessImpact: [
              'Lower repeat troubleshooting burden on DevRel and maintainer teams',
              'Stronger organic discovery built on real-world developer problem guides',
              'Faster feedback loop closing frustrating SDK and onboarding gaps',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Clustering & Embedding Pipeline',
              'PostgreSQL / pgvector',
            ],
            relatedBlueprintId: 'bp-customer-support',
          ),
        ),
        BusinessProblem(
          id: 'ITS-MKT-03',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.marketing,
          title: 'Multi-Touch Attribution Blind Spots Across Self-Serve, Docs & Enterprise Demos',
          summary:
              'Technical buyers bounce between docs, GitHub stars, comparison pages, free trials, and anonymous stakeholder research before requesting a demo—leaving simple last-touch models blind.',
          detailedExplanation:
              'Unlike simple single-click purchases, SaaS buying committees involve developers trying documentation, architects checking security pages, and VPs arriving weeks later via branded search or direct URL to book an enterprise demo. Relying solely on last-touch CRM attribution over-credits branded search and direct traffic while under-investing in docs, technical blogs, and community programs that genuinely drive pipeline.',
          currentWorkflow:
              'Marketing ops pulls siloed ad-platform reports, GA4 traffic exports, and Salesforce campaign records into messy spreadsheets—arguing with sales each quarter over which channels actually influenced enterprise opportunities.',
          rootCause:
              'Anonymous technical research, self-serve trial identities, and multi-stakeholder CRM contacts are rarely unified into an honest account-level timeline.',
          businessImpact:
              'Misallocates marketing budget away from high-impact educational content and sparks recurring distrust between demand-gen and sales leadership.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.monthly,
          category: 'Attribution & Analytics',
          solution: ToolSolution(
            toolName: 'JourneyLens B2B',
            tagline: 'Account-level attribution unifying docs, trials, ads, and buying committees.',
            problemItSolves:
                'Replaces misleading last-touch spreadsheets with transparent, multi-stakeholder buying journeys tied directly to pipeline.',
            targetUsers: [
              'VP of Marketing / CMO',
              'Marketing Operations Leads',
              'Demand Generation Managers',
              'RevOps Analysts',
            ],
            mainObjective:
              'Stitch anonymous web/docs visits, product signups, and multi-contact CRM activity into clear account-level influence views that inform budget choices honestly.',
            howItWorks: [
              'Ingest web/docs analytics, ad spend, webinar/event rosters, GitHub/community referrals, trial signups, and CRM opportunities.',
              'Resolve multiple stakeholders inside the same corporate account domain into a unified buying timeline.',
              'Support transparent side-by-side models (first-touch, linear, W-shaped, time-decay, plus self-reported "how did you hear?").',
              'Highlight high-influence content pieces (e.g., API quickstarts, migration guides) appearing consistently before demo requests.',
              'Flag lagging or wasted ad campaigns attracting low-fit signups that never convert to qualified pipeline.',
            ],
            keyFeatures: [
              'Account-level timeline joining anonymous docs engagement with CRM contacts',
              'Side-by-side attribution model comparison plus self-reported buyer text synthesis',
              'Content-path influence view highlighting top pre-demo technical assets',
              'Pipeline-efficiency view tying channel spend directly to qualified stage progression',
            ],
            requiredInputData: [
              'Web, docs, and blog analytics events (PostHog, GA4, Segment)',
              'Ad-platform spend (Google, LinkedIn) and webinar/event attendance logs',
              'Self-serve workspace signups and CRM contacts/opportunities',
              'Free-text "How did you hear about us?" form responses',
            ],
            processingLogic: [
              'Unify user cookies, workspace emails, and CRM contact domains into parent account graphs.',
              'Normalize open-text self-reported attribution answers into canonical channels.',
              'Compute comparable multi-touch credit models without opaque black-box claims.',
            ],
            expectedOutput: [
              'Clean account-journey timeline attached to every qualified opportunity',
              'Channel efficiency dashboard balancing tracked clicks with self-reported context',
              'Quarterly budget-allocation brief flagging top-performing technical content',
            ],
            aiCapabilities:
                'Classifies messy free-text self-reported attribution ("saw founder tweet & coworker linked the docs") cleanly and spots recurring multi-step content paths preceding enterprise demos.',
            thirdPartyIntegrations: [
              'Salesforce / HubSpot',
              'Segment / PostHog / Snowflake',
              'Google Ads / LinkedIn Ads',
            ],
            expectedBusinessImpact: [
              'More credible marketing-sales alignment around what actually generates pipeline',
              'Better protection of budgets for high-influence docs, tutorials, and community assets',
              'Faster detection of paid campaigns producing low-fit non-converting signups',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python Analytics & Attribution API',
              'Snowflake / DuckDB / PostgreSQL',
              'LLM Text Classifier',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'ITS-MKT-04',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.marketing,
          title: 'Stale Competitive Battlecards & Competitor Release Monitoring Lag',
          summary:
              'Competitors ship pricing shifts, AI add-ons, and compliance badges quietly—leaving reps pitching outdated battlecards during live bake-offs.',
          detailedExplanation:
              'Software markets shift fast. When a rival restructures seat pricing, launches a headline integration, or quietly drops a key feature limitation, sales reps often hear about it first from a skeptical buyer mid-evaluation. Because marketing updates static Notion battlecards only sporadically, competitive messaging falls stale within weeks.',
          currentWorkflow:
              'PMMs bookmark competitor blogs and pricing pages manually, occasionally dump links into a #competitive Slack channel, and scramble to refresh slide battlecards only after losing a high-profile head-to-head deal.',
          rootCause:
              'External competitor signal monitoring (changelogs, pricing pages, review themes, job posts) is manual and disconnected from live CRM loss notes and battlecard updates.',
          businessImpact:
              'Leaves sales reps caught flat-footed during late-stage competitive objections and delays strategic pricing or positioning responses.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.weekly,
          category: 'Competitive Intelligence',
          solution: ToolSolution(
            toolName: 'BattleCard Watch',
            tagline: 'Automated competitor change monitoring mapped directly to live sales battlecards.',
            problemItSolves:
                'Keeps competitive messaging, pricing comparisons, and objection talk-tracks continuously current without endless manual page checking.',
            targetUsers: [
              'Product Marketing Managers',
              'Account Executives',
              'Solutions Engineers',
              'Product Strategy Leads',
            ],
            mainObjective:
              'Monitor public competitor updates alongside internal win/loss mentions so reps always carry accurate, concise talk-tracks into live evaluations.',
            howItWorks: [
              'Track competitor pricing pages, changelogs, status pages, help docs, security pages, and public review themes.',
              'Filter cosmetic wording edits from meaningful product, pricing, or positioning shifts.',
              'Combine public updates with anonymized win/loss call mentions extracted from internal CRM transcripts.',
              'Draft concise battlecard delta updates (what changed, why it matters, fair objection response) for PMM sign-off.',
              'Surface competitor-specific objection cards inside CRM opportunities automatically when tagged.',
            ],
            keyFeatures: [
              'Signal-filtered monitoring of competitor pricing, changelogs, and docs',
              'Integration of real internal win/loss objection themes from call transcripts',
              'Concise, non-hyperbolic battlecard updater with human approval workflow',
              'CRM-embedded talk-track cards triggered by competitor tags',
            ],
            requiredInputData: [
              'Approved list of competitor public URLs (pricing, changelog, docs, reviews)',
              'Existing internal battlecard library',
              'Internal CRM competitor tags and anonymized call-transcript snippets',
            ],
            processingLogic: [
              'Diff periodically captured public pages semantically to ignore layout/marketing noise.',
              'Cluster recurring competitor praise or pain points across call logs and public reviews.',
              'Generate concise delta updates ready for one-click battlecard publication.',
            ],
            expectedOutput: [
              'Weekly signal-only competitive briefing for GTM and product leadership',
              'Always-fresh, approval-gated battlecards embedded in the CRM',
              'Quarterly win/loss theme tracker pairing external shifts with deal outcomes',
            ],
            aiCapabilities:
                'Performs semantic diffing on pricing and changelog pages to catch real packaging shifts, and synthesizes unbiased objection-handling guidance backed by verified evidence links.',
            thirdPartyIntegrations: [
              'Salesforce / HubSpot',
              'Gong / Chorus Call Insights',
              'Notion / Confluence / Highspot',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Better rep preparedness during late-stage head-to-head evaluations',
              'Earlier strategic awareness of competitor pricing or packaging pivots',
              'Less time wasted by PMMs manually checking dozens of rival websites',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python Web Monitor',
              'LLM Semantic Diffing',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'ITS-MKT-05',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.marketing,
          title: 'Fragmented Webinar, Docs-Search & Trial Nurture Lead Qualification',
          summary:
              'High-intent technical attendees, sandbox testers, and solution-page readers get dumped into generic email blasts instead of receiving relevant, timing-aware follow-up.',
          detailedExplanation:
              'Software marketing generates diverse inbound signals—technical webinar Q&A questions, whitepaper downloads, interactive calculator uses, and docs searches on enterprise SSO or audit logs. Treating a student downloading a glossary the same as an architect asking about VPC peering during a webinar floods SDRs with low-fit leads while ignoring urgent buyers.',
          currentWorkflow:
              'Marketing ops imports CSV webinar lists into HubSpot, scores everyone uniformly with blunt point rules (e.g., +10 per email click), pushes huge unprioritized MQL queues to SDRs, and enrolls everyone in identical drip sequences.',
          rootCause:
              'Lead qualification relies on shallow activity counts rather than semantic intent cues, role/company fit, and tailored technical nurture tracks.',
          businessImpact:
              'Burns SDR outbound effort on poor-fit leads, annoys technical prospects with irrelevant generic sales emails, and lowers demo conversion from warm events.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.daily,
          category: 'Demand Generation',
          solution: ToolSolution(
            toolName: 'IntentRoute Demand',
            tagline: 'Context-aware technical lead qualification and personalized follow-up tracks.',
            problemItSolves:
                'Separates genuine buying-committee technical intent from passive student/bot traffic and tailors follow-up cleanly.',
            targetUsers: [
              'Demand Generation Managers',
              'Marketing Operations',
              'SDR / BDR Managers',
            ],
            mainObjective:
              'Enrich and interpret inbound marketing interactions accurately so reps engage real buying intent while prospects get genuinely helpful follow-up.',
            howItWorks: [
              'Ingest webinar Q&A logs, form notes, docs-search topics, asset downloads, and trial actions.',
              'Enrich firmographic fit (company size, industry, tech stack) and filter personal/student/bot noise.',
              'Analyze actual text intent from webinar questions and demo form comments.',
              'Route high-intent enterprise fit leads straight to SDRs with concise context; send others role-matched technical nurture guides.',
            ],
            keyFeatures: [
              'Intent interpretation of webinar Q&A questions and open-text form fields',
              'Firmographic + stack-fit filtering separating real buyers from non-ICP traffic',
              'Dynamic nurture track assignment tailored to expressed technical topic',
              'SDR handoff cards explaining exact question or page that triggered routing',
            ],
            requiredInputData: [
              'Webinar/event attendee logs and Q&A transcripts',
              'Marketing automation form submissions and web engagement feeds',
              'ICP firmographic rules and approved technical content library',
            ],
            processingLogic: [
              'Enrich email domains and exclude spam, competitor, or non-ICP entries.',
              'Classify semantic buying intent vs. passive learning from interaction text and depth.',
              'Match qualified records to either live SDR routing or topic-specific nurture assets.',
            ],
            expectedOutput: [
              'Smaller, higher-signal SDR follow-up queue with clear engagement context',
              'Personalized post-webinar recap emails answering the exact theme asked',
              'Conversion tracking comparing routed intent cohorts',
            ],
            aiCapabilities:
                'Reads unstructured webinar Q&A questions and demo-form notes to detect specific enterprise signals (compliance, migration, scale) and match genuinely helpful follow-up content.',
            thirdPartyIntegrations: [
              'HubSpot / Marketo / Salesforce',
              'Zoom Webinars / Goldcast',
              'Clearbit / Clay / Apollo Enrichment',
            ],
            expectedBusinessImpact: [
              'Higher SDR focus on real enterprise-fit technical inquiries',
              'More respectful, relevant follow-up appreciated by technical evaluators',
              'Better conversion from expensive webinars and technical workshops',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM Intent Classifier',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'it-software-operations',
      industryId: 'it-software',
      type: DepartmentType.operations,
      overview:
          'IT, SRE, Support, and Platform Operations teams keep cloud services reliable, close incident follow-ups cleanly, rein in sprawling SaaS seat spend, and manage smooth microservice releases.',
      problems: [
        BusinessProblem(
          id: 'ITS-OPS-01',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.operations,
          title: 'On-Call Alert Fatigue, Flaky Thresholds & Noisy Escalation Routing',
          summary:
              'Unrelated alert storms, auto-resolving blips, and stale routing rules wake engineers repeatedly with duplicate pages—masking genuine production outages.',
          detailedExplanation:
              'As microservice architectures grow, teams layer dozens of monitoring thresholds across Datadog, Prometheus, and CloudWatch without pruning noisy rules. A single upstream database hiccup triggers dozens of cascading alerts across dependent services, hammering the wrong squad’s pager and training engineers to mute or dismiss notifications.',
          currentWorkflow:
              'On-call engineers receive floods of duplicate Slack and pager pings, manually open three observability tabs to hunt the common upstream cause, silence flapping monitors temporarily, and rarely tune thresholds back after recovery.',
          rootCause:
              'Static symptom-based thresholds fire independently with no event correlation, flap suppression, or automated ownership lookup.',
          businessImpact:
              'Slows true incident diagnosis during high-severity outages, fuels on-call exhaustion and attrition, and wastes hours on non-actionable middle-of-the-night pages.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.continuous,
          category: 'Incident Response',
          solution: ToolSolution(
            toolName: 'AlertCalm SRE',
            tagline: 'Intelligent alert correlation, flap suppression, and context-rich incident routing.',
            problemItSolves:
                'Collapses cascading alert storms into single root-correlated incidents delivered to the actual owning team with diagnostic context.',
            targetUsers: [
              'Site Reliability Engineers (SREs)',
              'On-Call Software Engineers',
              'Engineering Managers',
            ],
            mainObjective:
                'Cut non-actionable alert noise sharply while enriching genuine pages with recent deploy diffs, dependency maps, and likely blast radius.',
            howItWorks: [
              'Ingest raw alerts from observability platforms alongside recent deploy logs and service dependency graphs.',
              'Correlate simultaneous alerts occurring across upstream/downstream services into one unified incident.',
              'Auto-suppress known transient flaps and route low-urgency warnings to business-hours tickets instead of wake-up pages.',
              'Attach probable root-cause hints (recent deploy, config change, quota limit) directly inside the incident Slack thread.',
              'Recommend weekly threshold cleanups for the noisiest repeat-offender monitors.',
            ],
            keyFeatures: [
              'Topology- and time-window-based alert storm deduplication',
              'Auto-enrichment attaching recent PRs/deploys and affected customer tier',
              'Weekly noisy-monitor pruning report separating flapping rules from real risks',
              'Dynamic routing matched to live service ownership catalogs',
            ],
            requiredInputData: [
              'Alert webhook streams (Datadog, Prometheus, CloudWatch, Grafana)',
              'Service dependency graph and ownership catalog (Backstage/YAML)',
              'CI/CD deployment and feature-flag change events',
            ],
            processingLogic: [
              'Cluster correlated alert payloads across shared service topology and tight time windows.',
              'Score actionability from historical auto-resolve rates and severity policy.',
              'Link incident onset timing against recent deploys, infra changes, or traffic spikes.',
            ],
            expectedOutput: [
              'Single consolidated incident card replacing dozens of noisy pages',
              'Immediate diagnostic summary pointing at likely upstream changes',
              'Prioritized weekly alert-hygiene tuning queue',
            ],
            aiCapabilities:
                'Correlates semantically and topologically related alerts across heterogeneous monitoring tools and summarizes probable causal links against recent deployments and runbooks.',
            thirdPartyIntegrations: [
              'PagerDuty / Opsgenie / Incident.io',
              'Datadog / Prometheus / CloudWatch',
              'GitHub Actions / LaunchDarkly',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Calmer on-call rotations with far fewer non-actionable duplicate wake-ups',
              'Faster initial triage during genuine customer-impacting outages',
              'Continuous pruning of stale, flapping monitoring thresholds',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Go / Python Stream Processor',
              'Correlation Engine + LLM Triage',
              'PostgreSQL / TimescaleDB',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'ITS-OPS-02',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.operations,
          title: 'Incident Postmortem Action-Item Drift & Recurring Root-Cause Regressions',
          summary:
              'Teams write thoughtful blameless postmortems after major outages, yet preventive action items sink into backlog purgatory—causing the same failure class months later.',
          detailedExplanation:
              'Incident reviews reliably identify structural fixes: missing retry backoff, absent circuit breakers, brittle migration locks, or stale runbooks. However, once service stabilizes and roadmap pressure resumes, those follow-up tasks lose priority, get orphaned across Jira/Linear boards, and go unverified—leaving organizations trapped solving identical incidents repeatedly.',
          currentWorkflow:
              'After an outage, an engineer writes a Google Doc/Notion postmortem by hand, pastes bulleted action items, manually copies a few into Jira, and rarely tracks completion or checks if a similar root cause already appeared in past reviews.',
          rootCause:
              'Postmortem drafting, action-item SLA tracking, and historical incident pattern memory are disconnected manual documentation habits.',
          businessImpact:
              'Repeats preventable customer-facing outages, erodes SLA credibility with enterprise buyers, and squanders the learning value of tough incident recoveries.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Reliability & Governance',
          solution: ToolSolution(
            toolName: 'PostmortemLoop',
            tagline: 'Automated incident timelines, recurring-cause detection, and action-item closure.',
            problemItSolves:
                'Turns incident Slack channels into crisp blameless postmortems and keeps preventive fixes from quietly dying in backlogs.',
            targetUsers: [
              'SRE & Platform Leads',
              'Engineering Managers',
              'Incident Commanders',
              'VP of Engineering',
            ],
            mainObjective:
              'Automate timeline reconstruction, link new outages to prior root causes, and track critical reliability fixes straight through to verified completion.',
            howItWorks: [
              'Ingest incident Slack channels, alert logs, status-page updates, and deploy timestamps.',
              'Draft a structured, blameless postmortem timeline separating detection, mitigation, and recovery.',
              'Semantic-search prior postmortems to flag recurring failure modes or unfinished earlier fixes.',
              'Create linked Jira/Linear remediation tickets with owners, severity tiers, and realistic review dates.',
              'Surface overdue critical action items inside weekly engineering leadership reviews.',
            ],
            keyFeatures: [
              'One-click timeline builder from incident Slack channels and alerts',
              'Historical regression detector flagging repeat root-cause patterns',
              'Bi-directional Jira/Linear ticket sync enforcing action-item closure visibility',
              'Customer-safe external RFO (Reason for Outage) summary draft generator',
            ],
            requiredInputData: [
              'Incident channel chat transcripts, timestamps, and alert events',
              'Archive of past postmortem documents',
              'Issue-tracker remediation tickets and linked PR status',
            ],
            processingLogic: [
              'Extract milestone events (trigger, ack, mitigation, resolution) into chronological timelines.',
              'Compare new contributing factors against historical incident embeddings.',
              'Track open vs. completed remediation SLAs and escalate stalled critical items.',
            ],
            expectedOutput: [
              'Draft blameless internal postmortem plus customer-facing RFO summary',
              'Linked, owned remediation tickets with recurrence context',
              'Reliability follow-through scorecard for engineering leadership',
            ],
            aiCapabilities:
                'Distills sprawling incident-war-room Slack channels into factual, blameless timelines and flags semantic matches to earlier outages even when worded differently.',
            thirdPartyIntegrations: [
              'Slack / Microsoft Teams',
              'Linear / Jira',
              'Notion / Confluence',
              'Incident.io / PagerDuty',
            ],
            expectedBusinessImpact: [
              'Drastically less manual time assembling timelines after exhausting outages',
              'Fewer repeat incidents caused by abandoned preventive action items',
              'Faster, clearer customer-ready RFO updates for enterprise accounts',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM Timeline & Pattern Matcher',
              'PostgreSQL / pgvector',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'ITS-OPS-03',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.operations,
          title: 'SaaS License Sprawl, Zombie Seats & Shadow-IT Renewal Surprises',
          summary:
              'Unmonitored department credit-card signups, auto-renewing annual contracts, and paid seats assigned to inactive or departed staff quietly inflate recurring software spend.',
          detailedExplanation:
              'Teams quickly swipe corporate cards for overlapping analytics, design, AI, and project-tracking tools. Without consolidated tracking across SSO logs, expense feeds, and vendor renewal clauses, IT discovers redundant subscriptions only after hefty annual auto-renewals hit—while departed or role-shifted employees retain expensive pro-tier seats indefinitely.',
          currentWorkflow:
              'Once a year before budgeting, IT and Finance export credit-card CSVs, ask department heads in spreadsheets who still uses each tool, miss short opt-out windows buried in PDF contracts, and manually deprovision inactive seats one portal at a time.',
          rootCause:
              'Purchasing cards, SSO login telemetry, HR offboarding statuses, and vendor renewal notices live in siloed systems.',
          businessImpact:
              'Locks up avoidable recurring operating budget in unused seats and overlapping apps while expanding shadow-IT data-security exposure.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'IT Asset Management',
          solution: ToolSolution(
            toolName: 'SaaSReclaim Ops',
            tagline: 'Shadow-IT discovery, idle-seat reclamation, and contract renewal tracking.',
            problemItSolves:
                'Eliminates surprise auto-renewals, overlapping app purchases, and paid seats left idle across fast-growing teams.',
            targetUsers: [
              'IT Directors & Admins',
              'Finance / Procurement Leads',
              'Department Budget Owners',
            ],
            mainObjective:
              'Maintain a live inventory of every paid and shadow SaaS app, reclaim inactive seats automatically, and surface renewal opt-out windows well in advance.',
            howItWorks: [
              'Ingest SSO logins (Okta/Entra/Google), corporate-card transactions, AP bills, and OAuth app grants.',
              'Flag newly discovered shadow-IT tools and overlapping category duplicates (e.g., three whiteboard or screen-record tools).',
              'Identify zero-activity or downgraded-role seats and check with owners on Slack before reclaiming licenses.',
              'Extract contract renewal dates, auto-renewal traps, and notice deadlines directly from uploaded vendor PDFs.',
              'Alert procurement and IT owners ahead of notice windows with actual active-usage data for rightsizing negotiations.',
            ],
            keyFeatures: [
              'Automated shadow-IT discovery spanning card spend and OAuth grants',
              'Slack-based self-service confirmation workflow for reclaiming idle paid seats',
              'Renewal-calendar radar tracking exact non-renewal notice deadlines',
              'Redundancy grouping highlighting overlapping tools across squads',
            ],
            requiredInputData: [
              'Corporate card feeds, AP ledger lines, and vendor PDF contracts',
              'SSO authentication logs and SaaS seat-level usage APIs',
              'Active HR directory separating current vs. departed employees',
            ],
            processingLogic: [
              'Normalize messy bank merchant strings into canonical SaaS vendor names.',
              'Cross-reference paid seat rosters against SSO/app last-active timestamps and HR status.',
              'Compute upcoming notice deadlines and rank optimization opportunities by annual spend.',
            ],
            expectedOutput: [
              'Unified SaaS spend and active-usage inventory',
              'Automated idle-seat downgrade and reclamation queue',
              'Negotiation-ready renewal brief showing actual utilization before calls',
            ],
            aiCapabilities:
                'Matches cryptic credit-card merchant descriptors to actual software products and parses tricky auto-renewal notice clauses out of multi-page vendor order forms.',
            thirdPartyIntegrations: [
              'Okta / Google Workspace / Entra ID',
              'Ramp / Brex / NetSuite / QuickBooks',
              'Slack',
            ],
            expectedBusinessImpact: [
              'Elimination of surprise auto-renewals and missed opt-out notice dates',
              'Cleaner consolidation of redundant shadow-IT tools across departments',
              'Stronger leverage during annual vendor renewals backed by true usage counts',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Document & Merchant Parser',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
        BusinessProblem(
          id: 'ITS-OPS-04',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.operations,
          title: 'Tier-1/Tier-2 Technical Support Escalation Loops Without Log Context',
          summary:
              'Customer tickets bounce repeatedly between support and engineering because escalations arrive missing request IDs, tenant configs, error traces, or reproduction steps.',
          detailedExplanation:
              'Technical B2B products receive nuanced bug reports involving webhooks, SSO certificates, SDK versions, and API payloads. When front-line agents forward vague summaries ("customer says exports fail") straight into engineering Slack or Jira, engineers lose hours pinging back and forth for missing logs, timestamps, and account IDs—stalling customer resolution and disrupting sprint focus.',
          currentWorkflow:
              'Support agents paste customer emails into Jira escalation tickets; engineers ask for tenant ID, browser version, or API request IDs; agents relay questions back to the customer; and days pass before the actual bug even gets reproduced.',
          rootCause:
              'Support ticketing lacks automated diagnostic enrichment linking customer tickets to tenant logs, recent errors, version info, and reproduction checklists.',
          businessImpact:
              'Stretches ticket resolution times for paying customers, distracts product engineers with incomplete escalations, and degrades CSAT during critical integrations.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.daily,
          category: 'Technical Support',
          solution: ToolSolution(
            toolName: 'EscalationPrep AI',
            tagline: 'Auto-enriches technical support tickets with logs, traces, and repro context.',
            problemItSolves:
                'Stops vague ping-pong escalations by packaging complete tenant diagnostics before a ticket ever hits engineering.',
            targetUsers: [
              'Technical Support Engineers',
              'Customer Escalation Managers',
              'Product Engineers on Support Rotation',
            ],
            mainObjective:
              'Enrich incoming technical tickets automatically with relevant tenant logs, version metadata, known-issue matches, and structured repro briefs.',
            howItWorks: [
              'Read incoming Zendesk/Intercom/Linear tickets and detect technical clues (error codes, endpoints, tenant email).',
              'Match known open bugs, recent incident notices, and docs solutions to resolve repeat issues immediately at Tier-1.',
              'For true escalations, query read-only telemetry (recent 4xx/5xx traces, SDK version, feature flags) scoped to the affected tenant.',
              'If crucial context is still missing, prompt the customer politely once with targeted diagnostic questions.',
              'Generate a clean engineering-ready bug ticket linking exact trace IDs, repro steps, and customer-tier urgency.',
            ],
            keyFeatures: [
              'Automated known-issue and recent-deploy correlation before escalating',
              'Read-only diagnostic bundle pulling tenant flags, SDK versions, and matching error logs',
              'Guided Tier-1 missing-info checklist cutting back-and-forth customer replies',
              'Clean one-click Zendesk/Intercom-to-Linear/Jira handoff packet',
            ],
            requiredInputData: [
              'Support ticket streams and attached logs/screenshots',
              'Read-only tenant telemetry, error traces, and feature-flag state',
              'Open bug tracker issues and docs knowledge base',
            ],
            processingLogic: [
              'Extract structured technical entities (error codes, HTTP routes, timestamps, tenant IDs).',
              'Check similarity against known active bugs and recent release changes.',
              'Fetch bounded diagnostic snapshots strictly respecting customer data privacy rules.',
            ],
            expectedOutput: [
              'Verified known-issue match for instant Tier-1 resolution',
              'Fully enriched engineering escalation ticket ready to debug immediately',
              'Weekly product-bug cluster digest showing top support-generating defects',
            ],
            aiCapabilities:
                'Extracts error clues from messy pasted logs and screenshots, matches semantically similar open bugs, and drafts precise reproduction summaries anchored in fetched trace evidence.',
            thirdPartyIntegrations: [
              'Zendesk / Intercom / Plain',
              'Linear / Jira',
              'Sentry / Datadog / Logtail',
              'LaunchDarkly',
            ],
            expectedBusinessImpact: [
              'Fewer ping-pong clarification cycles between support and engineering',
              'Faster root-cause resolution on complex enterprise integration tickets',
              'Better visibility into which recurring defects drain support bandwidth',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Diagnostic Connector Layer',
              'LLM Ticket Synthesizer',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-customer-support',
          ),
        ),
        BusinessProblem(
          id: 'ITS-OPS-05',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.operations,
          title: 'Manual Change-Window Readiness & Deployment Dependency Checks',
          summary:
              'Coordinated releases across interdependent microservices, schema migrations, and feature flags still rely on Slack checklists—causing subtle rollout ordering mistakes.',
          detailedExplanation:
              'Even mature CI/CD shops coordinate complex changes manually when database migrations, API schema updates, worker queues, SDK releases, and mobile client constraints intersect. Skipping a backward-compatibility check, forgetting a flag ramp rule, or deploying during an active customer maintenance blackout can trigger avoidable rollbacks and degraded uptime.',
          currentWorkflow:
              'Release leads paste bullet lists into #releases Slack channels asking owners to confirm tests, migration safety, rollback steps, and staging verification—often approving go-lives without verifying cross-service dependencies programmatically.',
          rootCause:
              'Deployment readiness checks remain informal human checklists separated from live repo diffs, migration analyzers, and active incident/freeze calendars.',
          businessImpact:
              'Introduces avoidable rollback incidents, stretches late-night deploy windows, and slows engineering confidence when shipping coordinated changes.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.weekly,
          category: 'Release Engineering',
          solution: ToolSolution(
            toolName: 'ReleaseGate Check',
            tagline: 'Automated pre-deploy readiness checks for migrations, flags, and freeze windows.',
            problemItSolves:
                'Replaces error-prone Slack release checklists with automated dependency and risk verification before shipping.',
            targetUsers: [
              'Release Managers',
              'Platform / DevOps Engineers',
              'Backend & SRE Leads',
            ],
            mainObjective:
              'Verify every risky deployment aspect—schema compatibility, flag state, active incidents, and rollback steps—automatically prior to production promotion.',
            howItWorks: [
              'Inspect pending release PR diffs, database migration scripts, and OpenAPI/gRPC schema changes.',
              'Flag destructive migrations, breaking API edits, missing rollback scripts, or cross-service version ordering risks.',
              'Cross-check active high-severity incidents, peak-traffic windows, and enterprise customer change freezes.',
              'Deliver a clean go/no-go readiness card inside GitHub/Slack requiring explicit owner sign-off only on flagged risks.',
              'Record immutable release-approval evidence aligned with SOC 2 change-management controls.',
            ],
            keyFeatures: [
              'Automated schema- and migration-compatibility linter across linked services',
              'Active-incident and customer freeze-window safety gate',
              'Ordered rollout checklist sequencing migrations, workers, and feature flags',
              'Immutable SOC 2 change-management approval audit log',
            ],
            requiredInputData: [
              'Pending release PR diffs, migration files, and API contract schemas',
              'Service dependency mapping and feature-flag state',
              'Active incident feeds and customer maintenance/freeze calendars',
            ],
            processingLogic: [
              'Run static/AST checks on DB migrations and API specs to catch breaking edits.',
              'Evaluate calendar freeze rules and active severity-1 incident locks.',
              'Assemble risk-tiered approval checklist and archive signed release record.',
            ],
            expectedOutput: [
              'Clear pre-release go/no-go checklist embedded in PRs and Slack',
              'Exact dependency-safe rollout sequence for multi-service launches',
              'Audit-ready change-management compliance trail',
            ],
            aiCapabilities:
                'Optional helper summarizes multi-PR release diffs into concise risk notes highlighting subtle behavioral impacts and suggesting targeted canary monitoring queries.',
            thirdPartyIntegrations: [
              'GitHub Actions / GitLab CI / ArgoCD',
              'LaunchDarkly / Statsig',
              'PagerDuty / Incident.io',
              'Slack / Vanta',
            ],
            expectedBusinessImpact: [
              'Fewer avoidable rollbacks triggered by migration or ordering oversights',
              'Faster, calmer release approvals anchored in objective checks',
              'Automated evidence satisfying SOC 2 change-management audits',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Go / Python Webhook Service',
              'Static Schema Analyzers',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'it-software-finance',
      industryId: 'it-software',
      type: DepartmentType.finance,
      overview:
          'Software finance and FinOps teams manage volatile multi-tenant cloud infrastructure spend, accurate usage-based metering, ASC 606 revenue schedules, renewal retention forecasting, and vendor commit tracking.',
      problems: [
        BusinessProblem(
          id: 'ITS-FIN-01',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.finance,
          title: 'Cloud Cost Spike Attribution Gaps Across Tenants, Features & Environments',
          summary:
              'AWS, GCP, or Azure bills surge unexpectedly—often driven by LLM tokens, runaway queries, or one heavy tenant—yet finance and engineering cannot quickly trace which feature or customer caused the spike.',
          detailedExplanation:
              'Modern SaaS margins depend directly on unit cloud economics. Yet raw cloud bills list opaque resource IDs (EC2 nodes, BigQuery bytes, NAT gateways, GPU endpoints, LLM API tokens) rather than business dimensions like tenant ID, product feature, or pricing tier. By the time a monthly invoice shocks the CFO, weeks of inefficient compute or underpriced enterprise usage have already burned cash.',
          currentWorkflow:
              'Finance notices a jump in the monthly cloud invoice, forwards PDFs to the CTO, and engineers spend days digging through billing exports and incomplete resource tags trying to guess which deploy or heavy tenant triggered the surge.',
          rootCause:
              'Cloud metering, LLM/API token usage, and shared multi-tenant Kubernetes resources lack automated unit-cost allocation tied to product features and customer accounts.',
          businessImpact:
              'Erodes gross margins silently, leaves high-cost "whale" tenants severely underpriced, and sparks reactive cost-cutting fire drills.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.daily,
          category: 'FinOps & Cloud Spend',
          solution: ToolSolution(
            toolName: 'UnitCost FinOps',
            tagline: 'Real-time cloud and AI spend attributed down to tenant, feature, and deploy.',
            problemItSolves:
                'Turns opaque monthly cloud invoices into daily, actionable unit-economics alerts tied directly to customers and features.',
            targetUsers: [
              'VP of Finance / CFO',
              'FinOps Engineers',
              'CTOs & Platform Leads',
              'Product Pricing Managers',
            ],
            mainObjective:
              'Detect abnormal cloud or AI-token spend spikes within hours and attribute shared infrastructure costs accurately to tenants, features, and pricing tiers.',
            howItWorks: [
              'Ingest daily cloud billing exports (AWS CUR, GCP Billing, Azure), Kubernetes metrics, observability logs, and LLM/API token bills.',
              'Allocate shared compute, storage, egress, and AI-token pools using live telemetry weights down to tenant ID and feature tag.',
              'Detect anomalous spend surges immediately and correlate timing with recent deploys, config changes, or tenant traffic bursts.',
              'Compare allocated cost-to-serve per customer against subscription revenue to expose negative-margin accounts.',
              'Deliver plain-English weekly optimization playbooks (rightsizing, idle environments, caching, pricing-tier adjustments).',
            ],
            keyFeatures: [
              'Multi-tenant shared-resource allocation spanning cloud, DB, and AI token spend',
              'Anomaly alerts linked directly to correlated deploys or surging tenant IDs',
              'Customer gross-margin leaderboard pairing revenue with true cost-to-serve',
              'Pricing-model simulator testing usage-cap impacts before renewals',
            ],
            requiredInputData: [
              'Cloud billing exports (AWS CUR / GCP BigQuery / Azure Cost)',
              'Kubernetes / OpenTelemetry tenant and feature usage logs',
              'LLM/third-party API metered spend logs',
              'CRM/billing customer revenue per account',
            ],
            processingLogic: [
              'Normalize heterogeneous hourly cloud and API usage records into a unified ledger.',
              'Distribute untagged shared pools proportionally using active request/compute telemetry.',
              'Run rolling anomaly detection and match inflection timestamps against deploy logs.',
            ],
            expectedOutput: [
              'Daily anomaly Slack alert naming exact service, deploy, and tenant driver',
              'Tenant-level gross-margin report informing enterprise renewal pricing',
              'Prioritized rightsizing and caching backlog for engineering',
            ],
            aiCapabilities:
                'Forecasts end-of-month cloud spend from live velocity, isolates root-cause spike combinations across deploys and tenants, and drafts plain-English cost-driver briefs for finance and engineering.',
            thirdPartyIntegrations: [
              'AWS CUR / GCP Billing / Azure Cost Management',
              'OpenTelemetry / Datadog / Kubecost',
              'OpenAI / Anthropic / Vertex Usage APIs',
              'Stripe / Chargebee / Salesforce',
            ],
            expectedBusinessImpact: [
              'Catch runaway cloud queries, misconfigured autoscaling, or token spikes before month-end',
              'Clear tenant-level margin visibility supporting smarter enterprise pricing',
              'Shared accountability between engineering product choices and gross margin',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python Analytics & Anomaly API',
              'ClickHouse / DuckDB / PostgreSQL',
              'Cloud Billing Connectors',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'ITS-FIN-02',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.finance,
          title: 'Usage-Based Billing Metering Discrepancies & Entitlement Drift',
          summary:
              'Hybrid SaaS models combining base subscriptions with metered seats, API calls, or AI credits suffer late metering drops, duplicate events, and invoice disputes.',
          detailedExplanation:
              'Software pricing has shifted from simple flat seats to hybrid tiers—base platform fees plus usage credits, tracked contacts, storage GBs, or API calls. When raw product usage events hit billing pipelines with delayed retries, duplicate records, timezone edge mismatches, or custom enterprise overage exceptions, customers receive inaccurate invoices that undermine trust and slow cash collection.',
          currentWorkflow:
              'At month-end, finance asks engineering to re-run ad-hoc SQL queries, manually reconciles CSV usage dumps against contracted rate tables and free-allowance caps, sends draft invoices to account owners for eyeball checks, and issues credit memos after customers dispute spikes.',
          rootCause:
              'Product event ingestion, contracted customer entitlement caps, and billing-engine invoicing lack automated pre-bill reconciliation and idempotent metering validation.',
          businessImpact:
              'Leaks billable overage revenue when events drop, damages customer trust through billing mistakes, and creates tedious month-end rework for both finance and engineering.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'Billing Operations',
          solution: ToolSolution(
            toolName: 'MeterGuard Billing',
            tagline: 'Automated usage-event reconciliation and pre-invoice entitlement verification.',
            problemItSolves:
                'Catches dropped events, duplicates, and rate-tier mismatches before usage-based SaaS invoices go out to customers.',
            targetUsers: [
              'Billing Operations Analysts',
              'Finance Controllers',
              'Platform Billing Engineers',
              'RevOps Leads',
            ],
            mainObjective:
              'Validate every metered event batch against contractual rate cards and product logs so generated invoices are accurate, transparent, and dispute-free.',
            howItWorks: [
              'Cross-check raw product metering events against aggregated records staged in the billing engine.',
              'Flag missing event windows, duplicate idempotency keys, timezone cut-off mismatches, and unmapped tenant IDs.',
              'Verify applied free-allowance caps, tiered volume breaks, and custom enterprise ramp/discount exceptions.',
              'Generate a pre-bill anomaly report flagging invoices swinging sharply compared to trailing customer history.',
              'Attach transparent customer-facing usage-breakdown exhibits directly alongside issued invoices.',
            ],
            keyFeatures: [
              'Automated dual-source reconciliation (product logs vs. billing meter aggregates)',
              'Contractual entitlement verifier checking free tiers, ramps, and minimum commits',
              'Pre-bill outlier alerts stopping erroneous spike invoices before delivery',
              'Clear itemized usage exhibits reducing customer support billing tickets',
            ],
            requiredInputData: [
              'Raw product usage/metering streams and billing-engine staged usage',
              'Contracted customer entitlement tiers, committed minimums, and overage prices',
              'Prior billing-cycle baseline summaries',
            ],
            processingLogic: [
              'Reconcile event counts and sums by tenant, metric, and UTC billing-period boundary.',
              'Detect missing ingestion intervals, duplicate IDs, and orphaned test-tenant events.',
              'Simulate invoice totals against contract rules and compare delta against historical bands.',
            ],
            expectedOutput: [
              'Pre-bill green/red reconciliation report per customer invoice',
              'Root-cause discrepancy log linking exact event drops or rule errors',
              'Transparent, audit-ready customer usage summary exhibit',
            ],
            aiCapabilities:
                'Extracts custom overage and commitment terms from unstructured order-form PDFs to validate against live billing rules and flags anomalous customer billing swings early.',
            thirdPartyIntegrations: [
              'Stripe Billing / Orb / Lago / Metronome',
              'Snowflake / BigQuery / Kafka',
              'NetSuite / Sage Intacct',
            ],
            expectedBusinessImpact: [
              'Fewer embarrassing invoice disputes and retroactive credit memos',
              'Reliable capture of legitimate billable overages across hybrid pricing plans',
              'Faster monthly billing close with less ad-hoc SQL rescue work for engineers',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Metering Reconciliation Engine',
              'PostgreSQL / ClickHouse',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
        BusinessProblem(
          id: 'ITS-FIN-03',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.finance,
          title: 'ASC 606 Revenue Recognition Reconciliation Across Multi-Element Contracts',
          summary:
              'Bundling SaaS subscriptions, onboarding fees, usage commits, mid-term upgrades, and multi-year ramps turns manual spreadsheet ASC 606 schedules into audit-season bottlenecks.',
          detailedExplanation:
              'Enterprise software deals routinely mix recurring licenses, one-time implementation services, usage drawdowns, proration upgrades, and carve-out concessions. Recognizing revenue accurately under ASC 606 requires allocating standalone selling prices (SSP), tracking distinct performance obligations, and recalculating deferred-revenue waterfalls on every contract modification—an error-prone ordeal inside linked Excel workbooks.',
          currentWorkflow:
              'Controllers read signed order-form PDFs line by line, manually type start/end dates and performance obligations into Excel waterfall sheets, re-check proration tweaks on mid-year upgrades, and spend painful weeks defending manual edits during annual financial audits.',
          rootCause:
              'Executed PDF contracts, CRM amendments, billing invoices, and ERP deferred-revenue schedules remain disconnected manual layers.',
          businessImpact:
              'Slows monthly financial close, heightens audit-adjustment risk, and distracts senior accounting talent from strategic forecasting.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'Revenue Accounting',
          solution: ToolSolution(
            toolName: 'RevRec Waterfall',
            tagline: 'Automated ASC 606 contract parsing, SSP allocation, and audit-ready schedules.',
            problemItSolves:
                'Removes fragile manual Excel waterfalls for complex multi-element, ramped, and amended enterprise SaaS contracts.',
            targetUsers: [
              'Controllers & Revenue Accountants',
              'CFO / VP of Finance',
              'External Audit Teams',
            ],
            mainObjective:
              'Extract contract obligations accurately from executed agreements, maintain automated ASC 606 waterfalls through amendments, and produce verifiable ERP journal entries.',
            howItWorks: [
              'Ingest signed order forms, MSAs, amendments, and CRM modification records.',
              'Extract performance obligations, ramp periods, service delivery dates, termination clauses, and payment terms with exact PDF citations.',
              'Apply configured SSP allocation rules and calculate deferred vs. recognized revenue schedules deterministically.',
              'Reconcile billing invoices, credit memos, and unbilled contract assets automatically every close.',
              'Archive versioned audit trails tying every journal line straight back to highlighted contract clauses.',
            ],
            keyFeatures: [
              'Source-cited extraction of multi-element terms, ramps, and cancellation clauses',
              'Deterministic ASC 606 waterfall engine handling upgrades, downgrades, and co-terming',
              'Automated deferred-revenue rollforward and billing-vs-revenue tie-out',
              'Audit-ready clause-to-journal traceability packet',
            ],
            requiredInputData: [
              'Executed PDF order forms, amendments, and credit memos',
              'SSP policy tables and revenue-recognition rulebook',
              'Invoicing ledger and ERP chart of accounts',
            ],
            processingLogic: [
              'Parse contractual clauses into structured obligation drafts awaiting accountant verification.',
              'Run exact calendar/daily proration and SSP allocation calculations deterministically.',
              'Generate balanced deferred/recognized journal entries and variance reconciliations.',
            ],
            expectedOutput: [
              'Verified monthly deferred-revenue rollforward and waterfall schedules',
              'Balanced ERP journal entry drafts ready for posting',
              'Highlighted PDF-to-journal audit support package',
            ],
            aiCapabilities:
                'Reads complex multi-page enterprise order forms and amendments to extract nuanced terms (termination-for-convenience, acceptance clauses, ramps) with clickable page citations while leaving all accounting math strictly deterministic.',
            thirdPartyIntegrations: [
              'NetSuite / Sage Intacct / QuickBooks / Puzzle',
              'Salesforce / DocuSign / Ironclad',
              'Stripe Billing / Chargebee',
            ],
            expectedBusinessImpact: [
              'Shorter, calmer monthly close with far fewer manual waterfall spreadsheet edits',
              'Lower audit-exception risk thanks to traceable clause-to-journal evidence',
              'Cleaner visibility into ARR, deferred balances, and unbilled contract assets',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Deterministic Accounting Engine',
              'Cited PDF Extraction',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
        BusinessProblem(
          id: 'ITS-FIN-04',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.finance,
          title: 'Unforecasted Renewal Churn, Contraction & Net-Dollar Retention Blind Spots',
          summary:
              'Finance forecasts rely on overly optimistic CRM renewal flags that miss silent usage decline, executive sponsor departures, and unresolved escalation clusters until notice arrives.',
          detailedExplanation:
              'For recurring-revenue software companies, net-dollar retention (NDR) moves valuation and cash runway. Yet sales and CS renewal ratings are often subjective ("green/yellow/red" updated hastily before board meetings). Without synthesizing actual active-seat utilization, champion job changes, support-ticket friction, and billing disputes into rolling forecasts, finance faces jarring surprise contractions at quarter close.',
          currentWorkflow:
              'FP&A teams export static renewal lists from CRM, multiply by historical average churn guesses, email CS leaders asking for gut-feel updates on large logos, and adjust cash forecasts reactively after non-renewal emails hit.',
          rootCause:
              'Renewal forecasting ignores objective leading health signals locked inside product telemetry, support queues, and executive stakeholder shifts.',
          businessImpact:
              'Undermines board and investor forecast credibility, stalls proactive save plays while accounts are still recoverable, and distorts hiring/runway planning.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.quarterly,
          category: 'FP&A & Forecasting',
          solution: ToolSolution(
            toolName: 'NDRPulse Forecast',
            tagline: 'Signal-grounded renewal, contraction, and NDR scenario forecasting.',
            problemItSolves:
                'Replaces subjective green/yellow/red guesses with objective retention risk signals blended directly into FP&A forecasts.',
            targetUsers: [
              'FP&A Leads & CFOs',
              'VP of Customer Success',
              'RevOps Directors',
            ],
            mainObjective:
              'Combine real usage, support, and stakeholder-stability signals to surface at-risk renewals early and model realistic NDR scenarios.',
            howItWorks: [
              'Ingest upcoming renewal cohorts alongside active-user trends, license utilization, open critical tickets, and billing disputes.',
              'Track key-champion departures or role shifts via approved contact enrichment.',
              'Score logo-level renewal, contraction, and expansion probabilities with transparent driver citations.',
              'Contrast signal-based forecasts against rep-submitted CRM stages to flag optimistic blind spots.',
              'Run scenario modeling across hiring, cash runway, and ARR cohorts.',
            ],
            keyFeatures: [
              'Driver-transparent renewal health scores citing usage drops or ticket spikes',
              'Side-by-side comparison of rep commit vs. telemetry-adjusted forecast',
              'Cohort-level contraction, churn, and expansion waterfall charts',
              'Early-warning save-play digest sent to CS months before notice windows',
            ],
            requiredInputData: [
              'CRM renewal calendar, ARR cohorts, and historical churn/expansion outcomes',
              'Product active-seat and core-feature utilization logs',
              'Support ticket severity counts, NPS, and open invoice disputes',
            ],
            processingLogic: [
              'Engineer rolling trend features (e.g., 60-day seat decline, rising critical escalations).',
              'Estimate calibrated renewal and contraction ranges calibrated to past cohorts.',
              'Aggregate logo probabilities into quarterly ARR and cash-flow sensitivity bands.',
            ],
            expectedOutput: [
              'Quarterly NDR forecast with clear upside, base, and downside bands',
              'Prioritized early-warning save list highlighting specific risk drivers',
              'Board-ready retention cohort waterfall report',
            ],
            aiCapabilities:
                'Detects compounding churn patterns across declining usage, rising escalations, and champion turnover, explaining clearly why each account’s risk band shifted.',
            thirdPartyIntegrations: [
              'Salesforce / HubSpot / Gainsight',
              'Snowflake / BigQuery / Amplitude',
              'Zendesk / Intercom',
              'Mosaic / Aleph / Excel',
            ],
            expectedBusinessImpact: [
              'More reliable ARR and cash-runway forecasting ahead of board cycles',
              'Earlier executive intervention on high-value at-risk renewals before notice windows close',
              'Clearer visibility linking product adoption trends directly to NDR',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python Forecasting Engine',
              'PostgreSQL / Analytics Warehouse',
              'Scenario Modeling Service',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'ITS-FIN-05',
          industryId: 'it-software',
          industryName: 'IT & Software',
          department: DepartmentType.finance,
          title: 'Vendor Contract Renewals, Cloud Commit-Tier Tracking & Procurement Approvals',
          summary:
              'Unmonitored annual cloud commits, minimum API bundles, and sprawling vendor quotes create frantic procurement bottlenecks or expensive unused commit shortfalls.',
          detailedExplanation:
              'Software companies routinely sign committed-spend discounts with cloud providers, observability platforms, CDNs, and data vendors. Tracking actual burn-down against annual commit balances across multiple subsidiaries, alongside vetting new vendor security/privacy/budget requests, creates messy email chains—resulting in either last-minute unused commit write-offs or unvetted purchases bypassing finance budgets.',
          currentWorkflow:
              'Procurement managers track vendor contracts in scattered spreadsheets, check cloud commit burn-down manually right before renewal quarter, and juggle Slack approval requests spanning Legal, InfoSec, IT, and Finance.',
          rootCause:
              'Intake requests, vendor contracts, live commit-burn telemetry, and multi-team approval gates lack one structured procurement workspace.',
          businessImpact:
              'Risks burning prepaid committed-spend balances unnecessarily, delays critical tooling purchases for engineering squads, and blurs forward cash forecasting.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.monthly,
          category: 'Procurement & AP',
          solution: ToolSolution(
            toolName: 'CommitProcure Hub',
            tagline: 'Structured vendor intake paired with live cloud and SaaS commit burn tracking.',
            problemItSolves:
                'Streamlines vendor purchase approvals while preventing costly unused annual commit shortfalls across cloud and infra vendors.',
            targetUsers: [
              'Procurement Managers',
              'FP&A & Finance Controllers',
              'VP of Engineering',
              'InfoSec & Legal Reviewers',
            ],
            mainObjective:
              'Coordinate every software purchase request seamlessly and track real burn pace against multi-year vendor commitments continuously.',
            howItWorks: [
              'Provide a single Slack/web intake form capturing vendor quote, business owner, budget code, and data-access scope.',
              'Route parallel reviews automatically to Budget/FP&A, InfoSec, Legal, and IT based on spend tier and data sensitivity.',
              'Parse signed vendor commits (minimum annual spend, overage rates, rollover limits, auto-renewal windows).',
              'Monitor actual monthly invoicing against contracted commit burn-down trajectories.',
              'Alert teams months early if spend is pacing under or above committed thresholds so renegotiation or reallocation happens calmly.',
            ],
            keyFeatures: [
              'Parallel multi-team intake routing (Finance, Legal, Security, IT)',
              'Live commit-burn pacing tracker for cloud, CDN, observability, and AI contracts',
              'Auto-extracted renewal notice alerts and price-uplift cap tracking',
              'Vendor quote comparison history grounding renewals in prior pricing',
            ],
            requiredInputData: [
              'Vendor order forms, quotes, and commit terms',
              'Monthly AP invoices and cloud marketplace drawdown feeds',
              'Departmental budget codes and approval-policy thresholds',
            ],
            processingLogic: [
              'Extract minimum commitments, drawdown schedules, and opt-out deadlines from PDFs.',
              'Track cumulative spend vs. straight-line and seasonal commit pace curves.',
              'Route new purchase requests dynamically based on cost and security risk tier.',
            ],
            expectedOutput: [
              'Transparent intake status tracker eliminating Slack "where is my approval?" chases',
              'Commit-burn dashboard flagging shortfall or overage risks early',
              'Audit-ready vendor purchase approval log tied to signed POs',
            ],
            aiCapabilities:
                'Extracts commitment schedules, rollover terms, and uplift caps directly from vendor PDF contracts and flags missing security/DPA clauses during intake triage.',
            thirdPartyIntegrations: [
              'NetSuite / Ramp / Brex / Coupa',
              'AWS/GCP Marketplace Billing',
              'Slack / Jira / Ironclad',
            ],
            expectedBusinessImpact: [
              'Fewer end-of-year surprises from under-utilized committed cloud or SaaS balances',
              'Predictable, transparent procurement approvals across engineering and finance',
              'Stronger renewal negotiation readiness grounded in clean historical spend',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Contract Extraction Engine',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
      ],
    ),
  ],
);
