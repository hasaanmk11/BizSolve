import '../../../shared/models/business_problem.dart';
import '../../../shared/models/department.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/industry.dart';
import '../../../shared/models/tool_solution.dart';

final Industry marketingAgenciesIndustry = const Industry(
  id: 'marketing-agencies',
  name: 'Marketing & Advertising Agencies',
  shortName: 'Agencies',
  tagline:
      'Protect billable margins, accelerate creative delivery, and turn past wins into repeatable agency growth.',
  description:
      'Creative, performance, media, and integrated agencies juggle razor-thin retainer margins, fast-turnaround pitches, contingent freelancer benches, multi-channel client approvals, and pass-through vendor billing. These 25 operational problems span talent capacity, new-business pitches, campaign delivery, and profitability controls.',
  businessOverview:
      'Agencies sell human expertise and creative momentum across dozens of simultaneous client retainers and project sprints. When pitch knowledge is buried in drives, scope creep slips past unlogged calls, creative feedback scatters across channels, and media invoices mismatch insertion orders, both team wellbeing and net agency margin erode fast.',
  keyThemes: [
    'Freelancer bench readiness & creative utilization health',
    'RFP knowledge retrieval & live scope-creep capture',
    'Version-proof creative reviews & client asset onboarding',
    'Media-buying pacing safeguards & automated reporting',
    'Retainer cap governance, margin forecasting & pass-through billing',
  ],
  accentHex: 0xFFA78BFA,
  secondaryHex: 0xFFEC4899,
  departments: [
    DepartmentSection(
      id: 'marketing-agencies-hr',
      industryId: 'marketing-agencies',
      type: DepartmentType.hr,
      overview:
          'Agency People and Resource teams balance full-time creative and media wellbeing with elastic freelancer benches, rapid portfolio-driven hiring, frictionless contractor access provisioning, and skill-mix planning for upcoming retainers.',
      problems: [
        BusinessProblem(
          id: 'AGY-HR-01',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.hr,
          title: 'Specialist Freelancer Bench Discovery for Sudden Pitches',
          summary:
            'When an RFP or rush campaign lands, producers scramble through old Slack threads and spreadsheets to find vetted, available freelancers with matching vertical samples.',
          detailedExplanation:
            'Agencies depend on trusted niche specialists—3D motion designers, B2B fintech copywriters, TikTok creators, programmatic traders, or bilingual UX writers—to scale rapidly without carrying permanent overhead. Because contact info, rate cards, past project feedback, and portfolio links scatter across individual producer laptops, teams repeatedly pay recruiters or re-hire unproven strangers.',
          currentWorkflow:
            'Resource managers post urgent Slack messages asking who knows an available specialist, search outdated spreadsheets with broken portfolio links, check past project quality informally by asking account leads, and manually chase availability and current day rates via email.',
          rootCause:
            'No centralized, searchable talent bench captures verified skills, vertical experience, past internal ratings, rate bands, and live availability windows in one place.',
          businessImpact:
            'Delayed specialist staffing squeezes pitch preparation quality, forces premium rush rates, and causes agencies to turn away profitable short-notice work.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.weekly,
          category: 'Contingent Talent',
          solution: ToolSolution(
            toolName: 'BenchMatch Talent Finder',
            tagline:
              'Semantic freelancer bench discovery combining vetted portfolios, rates, feedback, and live availability.',
            problemItSolves:
              'Eliminates frantic Slack hunting during pitches by surfacing pre-vetted, budget-aligned specialists in seconds.',
            targetUsers: [
              'Resource Managers',
              'Integrated Producers',
              'People & Freelance Coordinators',
              'Executive Creative Directors',
            ],
            mainObjective:
              'Keep the agency\'s extended freelancer network organized, searchable by nuanced creative brief criteria, and ready to book quickly.',
            howItWorks: [
              'Ingests freelancer profiles, portfolios, day rates, NDA status, time zones, and past agency project tags into one searchable roster.',
              'Accepts plain-language brief requests (e.g., "healthcare paid-social strategist available next two weeks under target rate cap").',
              'Ranks candidates using portfolio relevance, prior internal team feedback, and verified compliance/NDA readiness.',
              'Sends one-click availability pings directly to shortlisted talent and updates live hold statuses for producers.',
            ],
            keyFeatures: [
              'Natural-language brief-to-bench semantic matching across past work samples',
              'Internal star-ratings and "would rebook" notes visible only to agency staff',
              'Live soft-hold and booking conflict tracking alongside rate-card bands',
              'Automated seasonal ping keeping talent availability and rates fresh',
            ],
            requiredInputData: [
              'Freelancer resumes, portfolio URLs, rate cards, and specialty tags',
              'Past agency booking records and internal wrap-up feedback',
              'Compliance metadata (signed NDA, W-9/W-8BEN, payment setup status)',
              'Producer brief constraints (dates, budget band, vertical, time zone)',
            ],
            processingLogic: [
              'Indexes portfolio descriptions, project tags, and internal feedback into semantic embeddings.',
              'Filters hard eligibility criteria (NDA signed, budget ceiling, overlapping booking conflict).',
              'Ranks shortlist and manages rapid multi-candidate availability responses.',
            ],
            expectedOutput: [
              'Ranked shortlist of 3-5 pitch-ready specialists with sample links and rates',
              'Updated booking calendar confirming soft holds and confirmed days',
              'Gap alert flagging specialties where the bench is overly thin',
            ],
            aiCapabilities:
              'Uses semantic search and LLM brief parsing to interpret creative style, vertical nuance, and channel specialization across unstructured portfolios and producer feedback.',
            thirdPartyIntegrations: [
              'Float / Resource Guru / Harvest Forecast',
              'Slack / Microsoft Teams',
              'DocuSign NDA & vendor AP records',
              'Notion / Airtable roster imports',
            ],
            expectedBusinessImpact: [
              'Turns multi-hour pitch scrambling into instant curated shortlists',
              'Protects creative quality by rebooking proven specialists consistently',
              'Reduces unnecessary rush-fee markups from last-minute recruiter sourcing',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'PostgreSQL + pgvector',
              'Slack bot integration',
            ],
            relatedBlueprintId: 'bp-ai-recruitment',
          ),
        ),
        BusinessProblem(
          id: 'AGY-HR-02',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.hr,
          title: 'Creative, Strategy & Media Talent Utilization Burnout Blind Spots',
          summary:
            'High performers absorb cascading pitch sprints and unscheduled client revisions across multiple accounts, leading to silent burnout and sudden resignations.',
          detailedExplanation:
            'Weekly utilization percentages frequently look healthy on paper while hiding dangerous realities: senior designers stacking late-night pitch decks onto full retainer loads, paid-media leads absorbing urgent weekend launches, or junior producers juggling excessive fragmented context switches. By the time HR hears feedback in exit interviews, top talent is already leaving.',
          currentWorkflow:
            'Operations pulls trailing Friday timesheets showing gross billable percentages, missing unlogged after-hours pitch work, Slack responsiveness spikes, and overlapping high-stress client deadlines until someone asks for sudden PTO or quits.',
          rootCause:
            'Resource dashboards measure raw scheduled hours in isolation without factoring unbilled pitch sprints, context switching, or sustained weekend work patterns.',
          businessImpact:
            'Unexpected turnover fractures key client relationships, triggers costly recruiting fees, and disrupts creative continuity across flagship accounts.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Resource Wellbeing',
          solution: ToolSolution(
            toolName: 'PulseLoad Capacity Guard',
            tagline:
              'Early burnout-risk visibility balancing scheduled hours, pitch sprints, and context switching.',
            problemItSolves:
              'Spots unsustainable workload stacking across creatives, strategists, and media specialists before fatigue turns into turnover.',
            targetUsers: [
              'Head of Resource Management',
              'People & Culture Leads',
              'Creative & Media Department Heads',
            ],
            mainObjective:
              'Protect team sustainability and client quality by surfacing hidden overload and rebalancing assignments proactively.',
            howItWorks: [
              'Combines scheduled allocation forecasts, submitted timesheets, active pitch rosters, and upcoming launch calendars.',
              'Tracks fragmentation load (number of distinct accounts touched per week) alongside consecutive high-intensity weeks.',
              'Flags individuals carrying sustained overload or hidden non-billable pitch spikes in an anonymized leader heatmap.',
              'Suggests practical relief options such as rotating pitch support, flexing bench freelancers, or staggering internal milestones.',
            ],
            keyFeatures: [
              'Sustained-intensity streak tracker spanning both billable and pitch work',
              'Context-switching index highlighting overly fragmented multi-account roles',
              'Rebalancing recommender paired with available staff and bench freelancers',
              'Post-sprint recovery reminder prompting compensatory downtime',
            ],
            requiredInputData: [
              'Resource-scheduling allocations and timesheet actuals',
              'Active pitch/RFP participant lists and client launch dates',
              'Approved PTO calendars and sick-leave trends',
              'Optional lightweight weekly pulse check-in tags',
            ],
            processingLogic: [
              'Aggregates trailing and upcoming workload intensity across client and internal buckets.',
              'Detects multi-week over-allocation streaks rather than penalizing isolated crunch weeks.',
              'Prioritizes rebalancing suggestions minimizing client handoff friction.',
            ],
            expectedOutput: [
              'Weekly department wellbeing & overload heatmap for leadership stand-ups',
              'Actionable load-shift suggestions linking overloaded leads to available support',
              'Account-level burnout attribution revealing chronically demanding scopes',
            ],
            aiCapabilities:
              'Uses trend-anomaly modeling to spot rising overload combinations (pitch stacking plus account fragmentation) and recommends optimal task redistribution.',
            thirdPartyIntegrations: [
              'Float / Harvest Forecast / Scoro',
              'Asana / Monday.com / ClickUp',
              'BambooHR / Hibob HRIS',
              'Slack check-in bot',
            ],
            expectedBusinessImpact: [
              'Helps retain experienced creative and media leads who anchor key retainers',
              'Improves delivery quality by curbing chronic context switching and exhaustion',
              'Illuminates which client accounts routinely cause unsustainable crunch cycles',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'PostgreSQL',
              'Scheduling & analytics engine',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-HR-03',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.hr,
          title: 'Portfolio-First Hiring Screen Bottlenecks for Hybrid Agency Roles',
          summary:
            'Hiring managers drown in hundreds of visually rich applications for hybrid roles (e.g., art director + motion, paid social + creative strategy) because ATS keyword filters miss craft quality.',
          detailedExplanation:
            'Standard applicant-tracking filters struggle with creative and strategic marketing roles where true suitability lives inside password-free portfolio decks, video reels, campaign case studies, and personal contributions—not bulleted PDF resumes. Senior directors spend evenings clicking broken links and skimming mismatched portfolios while great candidates accept competing offers.',
          currentWorkflow:
            'Recruiters forward batches of raw ATS PDFs to Creative or Strategy Directors, who manually open external Behance/Notion/Vimeo links, try to verify whether the candidate actually led the concept or merely assisted, and paste brief pass/interview notes into spreadsheets.',
          rootCause:
            'ATS systems parse text resumes well but lack structured extraction of campaign outcomes, craft disciplines, and personal contribution roles from portfolios.',
          businessImpact:
            'Slow hiring feedback loses sought-after multidisciplinary talent to faster boutique studios and distracts senior billable leaders from client work.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Creative Recruitment',
          solution: ToolSolution(
            toolName: 'CraftScreen Portfolio Reviewer',
            tagline:
              'Structured portfolio synthesis and role-fit briefs built for hybrid creative and performance hiring.',
            problemItSolves:
              'Turns sprawling multi-link creative submissions into scannable, rubric-aligned candidate cards while keeping final taste judgments squarely with hiring directors.',
            targetUsers: [
              'Agency Talent Leads',
              'Creative & Design Directors',
              'Performance Marketing Directors',
            ],
            mainObjective:
              'Accelerate early-stage portfolio screening fairly and consistently so directors spend time deeply reviewing top-fit craft.',
            howItWorks: [
              'Ingests candidate CVs, portfolio PDFs, and submitted case-study URLs, checking for broken or password-locked links immediately.',
              'Extracts stated roles (lead vs. contributor), client verticals, channels, and tools demonstrated across featured projects.',
              'Maps extracted evidence side-by-side against the role\'s must-have rubric (e.g., B2B SaaS demand gen, broadcast motion, Figma design systems).',
              'Presents a visual gallery summary enabling fast director shortlist tags and structured interview question prompts.',
            ],
            keyFeatures: [
              'Automated broken-link and missing-password detector alerting recruiters early',
              'Visual portfolio card grouping project thumbnails, vertical tags, and role scope',
              'Rubric-mapped fit matrix without replacing human creative taste judgment',
              'Tailored portfolio deep-dive interview questions generated per candidate',
            ],
            requiredInputData: [
              'Role scorecards and required hybrid discipline rubrics',
              'Candidate resumes, portfolio PDFs, and public project URLs',
              'Recruiter screening notes and compensation expectations',
            ],
            processingLogic: [
              'Crawls submitted public portfolio pages and parses attached PDF decks safely.',
              'Summarizes individual project scopes, deliverables, and stated ownership clearly.',
              'Flags exact rubric matches and clarifying questions (e.g., solo vs. agency team credit).',
            ],
            expectedOutput: [
              'Visual shortlist deck ranked against objective rubric alignment',
              'Concise clarifying questions focused on candidate\'s personal contribution',
              'Structured pass/advance feedback notes synced back to ATS',
            ],
            aiCapabilities:
              'Uses multimodal document/page parsing to read slide-style portfolios, summarize campaign context and channel execution, and extract declared candidate ownership.',
            thirdPartyIntegrations: [
              'Greenhouse / Lever / Ashby ATS',
              'Notion / Airtable hiring boards',
              'Slack director review notifications',
              'Candidate scheduling tools',
            ],
            expectedBusinessImpact: [
              'Cuts evenings directors spend opening irrelevant or broken portfolio links',
              'Improves candidate experience through faster, more informed interview conversations',
              'Standardizes evaluation consistency across busy hybrid hiring panels',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Multimodal LLM parsing pipeline',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-ai-recruitment',
          ),
        ),
        BusinessProblem(
          id: 'AGY-HR-04',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.hr,
          title: 'Rapid Contractor Onboarding for NDA, Brand Access & Tooling Provisioning',
          summary:
            'Freelancers booked on short sprints burn their first paid day waiting on NDAs, tax forms, Figma seats, Slack channels, and shared-drive permissions.',
          detailedExplanation:
            'Because agency engagements routinely spin up within days, onboarding friction immediately drains fixed sprint fees. HR chases signed NDAs and W-9/banking docs, IT waits on approvals for Adobe/Figma/Meta seats, and producers forget to revoke access to sensitive client folders once the two-week sprint wraps—creating serious confidentiality leaks.',
          currentWorkflow:
            'Producers email HR to confirm contract paperwork, message IT via Slack for ad-hoc software seats, manually invite freelancers to Slack and Drive folders, and periodically notice former contractors still inside active client workspaces months later.',
          rootCause:
            'Contract signing, software provisioning, client-folder gating, and end-date offboarding run manually with no unified booking-driven lifecycle.',
          businessImpact:
            'Wasted billable day-one onboarding eats into sprint margins, while lingering post-engagement access jeopardizes strict client confidentiality clauses.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.weekly,
          category: 'Contractor Onboarding',
          solution: ToolSolution(
            toolName: 'SprintGate Contractor Access',
            tagline:
              'Automated booking-driven onboarding and auto-expiring offboarding for agency freelancers.',
            problemItSolves:
              'Gets booked contractors productive on hour one with signed NDAs and revokes all client seats and folders cleanly the moment a sprint ends.',
            targetUsers: [
              'People & Ops Coordinators',
              'IT Administrators',
              'Integrated Producers',
              'Finance Vendor Setup',
            ],
            mainObjective:
              'Eliminate day-one contractor waiting time while enforcing airtight client-confidentiality offboarding automatically.',
            howItWorks: [
              'Triggers an onboarding checklist the instant a producer converts a talent hold into a confirmed booking.',
              'Sends one consolidated portal link collecting NDA signature, SOW acceptance, and tax/banking info.',
              'Provisions exact role-appropriate tool seats (Figma, Slack Connect, scoped client Drive folders) only after paperwork signs.',
              'Schedules automatic access revocation and seat reclamation on the booking end date unless the producer confirms an extension.',
            ],
            keyFeatures: [
              'Paperwork-gated seat and folder provisioning tied directly to booking dates',
              'Single contractor self-service link for NDA, SOW, and payment setup',
              'Auto-expiring client-channel and folder access preventing lingering exposure',
              'Unused software-seat reclamation dashboard curbing SaaS license sprawl',
            ],
            requiredInputData: [
              'Confirmed freelancer booking record (start/end dates, client, role template)',
              'Role-to-tooling permission bundles (Figma, Adobe, Slack, Drive, Asana)',
              'Signed NDA/SOW status and AP vendor onboarding state',
            ],
            processingLogic: [
              'Evaluates contract sign-off gates before triggering IAM/SaaS provisioning APIs.',
              'Sends producer extension confirmation 48 hours before booking end date.',
              'Deprovisions access automatically upon expiration and logs audit completion.',
            ],
            expectedOutput: [
              'Day-one ready contractor access summary posted to producer channel',
              'Automated SaaS license reclamation alert after sprint close',
              'Client-ready confidentiality audit showing zero orphaned external users',
            ],
            aiCapabilities:
              'Matches incoming project descriptions to least-privilege access templates and parses signed SOW PDFs to verify start/end dates match scheduling bookings.',
            thirdPartyIntegrations: [
              'DocuSign / PandaDoc',
              'Google Workspace / Microsoft Entra ID',
              'Slack / Figma / Adobe Admin APIs',
              'Float / Bill.com / QuickBooks',
            ],
            expectedBusinessImpact: [
              'Protects sprint margins by eliminating lost day-one access delays',
              'Reduces client NDA breach risks from forgotten lingering external accounts',
              'Cuts recurring SaaS waste on idle contractor seats',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Node.js / TypeScript',
              'Temporal workflow scheduler',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-HR-05',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.hr,
          title: 'Billable Skill-Matrix Gaps Ahead of Quarterly Retainer Renewals',
          summary:
            'Agency leaders chase emerging service demand (AI creative workflows, GA4 server-side analytics, retail media, TikTok Shop) without a clear map of internal vs. missing capabilities.',
          detailedExplanation:
            'Client expectations shift rapidly across ad platforms, measurement frameworks, and creative formats. Without an up-to-date view of which employees genuinely master specific tools or channels versus who holds passing familiarity, agencies over-promise during renewals or hire reactively after losing an existing account to a specialist shop.',
          currentWorkflow:
            'Leadership circulates annual self-rating spreadsheets that quickly go stale, then discovers critical capability gaps only when a flagship client requests a new channel expansion during a QBR.',
          rootCause:
            'Capability tracking sits disconnected from active project staffing, training investments, and weighted new-business pipeline forecasts.',
          businessImpact:
            'Misaligned staffing hurts renewal credibility, delays expansion upsells, and causes poorly targeted L&D budgets.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.quarterly,
          category: 'Workforce Planning',
          solution: ToolSolution(
            toolName: 'SkillMap Agency Radar',
            tagline:
              'Pipeline-linked capability tracking showing which skills to upskill, hire, or cover via bench.',
            problemItSolves:
              'Connects live team skill depth directly to upcoming pitches and retainer scopes so leaders close gaps deliberately before client renewals.',
            targetUsers: [
              'Managing Partners & Ops Leads',
              'HR & Learning Directors',
              'Department Practice Heads',
            ],
            mainObjective:
              'Align agency hiring, upskilling, and freelance bench partnerships proactively with actual client and pipeline demand.',
            howItWorks: [
              'Builds living skill profiles grounded in actual delivered projects, platform certifications, and peer sign-offs rather than stale annual forms.',
              'Overlays weighted CRM pitch pipeline and upcoming QBR expansion briefs against internal skill coverage.',
              'Highlights concrete surplus vs. deficit specialties across creative, analytics, media, and strategy disciplines.',
              'Recommends targeted upskilling paths, partner certifications, or strategic freelancer bench additions.',
            ],
            keyFeatures: [
              'Project-evidenced skill depth matrix across tools, channels, and verticals',
              'Weighted pipeline-to-capability overlay forecasting next-quarter bottlenecks',
              'Build vs. buy decision helper (upskill staff vs. add bench vs. hire FTE)',
              'Quarterly certification-renewal tracker for Google/Meta/HubSpot partner tiers',
            ],
            requiredInputData: [
              'Employee roster, tenure, and past project role tags',
              'Active partner certifications (Google, Meta, TikTok, Salesforce, Adobe)',
              'Weighted CRM pipeline opportunities with required service lines',
              'Freelance bench capability summaries',
            ],
            processingLogic: [
              'Weights skill proficiency using recency and delivered project count.',
              'Projects expected quarterly demand hours per capability weighted by deal stage probability.',
              'Outputs prioritized gap rankings distinguishing single-point-of-failure skills.',
            ],
            expectedOutput: [
              'Quarterly capability-coverage radar comparing supply vs. pipeline demand',
              'Actionable L&D certification roadmap protecting agency partner-tier badges',
              'Targeted hiring and freelance-bench recruiting brief',
            ],
            aiCapabilities:
              'Extracts demonstrated technical and channel skills from project post-mortems and CRM scope descriptions to keep internal matrices fresh with minimal manual upkeep.',
            thirdPartyIntegrations: [
              'HubSpot / Pipedrive / Salesforce CRM',
              'BambooHR / Hibob HRIS',
              'Float / Harvest project logs',
              'Notion / LMS certification logs',
            ],
            expectedBusinessImpact: [
              'Prevents embarrassing capability shortfalls during high-stakes retainer renewals',
              'Eliminates single-point-of-failure key-person risk across niche technical channels',
              'Focuses training budgets on skills clients are actively ready to buy',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'PostgreSQL',
              'Analytics & forecasting module',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'marketing-agencies-sales',
      industryId: 'marketing-agencies',
      type: DepartmentType.sales,
      overview:
          'Agency new-business and account-growth teams win competitive RFPs, protect margins against unbilled scope creep during live client calls, price multi-discipline scopes accurately, position outbound niches sharply, and revive dormant prospects.',
      problems: [
        BusinessProblem(
          id: 'AGY-SAL-01',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.sales,
          title: 'RFP & Pitch Deck Knowledge Scattered Across Past Wins',
          summary:
            'New-business teams rebuild RFP responses, credentials slides, and bios from scratch every week because past winning decks sit buried across chaotic client folders.',
          detailedExplanation:
            'Competitive agency RFPs arrive with tight turnaround windows asking dozens of recurring questions—security practices, creative workflow, measurement stack, DEI commitments, vertical case studies, and senior team bios. Because winning answers and sharp slides scatter across Google Drive, Keynote files, Slack attachments, and individual laptops, teams scramble late at night reconstructing boilerplate instead of tailoring the strategic idea.',
          currentWorkflow:
            'Business development managers ask teammates in Slack where the "best B2B SaaS deck" lives, copy-paste outdated slides carrying legacy logos or stale team bios, and spend days assembling draft RFP spreadsheets manually.',
          rootCause:
            'Past winning proposals and modular proof points are stored as monolithic binary decks rather than searchable, version-controlled answer blocks.',
          businessImpact:
            'Teams miss RFP nuances under rushed deadlines, accidentally leave rival-client references inside recycled slides, and burn senior strategist hours on copy-paste drudgery.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.weekly,
          category: 'New Business Enablement',
          solution: ToolSolution(
            toolName: 'PitchVault RFP Copilot',
            tagline:
              'Searchable modular RFP answers, verified bios, and past-win deck retrieval for pitch teams.',
            problemItSolves:
              'Replaces midnight Drive hunts with curated, current, vertical-matched RFP responses and reusable credentials blocks.',
            targetUsers: [
              'New Business Directors',
              'Agency Strategists & Pitch Leads',
              'Account Directors',
              'Agency Founders / Managing Partners',
            ],
            mainObjective:
              'Shorten RFP boilerplate assembly dramatically while guaranteeing every client sees fresh, accurate, conflict-checked agency proof points.',
            howItWorks: [
              'Indexes historical winning pitch decks, RFP spreadsheets, team bios, approved boilerplate policies, and tagged case studies.',
              'Parses incoming RFP documents into structured question lists and proposes grounded draft answers drawn strictly from verified agency records.',
              'Flags stale references (former employees, expired awards, conflicting client logos) automatically before draft export.',
              'Curates matching past deck slides so strategists spend time crafting original creative strategy instead of formatting credentials.',
            ],
            keyFeatures: [
              'Automated RFP spreadsheet/PDF question decomposition and draft-response builder',
              'Verified bios, boilerplate, and client-logo hygiene guardrails',
              'Semantic slide finder locating past visuals by industry, objective, or channel',
              'Source-cited answers linking back to original winning submission owner',
            ],
            requiredInputData: [
              'Historical winning and losing RFP decks, Keynote/PPT/Google Slides',
              'Approved company policies, security statements, and DEI disclosures',
              'Current employee roster bios and active case-study library',
              'Incoming prospect RFP documents and question matrices',
            ],
            processingLogic: [
              'Chunks slide text, speaker notes, and spreadsheet Q&As with vertical, service, and date metadata.',
              'Retrieves highest-relevance verified answers via hybrid semantic and keyword matching.',
              'Runs freshness checks flagging any mentioned staff or credentials needing update.',
            ],
            expectedOutput: [
              'Draft RFP response matrix with inline source citations and freshness tags',
              'Curated shortlist of reusable credential slides matching prospect industry',
              'List of genuinely net-new strategic questions requiring human brainstorming',
            ],
            aiCapabilities:
              'Uses RAG strictly scoped to approved agency documents to draft tailored RFP answers, detect outdated staff/client mentions, and recommend best-fit case studies.',
            thirdPartyIntegrations: [
              'Google Drive / SharePoint / Dropbox',
              'Google Slides / Pitch / Figma',
              'HubSpot / Salesforce CRM',
              'Slack pitch-room notifications',
            ],
            expectedBusinessImpact: [
              'Frees strategists and founders to focus pitch energy on standout creative thinking',
              'Eliminates embarrassing leftover logos or departed-staff bios in new proposals',
              'Makes winning institutional pitch knowledge accessible to the entire team',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'PostgreSQL + pgvector',
              'Document/slide ingestion pipeline',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-SAL-02',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.sales,
          title: 'Scope-Creep & Change-Request Capture Missed During Client Calls',
          summary:
            'Clients casually request extra formats, extra revision rounds, or side campaigns mid-call—and agreeable account leads say yes before checking the SOW.',
          detailedExplanation:
            'Unbilled scope creep is one of the fastest ways profitable retainers quietly turn negative. A client asks for "just two quick LinkedIn cutdowns" or "one extra stakeholder review round" during a Zoom check-in or Slack message. Without instant comparison against the signed Statement of Work, the request lands on designers as routine work and never generates a paid change order.',
          currentWorkflow:
            'Account managers jot loose meeting notes, forward action items straight into Asana/ClickUp, and only notice extra unpriced work weeks later during an uncomfortable end-of-quarter margin review.',
          rootCause:
            'Live client requests inside calls and Slack are disconnected from structured SOW deliverable caps and change-order drafting workflows.',
          businessImpact:
            'Silent give-aways erode agency operating profit, overwork delivery crews, and train clients to treat extra deliverables as free defaults.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.daily,
          category: 'Account Scoping',
          solution: ToolSolution(
            toolName: 'ScopeShield Change Tracker',
            tagline:
              'Automated SOW comparison flagging out-of-scope requests straight from client calls and Slack.',
            problemItSolves:
              'Catches casual extra requests right after client calls and prepares polite, accurate change-order drafts before free work begins.',
            targetUsers: [
              'Account Managers & Directors',
              'Integrated Producers',
              'Client Service Leads',
            ],
            mainObjective:
              'Keep every client deliverable clearly aligned with signed SOW boundaries while making paid change-order conversations calm and effortless.',
            howItWorks: [
              'Ingests signed SOW deliverable matrices, included revision rounds, and monthly channel caps for each active client.',
              'Analyzes call transcripts, follow-up emails, and Slack Connect channels to extract every requested task and format.',
              'Flags items exceeding agreed counts or introducing net-new deliverables versus standard in-scope tasks.',
              'Drafts a diplomatic "in-scope vs. optional add-on" email and change-order estimate for account-lead review.',
            ],
            keyFeatures: [
              'Structured SOW deliverable and revision-round allowance tracker per account',
              'Automated post-call request extraction highlighting potential out-of-scope flags',
              'Option-based client response drafts (swap priority vs. approve add-on fee)',
              'Audit trail of intentional goodwill concessions approved by leadership',
            ],
            requiredInputData: [
              'Signed SOW/retainer PDFs and structured deliverable allowances',
              'Client meeting transcripts and recap notes',
              'Slack Connect / client email threads',
              'Agency standard rate card and modular deliverable fee estimates',
            ],
            processingLogic: [
              'Extracts concrete commitments, quantities, formats, and extra review loops from unstructured text.',
              'Matches extracted items against remaining SOW allowance balances.',
              'Categorizes each ask as covered, borderline (trade-off), or clearly out-of-scope with suggested pricing.',
            ],
            expectedOutput: [
              'Post-call scope-alert card delivered privately to Account Lead and Producer',
              'Ready-to-edit client change-order or scope-trade-off draft',
              'Quarterly goodwill-concession ledger showing value deliberately invested',
            ],
            aiCapabilities:
              'Uses LLM transcript analysis and contract-clause matching to separate casual brainstorming from binding deliverable asks and map deltas against complex SOW language.',
            thirdPartyIntegrations: [
              'Fireflies / Gong / Zoom / Google Meet transcripts',
              'Slack Connect / Microsoft Teams',
              'Asana / ClickUp / Monday.com',
              'PandaDoc / DocuSign change orders',
            ],
            expectedBusinessImpact: [
              'Protects agency profit margins without creating combative client friction',
              'Empowers junior account managers with objective SOW backup and polite wording',
              'Surfaces real client appetite for paid scope expansions early',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM extraction & SOW matcher',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-customer-support',
          ),
        ),
        BusinessProblem(
          id: 'AGY-SAL-03',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.sales,
          title: 'Inconsistent Pitch & Retainer Effort Estimation Across Disciplines',
          summary:
            'Proposals are frequently under-priced because account leads guess production hours without consulting historical actuals from similar campaigns.',
          detailedExplanation:
            'Scoping a multi-channel launch—strategy, copy, design, motion, dev, paid media, QA, and account management—often happens quickly before deadlines. Optimistic gut-feel estimates omit hidden meeting overhead, client stakeholder churn, QA rounds, and media trafficking effort, locking the agency into unprofitable fixed fees.',
          currentWorkflow:
            'Sales leads duplicate an old pricing spreadsheet, tweak line items by instinct, occasionally ping one department head for a sanity check, and submit quotes before checking actual logged hours from prior similar deliverables.',
          rootCause:
            'Estimating spreadsheets are disconnected from historical timesheet actuals, revision-round realities, and client complexity multipliers.',
          businessImpact:
            'Chronic under-scoping squeezes delivery teams, erodes realized hourly rates, and pits sales velocity directly against finance profitability.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Proposal Estimation',
          solution: ToolSolution(
            toolName: 'ScopeEstimator Margin Guide',
            tagline:
              'Evidence-backed proposal scoping anchored in real historical agency timesheet actuals.',
            problemItSolves:
              'Grounds new quotes in what past similar projects genuinely took—including management overhead and revision friction—before proposals go out.',
            targetUsers: [
              'Agency Sales & New Business Leads',
              'Operations & Production Directors',
              'CFO / Finance Controllers',
            ],
            mainObjective:
              'Deliver competitive, fast, and consistently profitable fixed-fee and retainer proposals calibrated to real delivery data.',
            howItWorks: [
              'Maps historical project scopes alongside actual logged hours broken down by discipline (creative, media, dev, PM, strategy).',
              'Takes proposed deliverables, channel count, and client complexity attributes (e.g., regulated legal review, multi-market localization).',
              'Displays historical low/median/high actual effort bands alongside recommended buffer assumptions and projected blended hourly rate.',
              'Flags proposals dipping below target agency margin thresholds prior to executive sign-off.',
            ],
            keyFeatures: [
              'Deliverable-level effort ranges grounded in actual past agency timesheets',
              'Complexity multipliers for regulated industries, rush timelines, and multi-stakeholder reviews',
              'Live margin and effective-rate simulator before client PDF export',
              'Post-project calibration feedback comparing quoted vs. delivered reality',
            ],
            requiredInputData: [
              'Historical closed project scopes and actual timesheet logs by role',
              'Current blended and discipline-specific internal cost rates',
              'Target agency gross-margin floors per service line',
              'Draft proposal line items and delivery calendar constraints',
            ],
            processingLogic: [
              'Clusters analogous historical engagements matching deliverable mix and complexity tags.',
              'Computes empirical effort distributions per role plus typical PM/meeting overhead ratios.',
              'Models gross margin against proposed fee and highlights exact under-buffered lines.',
            ],
            expectedOutput: [
              'Interactive scoping worksheet showing data-backed effort and margin checks',
              'Client-ready phased pricing options (essential, recommended, expanded)',
              'Executive margin-approval summary for quotes requiring exceptions',
            ],
            aiCapabilities:
              'Finds closest historical analog projects from unstructured scope descriptions and recommends sensible contingency buffers when risk signals like tight deadlines or legal review appear.',
            thirdPartyIntegrations: [
              'Harvest / Toggl / Productive / Scoro',
              'HubSpot / Salesforce CRM',
              'PandaDoc / Proposify',
              'Google Sheets / Excel exports',
            ],
            expectedBusinessImpact: [
              'Closes the persistent gap between sales promises and profitable delivery reality',
              'Speeds pricing turnaround while reducing painful under-bid mistakes',
              'Clarifies pricing trade-offs cleanly during client budget negotiations',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + regression/analog model',
              'PostgreSQL',
              'BI visualization layer',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-SAL-04',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.sales,
          title: 'Agency Outbound Account Research & Niche-Positioning Drift',
          summary:
            'Business development reps send generic cold outreach that sounds like every competing agency instead of spotting concrete prospect gaps aligned with the agency\'s niche.',
          detailedExplanation:
            'Decision-makers delete vague "we\'re a full-service creative & performance agency" emails immediately. Winning outbound demands concrete observation—spotty mobile ad landing pages, stale YouTube cadence, missing tracking signals, a fresh funding round, or hiring for a Head of Growth—paired with one directly relevant case study. Researching prospects deeply by hand slows outreach volume to a crawl.',
          currentWorkflow:
            'BDRs open ten browser tabs per prospect (LinkedIn, Ad Library, website, careers page, press releases), skim briefly, paste generic templates with swapped company names, and rarely attach the single sharpest matching agency proof point.',
          rootCause:
            'Prospect buying signals and ad-channel observations are gathered manually and remain disconnected from the agency\'s tagged case-study portfolio.',
          businessImpact:
            'Generic messaging depresses reply rates, stretches pipeline ramp time, and pulls the agency away from its sharpest, highest-margin niche positioning.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.daily,
          category: 'Business Development',
          solution: ToolSolution(
            toolName: 'SignalPitch Outbound Studio',
            tagline:
              'Account-signal research and case-study-paired outreach built for niche agency positioning.',
            problemItSolves:
              'Automates public marketing-signal research and pairs each target prospect with one sharp, authentic observation and matching proof point.',
            targetUsers: [
              'Agency Business Development Reps',
              'Founders / Partners Running Outbound',
              'Growth Marketing Leads',
            ],
            mainObjective:
              'Lift outbound relevance by anchoring every message in genuine observed prospect cues and the agency\'s strongest niche credentials.',
            howItWorks: [
              'Monitors target ICP accounts for concrete marketing triggers (new CMO hire, product launch, job postings, funding, public ad activity).',
              'Inspects public brand touchpoints (landing-page messaging, social cadence, blog freshness) for tasteful, specific observations.',
              'Matches each prospect automatically to the single closest agency case study sharing vertical or channel goals.',
              'Drafts concise, human-sounding outreach notes for quick rep verification and personalization before sending.',
            ],
            keyFeatures: [
              'ICP trigger feed tracking marketing leadership hires, launches, and ad-library activity',
              'Automated matching between observed prospect need and agency case-study library',
              'Anti-fluff tone guardrail eliminating cliché agency outreach phrasing',
              'CRM sync logging exact angle and case study used per sequence',
            ],
            requiredInputData: [
              'Ideal-client profile criteria (industry, revenue band, channel focus)',
              'Tagged agency case-study index with outcomes and verticals',
              'Publicly available prospect company news, job boards, and ad-library cues',
            ],
            processingLogic: [
              'Aggregates public trigger events and filters accounts matching target niche fit.',
              'Selects strongest verifiable observation and pairs the highest-similarity internal case study.',
              'Generates brief editable drafts highlighting cited source facts for human review.',
            ],
            expectedOutput: [
              'Daily curated prospect briefing cards with source-backed talking points',
              'Draft concise emails / LinkedIn messages paired with relevant case-study links',
              'Performance tracker revealing which niche angles spark genuine discovery calls',
            ],
            aiCapabilities:
              'Synthesizes public company updates and visible marketing footprints into crisp, non-generic hypotheses matched semantically against the agency\'s real niche wins.',
            thirdPartyIntegrations: [
              'HubSpot / Pipedrive / Salesforce CRM',
              'Clay / Apollo / LinkedIn Sales Navigator exports',
              'Smartlead / Outreach / Gmail',
              'Internal Notion case-study database',
            ],
            expectedBusinessImpact: [
              'Sharpens agency positioning by grounding outreach in real niche strengths',
              'Replaces repetitive tab-hopping research with verified account briefs',
              'Improves discovery-call quality because prospects reply to specific, credible observations',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM drafting & semantic case matcher',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'AGY-SAL-05',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.sales,
          title: 'Post-Pitch Feedback Loss & Dormant Prospect Re-Engagement Timing',
          summary:
            'Agencies invest weeks crafting losing pitches or great intro calls, then lose track of why prospects passed and miss the ideal moment to reconnect next cycle.',
          detailedExplanation:
            'In agency business development, "not right now" frequently means "revisit us before Q4 planning" or "we loved your creative but locked into our incumbent for six months." When feedback vanishes inside personal emails instead of structured CRM triggers, teams either forget to follow up entirely or ping prospects blindly with awkward "just checking in" messages.',
          currentWorkflow:
            'After a lost pitch or paused deal, partners read one brief rejection email, move the CRM card to Closed-Lost with no reason tag, and forget about the contact until years later.',
          rootCause:
            'Closed-lost deal reviews lack structured feedback capture and automated event- or calendar-driven nurture reminders.',
          businessImpact:
            'Hard-won relationships and high-value warm prospects decay silently, forcing the agency to chase expensive cold leads continuously.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.monthly,
          category: 'Pipeline Management',
          solution: ToolSolution(
            toolName: 'ReEngage Pitch Memory',
            tagline:
              'Structured win/loss learning and warm-prospect reconnection reminders for agency leaders.',
            problemItSolves:
              'Turns every paused deal and runner-up pitch into institutional learning and timed, context-rich follow-ups.',
            targetUsers: [
              'New Business Directors',
              'Managing Partners',
              'Account Growth Leads',
            ],
            mainObjective:
              'Capture honest pitch feedback consistently and revive warm, right-fit prospects at the exact window they re-evaluate partners.',
            howItWorks: [
              'Extracts key feedback themes, incumbent mentions, and stated timing clues from post-pitch emails and debrief calls.',
              'Categorizes loss reasons cleanly (pricing, timing, incumbent inertia, missing channel specialty, chemistry).',
              'Schedules smart follow-up reminders anchored to stated budget cycles, contract end dates, or new prospect triggers.',
              'Surfaces concise context cards ("loved our brand thinking, lost on retail media depth") before reconnecting.',
            ],
            keyFeatures: [
              'Automated extraction of structured win/loss tags from debrief notes',
              'Calendar- and trigger-based warm-reconnection queue (no blind "checking in")',
              'Quarterly win/loss pattern report informing agency positioning and pricing',
              'Personalized reconnect drafts referencing what the agency improved since last meeting',
            ],
            requiredInputData: [
              'CRM closed-lost and paused deal histories',
              'Post-pitch rejection emails and internal debrief notes',
              'New agency case studies, hires, or capabilities added since the pitch',
            ],
            processingLogic: [
              'Parses unstructured debrief text into standardized reason tags and future timing signals.',
              'Matches newly published agency proof points against past objections (e.g., new retail-media lead hired).',
              'Queues personalized reconnection alerts shortly ahead of predicted review windows.',
            ],
            expectedOutput: [
              'Monthly warm-prospect reconnection list with past pitch context',
              'Quarterly win/loss diagnostic report identifying recurring pitch gaps',
              'Tailored reconnect email starters referencing genuinely relevant updates',
            ],
            aiCapabilities:
              'Uses NLP to extract recurring loss objections and timing cues from debrief emails and automatically matches newly launched agency capabilities to past prospect objections.',
            thirdPartyIntegrations: [
              'HubSpot / Pipedrive / Salesforce CRM',
              'Gmail / Outlook thread sync',
              'Notion win/loss wiki',
              'Slack monthly partner digest',
            ],
            expectedBusinessImpact: [
              'Extracts lasting strategic value from every invested pitch hour',
              'Replaces awkward follow-ups with timely, genuinely relevant check-ins',
              'Reveals honest patterns behind pricing, capability, and positioning wins or losses',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Node.js / TypeScript',
              'PostgreSQL',
              'CRM webhook runner',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'marketing-agencies-marketing',
      industryId: 'marketing-agencies',
      type: DepartmentType.marketing,
      overview:
          'Agencies often under-market themselves while prioritizing client deadlines—bottlenecking case-study publishing, thought-leadership repurposing, award-submission prep, platform-change briefings, and portfolio freshness.',
      problems: [
        BusinessProblem(
          id: 'AGY-MKT-01',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.marketing,
          title: 'Case-Study Publishing Bottlenecks After Campaign Wrap-Up',
          summary:
            'Strong client wins never make it to the agency website or pitch deck because teams jump straight into the next sprint without capturing results, assets, and client sign-off.',
          detailedExplanation:
            'Every agency promises prospective clients fresh, verifiable proof of work. Yet when a successful campaign finishes, teams immediately disperse to the next brief. Weeks later, the agency\'s marketing lead tries to chase missing creative finals, confirm NDA confidentiality rules, ask media leads for performance numbers, and beg busy clients for quote approval—often abandoning the case study unfinished.',
          currentWorkflow:
            'The agency marketer tracks completed campaigns ad hoc, emails account directors asking for stats and final PNGs, drafts copy in Google Docs, waits weeks for internal edits and client legal sign-off, and leaves the portfolio stuck showing three-year-old work.',
          rootCause:
            'No automated wrap-up capture workflow gathers context, visuals, metrics, and confidentiality clearances while the project team still remembers them.',
          businessImpact:
            'Outdated websites and pitch decks understate the agency\'s true caliber, lengthening sales cycles and weakening pricing power.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'Credentials & Proof',
          solution: ToolSolution(
            toolName: 'CaseForge Wrap-Up Studio',
            tagline:
              'Automated post-campaign capture turning finished wraps into approved agency case studies.',
            problemItSolves:
              'Eliminates neglected portfolios by assembling draft case studies, visual picks, and client-approval packs the moment campaigns conclude.',
            targetUsers: [
              'Agency Marketing & PR Leads',
              'Account Directors',
              'Managing Partners',
            ],
            mainObjective:
              'Publish accurate, client-safe, high-craft case studies steadily while memories, metrics, and final assets are still fresh.',
            howItWorks: [
              'Triggers automatically when a campaign or project phase marks complete in the PM or billing tool.',
              'Collects the original brief, final creative folder links, wrap-up report slides, and SOW confidentiality/publicity permissions.',
              'Drafts a tight Challenge-Insight-Execution-Outcome narrative and suggests an anonymized version if NDAs restrict logo display.',
              'Routes one clean preview card through internal review and optional client quote sign-off before pushing to CMS and pitch libraries.',
            ],
            keyFeatures: [
              'Wrap-up trigger automating intake before project teams scatter',
              'NDA / publicity-rights checker preventing unauthorized logo or metric leaks',
              'Dual-mode drafting (public website version + anonymized pitch-deck version)',
              'Direct export to CMS blocks and modular pitch-deck slides',
            ],
            requiredInputData: [
              'Original creative brief and strategy deck',
              'Final approved campaign assets and wrap-up performance report',
              'MSA/SOW publicity and confidentiality clauses',
            ],
            processingLogic: [
              'Extracts objective, approach, deliverables, and approved outcome metrics from wrap-up docs.',
              'Flags NDA-restricted client names/figures and swaps safe anonymized phrasing where needed.',
              'Tracks internal and client approval steps cleanly to publishing.',
            ],
            expectedOutput: [
              'Ready-to-edit case study draft paired with recommended visual gallery',
              'Client quote request email highlighting final polished layout',
              'Synced pitch-library card tagged by industry, channel, and service line',
            ],
            aiCapabilities:
              'Synthesizes disparate briefs, wrap decks, and Slack project highlights into concise agency storytelling grounded strictly in provided campaign artifacts.',
            thirdPartyIntegrations: [
              'Asana / ClickUp / Productive project close triggers',
              'Google Drive / Figma final assets',
              'Webflow / WordPress / Contentful CMS',
              'DocuSign publicity clearance',
            ],
            expectedBusinessImpact: [
              'Keeps agency credentials continuously fresh without hijacking billable directors',
              'Prevents NDA slip-ups by verifying publicity rights before anything drafts publicly',
              'Feeds sales teams with timely, niche-specific proof points immediately after wins',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM narrative synthesis',
              'PostgreSQL + CMS webhook',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-MKT-02',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.marketing,
          title: 'Agency Thought-Leadership Repurposing Across Partner Channels',
          summary:
            'Smart internal POVs shared in client QBRs, Slack channels, and pitch calls vanish unused while the agency\'s LinkedIn and newsletter stay quiet.',
          detailedExplanation:
            'Agency strategists, creative directors, and paid-media experts generate sharp, original market insights every single day while debating client challenges. Yet nobody has time to stare at a blank page writing LinkedIn essays, newsletter notes, or podcast talking points—causing the agency\'s public voice to dry up during busy billing quarters.',
          currentWorkflow:
            'The marketing coordinator occasionally begs partners via Slack to "send content ideas," gets vague silence, and settles for resharing generic marketing news links instead of the agency\'s real point of view.',
          rootCause:
            'Thought-leadership capture expects busy practitioners to start from blank documents rather than extracting anonymized gems from everyday agency dialogue.',
          businessImpact:
            'Weak organic visibility makes the agency overly dependent on referrals and cold outbound while missing inbound buyers evaluating partner thinking.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.weekly,
          category: 'Content Marketing',
          solution: ToolSolution(
            toolName: 'POV Engine Content Capture',
            tagline:
              'Turns internal agency debates, newsletters, and QBR learnings into sharp, anonymized thought leadership.',
            problemItSolves:
              'Eliminates blank-page friction for busy partners by capturing authentic internal expertise and shaping it into publish-ready posts.',
            targetUsers: [
              'Agency Founders & Partners',
              'Practice Leads (Strategy, Creative, Media)',
              'Agency Marketing Manager',
            ],
            mainObjective:
              'Maintain a consistent, genuinely insightful organic presence reflecting what the agency\'s specialists actually know and practice.',
            howItWorks: [
              'Accepts quick 90-second voice memos, designated Slack #insights snippets, or uploaded anonymized QBR learning notes.',
              'Strips client names, proprietary metrics, and confidential details automatically while preserving the strategic thesis.',
              'Reshapes one core insight into matched formats (founder LinkedIn post, newsletter blurb, carousel outline, short script).',
              'Queues drafts in a fast mobile/web swipe review so busy partners simply approve, tweak tone, and schedule.',
            ],
            keyFeatures: [
              'Voice-note and Slack-channel quick capture requiring zero blank-page writing',
              'Confidentiality sanitizer stripping accidental client-identifying references',
              'Multi-format repurposing tuned to each partner\'s natural voice',
              'Consistent publishing calendar balancing disciplines and verticals',
            ],
            requiredInputData: [
              'Partner voice notes, internal #insights Slack posts, or anonymized decks',
              'Brand voice and individual leader writing-style samples',
              'Client confidentiality exclusion list',
            ],
            processingLogic: [
              'Transcribes spoken notes and extracts one crisp contrarian or practical thesis.',
              'Scans drafts against active client names and NDA terms to prevent leaks.',
              'Generates tailored channel adaptations keeping edits minimal for partner sign-off.',
            ],
            expectedOutput: [
              'Weekly batch of voice-matched LinkedIn, newsletter, and deck-snippet drafts',
              'Editorial calendar tracking balanced visibility across senior leaders',
              'Confidentiality pre-check badge prior to scheduling',
            ],
            aiCapabilities:
              'Combines speech transcription, confidentiality-entity scrubbing, and style-matched LLM drafting to turn informal spoken expertise into crisp editorial posts.',
            thirdPartyIntegrations: [
              'Slack / Microsoft Teams',
              'Notion / Airtable content calendar',
              'Buffer / LinkedIn / Substack / Beehiiv',
              'Google Drive audio uploads',
            ],
            expectedBusinessImpact: [
              'Unlocks real practitioner insights trapped inside busy Slack channels and calls',
              'Keeps agency brand momentum alive even during intense client pitch seasons',
              'Eliminates confidentiality slip-ups through automated scrubbing before publishing',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Whisper transcription + LLM drafting',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-lead-management',
          ),
        ),
        BusinessProblem(
          id: 'AGY-MKT-03',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.marketing,
          title: 'Award-Submission Evidence Assembly Across Creative & Results Assets',
          summary:
            'Seasonal industry award entries trigger chaotic last-minute scrambles compiling high-res case films, rights clearances, media credits, and category-tailored essays.',
          detailedExplanation:
            'Major creative and effectiveness awards (such as Cannes, Effies, Clio, or regional equivalents) enforce rigid word counts, anonymized judging rules, exact media specs, and long partner-credit lists. Because production credits, vendor clearances, and verified outcome charts live across scattered folders, agency teams pull late nights right before submission deadlines.',
          currentWorkflow:
            'Producers hunt down original project managers for contributor credits, search archives for clean unwatermarked high-res masters, rewrite identical campaign stories repeatedly to fit varying category rubrics, and double-check credit typos minutes before entry cutoff.',
          rootCause:
            'Award metadata, contributor credits, and judging-compliant asset specs are never curated in a unified submission vault during project wrap-up.',
          businessImpact:
            'Missed deadlines, disqualified media specs, or omitted partner credits waste steep entry fees and forfeit hard-earned brand prestige.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.seasonal,
          category: 'Industry Recognition',
          solution: ToolSolution(
            toolName: 'AwardPack Entry Organizer',
            tagline:
              'Structured evidence gathering, credit verification, and category-fit drafting for award seasons.',
            problemItSolves:
              'Eliminates deadline-night scrambling by bundling verified assets, credits, client sign-offs, and rubric-tailored entry drafts cleanly.',
            targetUsers: [
              'Agency Awards & PR Producers',
              'Executive Creative Directors',
              'Account Supervisors',
            ],
            mainObjective:
              'Submit polished, error-free, category-aligned award entries smoothly without pulling creative teams off paying client work.',
            howItWorks: [
              'Imports exact word-count, blinding/anonymization, video spec, and deadline requirements for each targeted award show.',
              'Pulls project credits, verified outcomes, approved imagery, and music/talent clearance letters into one submission locker.',
              'Checks uploaded videos and PDFs automatically for technical spec compliance (codec, aspect ratio, duration, prohibited agency logos).',
              'Adapts core campaign narratives cleanly to emphasize the right lens per category (craft vs. effectiveness vs. media innovation).',
            ],
            keyFeatures: [
              'Award-show rubric and deadline matrix across multiple seasonal calendars',
              'Contributor credit confirmation workflow eliminating partner omissions',
              'Automated blinded-entry checker scanning text/slides for accidental agency branding',
              'Technical media-spec pre-flight checklist before entry upload',
            ],
            requiredInputData: [
              'Award category rules, word limits, and media specifications',
              'Case-study source packs, high-res masters, and wrap-up reports',
              'Internal and external partner/production credit lists',
              'Client permission and third-party rights-clearance documents',
            ],
            processingLogic: [
              'Maps campaign evidence against category judging criteria to highlight thin proof early.',
              'Validates asset metadata and scans entry copy against word caps and anonymization rules.',
              'Tracks credit confirmations and client sign-offs per entry.',
            ],
            expectedOutput: [
              'Submission-ready packet bundling tailored essays, verified specs, and credits',
              'Checklist dashboard highlighting missing clearances well before early-bird fees close',
              'Reusable archive fueling PR announcements and future credential reels',
            ],
            aiCapabilities:
              'Tailors core campaign stories cleanly to specific judging rubrics, flags accidental agency-name leaks inside anonymized entries, and catches missing evidence against award criteria.',
            thirdPartyIntegrations: [
              'Google Drive / Frame.io high-res archives',
              'Asana / Monday.com submission trackers',
              'Slack credit-confirmation pings',
              'DocuSign client release forms',
            ],
            expectedBusinessImpact: [
              'Avoids late-penalty entry surcharges and chaotic last-night scrambles',
              'Prevents accidental credit omissions harming partner and vendor relationships',
              'Lifts entry consistency by aligning evidence tightly to each show\'s judging lens',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Media metadata checker + LLM assistant',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-MKT-04',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.marketing,
          title: 'Client-Facing Benchmark & Platform-Change Briefing Preparation',
          summary:
            'Account and strategy leads spend hours every week reading scattered ad-platform updates, privacy changes, and industry shifts just to prepare informed client memos.',
          detailedExplanation:
            'Clients hire agencies not only to execute, but to interpret constant shifts across Meta, Google, TikTok, LinkedIn, AI search, and privacy regulations before those changes hurt performance. Yet every account director researches independently—duplicating effort and sending uneven advice across the agency\'s client base.',
          currentWorkflow:
            'Specialists bookmark dozens of release notes and newsletters, skim updates sporadically between calls, and draft repetitive bespoke client emails explaining the same platform update ten different ways.',
          rootCause:
            'No shared intelligence briefing workflow translates external platform updates into vertical-specific "so what" action memos tailored to affected client accounts.',
          businessImpact:
            'Duplicate research wastes senior strategist hours, while slow client heads-ups allow competitors to win trust with sharper proactive guidance.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.weekly,
          category: 'Thought Leadership',
          solution: ToolSolution(
            toolName: 'SignalBrief Client Advisories',
            tagline:
              'Curated ad-platform and market-shift digests mapped directly to affected client accounts.',
            problemItSolves:
              'Eliminates duplicated weekly research by translating platform changes into concise, account-relevant proactive advisory notes.',
            targetUsers: [
              'Strategy & Insights Teams',
              'Paid Media & SEO Directors',
              'Account Directors',
            ],
            mainObjective:
              'Help every account team look proactively sharp by sharing timely, tailored guidance on changes that actually affect each client.',
            howItWorks: [
              'Aggregates official platform release notes, privacy updates, retail-media announcements, and curated trade feeds.',
              'Filters signal from noise by tagging affected channels, verticals, and action urgency (informational vs. action required).',
              'Maps each relevant update automatically to active clients currently running that channel or ad format.',
              'Generates a crisp internal brief plus ready-to-adapt client email summary explaining practical next steps.',
            ],
            keyFeatures: [
              'Official platform-changelog monitor covering Google, Meta, TikTok, LinkedIn, and GA4',
              'Client-account impact matcher surfacing exactly which retainers care',
              'One-click client advisory draft keeping messaging consistent agency-wide',
              'Archive of historical platform changes useful for annotating performance dips',
            ],
            requiredInputData: [
              'RSS/changelog feeds from major ad and analytics platforms',
              'Active client roster tagged by live channels, verticals, and tech stacks',
              'Agency POV notes added by internal channel leads',
            ],
            processingLogic: [
              'Deduplicates overlapping news reports in favor of authoritative primary announcements.',
              'Matches update scope tags against active client channel portfolios.',
              'Synthesizes plain-language summaries separating confirmed rules from speculation.',
            ],
            expectedOutput: [
              'Weekly agency-wide Monday briefing distinguishing signal from noise',
              'Client-specific impact list alerting account teams to proactive check-ins',
              'Editable client-facing advisory blurb grounded in primary source links',
            ],
            aiCapabilities:
              'Summarizes dense developer and ad-policy changelogs into practical marketer-friendly takeaways mapped automatically against each client\'s live channel footprint.',
            thirdPartyIntegrations: [
              'Platform changelog RSS/API monitors',
              'Slack #channel-updates digests',
              'HubSpot / CRM client channel tags',
              'Notion knowledge archive',
            ],
            expectedBusinessImpact: [
              'Eliminates redundant individual reading and drafting across account teams',
              'Strengthens agency credibility as an attentive, proactive strategic partner',
              'Connects external policy shifts cleanly to client QBR performance narratives',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Feed ingestion + LLM summarizer',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-MKT-05',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.marketing,
          title: 'Agency Portfolio Tagging & Vertical Landing-Page Freshness',
          summary:
            'Prospects visiting the agency site cannot filter relevant work easily because case studies carry inconsistent tags, outdated service descriptions, and stale hero visuals.',
          detailedExplanation:
            'When an enterprise buyer from fintech, healthcare, or DTC skincare checks an agency\'s website after a referral, they want to see three immediately relevant wins. Because portfolio entries get added hastily over years with inconsistent labels ("SaaS" vs. "B2B Tech", "Paid Social" vs. "Meta Ads"), prospects leave thinking the agency lacks domain depth.',
          currentWorkflow:
            'Marketing coordinators manually review CMS items once a year, realize half the vertical landing pages feature old clients or broken links, and file low-priority dev tickets that stall behind client web builds.',
          rootCause:
            'No structured taxonomy governance or freshness auditing keeps the agency\'s own CMS aligned with evolving service positioning and active client wins.',
          businessImpact:
            'High-intent referred prospects bounce quietly when they fail to recognize relevant domain proof on the site.',
          priority: PriorityLevel.low,
          frequency: OccurrenceFrequency.quarterly,
          category: 'Demand Generation',
          solution: ToolSolution(
            toolName: 'FolioFresh Site Auditor',
            tagline:
              'Automated taxonomy hygiene, broken-link checks, and vertical showcase suggestions for agency sites.',
            problemItSolves:
              'Keeps agency portfolio pages accurately tagged, current, and tightly aligned to priority target verticals without dev-ticket backlogs.',
            targetUsers: [
              'Agency Marketing Leads',
              'Web Content Editors',
              'New Business Directors',
            ],
            mainObjective:
              'Ensure every referred prospect lands on fresh, accurately categorized work proving the agency\'s exact niche strength.',
            howItWorks: [
              'Crawls the agency CMS portfolio, vertical landing pages, and outbound links quarterly.',
              'Normalizes inconsistent industry and capability tags against one clean controlled taxonomy.',
              'Flags aging featured work, duplicate descriptions, missing alt text, broken demo embeds, and departed-client logo restrictions.',
              'Recommends stronger recent case studies ready to promote onto key vertical pages.',
            ],
            keyFeatures: [
              'Automated taxonomy normalizer merging redundant service and industry tags',
              'Portfolio freshness alert spotting outdated hero work and broken embeds',
              'SEO metadata & internal-link gap review across target service pages',
              'Logo-permission cross-check confirming showcased brands remain cleared',
            ],
            requiredInputData: [
              'Agency CMS portfolio records, tags, and landing-page copy',
              'Approved controlled taxonomy of priority verticals and services',
              'Client publicity/logo-display clearance register',
              'Site analytics showing top-visited vertical pages and bounce cues',
            ],
            processingLogic: [
              'Inspects page content and metadata to recommend standardized tag assignments.',
              'Cross-checks showcased dates and active-permission flags against the client register.',
              'Generates a prioritized CMS polish checklist ranked by prospect traffic volume.',
            ],
            expectedOutput: [
              'Quarterly portfolio-health report with one-click CMS tag cleanup patches',
              'Vertical landing-page refresh queue prioritizing highest-impact pages',
              'Broken-embed and logo-clearance hygiene log',
            ],
            aiCapabilities:
              'Classifies unstructured portfolio write-ups accurately into controlled industry/capability tags and proposes crisp summary snippets matching target vertical language.',
            thirdPartyIntegrations: [
              'Webflow / WordPress / Contentful / Sanity CMS',
              'Google Search Console / GA4',
              'Notion clearance tracker',
              'Slack quarterly audit digest',
            ],
            expectedBusinessImpact: [
              'Improves first-impression relevance for warm referrals visiting the website',
              'Eliminates neglected broken videos and outdated service labels',
              'Makes internal sales searches for live public links consistently trustworthy',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Node.js / TypeScript',
              'CMS API connectors',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'marketing-agencies-operations',
      industryId: 'marketing-agencies',
      type: DepartmentType.operations,
      overview:
          'Agency operations and delivery teams keep creative momentum and paid-media execution airtight—taming scattered client feedback loops, catching media pacing/overspend errors instantly, streamlining asset onboarding, automating client reports, and enforcing pre-launch QA.',
      problems: [
        BusinessProblem(
          id: 'AGY-OPS-01',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.operations,
          title: 'Multi-Channel Creative Feedback & Version-Approval Loop Fragmentation',
          summary:
            'Client feedback arrives simultaneously via Slack, email replies, Figma comments, Frame.io notes, and verbal call remarks—causing conflicting edits and wrong-version launches.',
          detailedExplanation:
            'A single campaign asset often passes through brand managers, product marketers, legal reviewers, and founders across multiple tools. One stakeholder emails "tweak the headline," another comments on an old PDF attachment, and a third verbally approves a slightly different color in a Zoom call. Designers lose hours reconciling contradictions and risk exporting unapproved finals.',
          currentWorkflow:
            'Producers screenshot comments from five channels, paste them manually into Asana/ClickUp tasks, ping stakeholders to resolve contradictory opinions, and scramble right before launch checking which Google Drive file actually represents the legally approved final.',
          rootCause:
            'Creative approval feedback is distributed across ad-hoc communication channels rather than consolidated into one single version-locked decision record.',
          businessImpact:
            'Exhausted creative teams churn through extra unpaid revision cycles, timelines slip past media start dates, and costly launch errors hit live ad accounts.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.daily,
          category: 'Creative Production',
          solution: ToolSolution(
            toolName: 'ProofSync Approval Hub',
            tagline:
              'Unified feedback consolidation, contradiction detection, and version-locked sign-off for creative teams.',
            problemItSolves:
              'Gathers fragmented client comments from email, Slack, Figma, and calls into one clean revision checklist tied to the exact asset version.',
            targetUsers: [
              'Integrated Producers & Project Managers',
              'Art Directors & Motion Designers',
              'Account Managers',
              'Client Approvers',
            ],
            mainObjective:
              'Deliver crisp, conflict-free revision rounds and an unmistakable audit record proving which exact creative version cleared launch.',
            howItWorks: [
              'Collects feedback mentions linked to an active asset from email, Slack Connect, Figma, Frame.io, and meeting transcripts.',
              'Deduplicates repeated notes and explicitly flags contradictory stakeholder requests ("Legal says remove X; CMO says emphasize X") before creative work starts.',
              'Transforms resolved notes into a clean numbered designer checklist anchored to the specific asset version.',
              'Locks final approved files with timestamped sign-off stamps (brand + legal) ready for trafficking.',
            ],
            keyFeatures: [
              'Cross-channel feedback collector uniting email, Slack, Figma, and Frame.io',
              'Contradiction detector highlighting conflicting reviewer instructions early',
              'Version-locked approval stamp separating "final v7" from unapproved drafts',
              'Remaining-revision-round counter linking transparently to SOW limits',
            ],
            requiredInputData: [
              'Active creative asset versions and project task IDs',
              'Reviewer threads from email, Slack Connect, Figma, and Frame.io',
              'Meeting transcript excerpts tied to creative review calls',
              'Required stakeholder approver chain (e.g., Brand + Legal)',
            ],
            processingLogic: [
              'Clusters comments referencing the same frame, copy line, or deliverable asset.',
              'Detects opposing instructions between stakeholders and pauses designer handoff until reconciled.',
              'Records immutable sign-off state before unlocking "ready to traffic" status.',
            ],
            expectedOutput: [
              'Single consolidated, conflict-resolved revision brief per round',
              'Stakeholder escalation card highlighting unresolved disagreements',
              'Verified final-approval certificate attached to launch trafficking tickets',
            ],
            aiCapabilities:
              'Uses semantic clustering to merge duplicate feedback across platforms, spots conflicting stakeholder directives automatically, and translates loose verbal notes into crisp actionable edits.',
            thirdPartyIntegrations: [
              'Figma / Frame.io / Ziflow',
              'Slack Connect / Gmail / Outlook',
              'Asana / ClickUp / Monday.com',
              'Google Drive / Dropbox final vaults',
            ],
            expectedBusinessImpact: [
              'Stops wasted rework caused by designers acting on outdated or conflicting comments',
              'Prevents accidental publication of unapproved creative variants',
              'Gives producers clear visibility into revision-round creep in real time',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'LLM feedback synthesizer',
              'PostgreSQL + webhook connectors',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-OPS-02',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.operations,
          title: 'Media-Buying Pacing Errors, Flighting Mismatches & Overspend Alerts',
          summary:
            'Paid-media buyers manage dozens of client budgets across Google, Meta, TikTok, and LinkedIn—where one typo in daily cap or flight end-date can burn thousands overnight.',
          detailedExplanation:
            'Agencies are financially accountable for client media budgets. Manual daily budget entry, forgotten promo end-dates, misplaced decimal points, platform auto-pacing surges, and cross-currency ad accounts create acute liability. Checking pacing sheets manually once a week lets overspend or severe under-pacing go unnoticed until budgets are blown or monthly goals miss completely.',
          currentWorkflow:
            'Media buyers open multiple ad managers every morning, export spend CSVs into shared Google Sheets pacing trackers, visually check spend-to-date versus linear targets, and occasionally catch paused campaigns or runaway budgets days too late.',
          rootCause:
            'Approved insertion-order flight rules and budgets sit disconnected from real-time ad-platform spend telemetry and automated circuit-breaker alerts.',
          businessImpact:
            'Unplanned media overspend triggers painful agency make-goods and damaged trust, while silent under-delivery wastes client peak-season opportunities.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.continuous,
          category: 'Media Operations',
          solution: ToolSolution(
            toolName: 'PaceGuard Media Monitor',
            tagline:
              'Real-time flight pacing, cap verification, and anomaly circuit-breaker alerts across ad platforms.',
            problemItSolves:
              'Catches runaway spend, expired promos still running, and stalled delivery immediately across every client ad account.',
            targetUsers: [
              'Paid Media Buyers & Traders',
              'Media Operations Directors',
              'Client Account Leads',
            ],
            mainObjective:
              'Protect every dollar of client media spend with continuous budget alignment, flight-date enforcement, and zero spreadsheet lag.',
            howItWorks: [
              'Syncs approved media-plan budgets, start/end flight dates, and target daily pacing curves per client and platform.',
              'Polls live spend, active ad statuses, conversion tags, and currency settings across Google, Meta, TikTok, LinkedIn, and DSPs.',
              'Flags immediate anomalies: over/under pacing bands, active spend past flight end date, zero-conversion tracking drops, or sharp CPC spikes.',
              'Dispatches urgent Slack/SMS alerts to assigned buyers and backup leads so caps adjust before significant budget variance accrues.',
            ],
            keyFeatures: [
              'Unified multi-client, multi-currency pacing matrix comparing actual vs. IO flight',
              'Hard flight-end watchdog catching expired promo campaigns still spending',
              'Sudden-velocity & tracking-drop anomaly detector (broken pixels/UTMs)',
              'Automated backup escalation when a primary buyer is off shift or OOO',
            ],
            requiredInputData: [
              'Approved media plans, insertion-order budgets, and flight dates',
              'Live API spend, status, and conversion metrics from ad platforms',
              'Account ownership rosters and OOO escalation rules',
            ],
            processingLogic: [
              'Computes expected cumulative spend adjusted for weekday/weekend or custom pacing weights.',
              'Evaluates actual spend velocity against variance tolerances and hard budget ceilings.',
              'Detects anomalous drops in impressions or conversion events indicating broken tracking.',
            ],
            expectedOutput: [
              'Live traffic-light pacing cockpit covering every active client account',
              'Real-time Slack/SMS anomaly alerts citing exact campaign ID and burn trajectory',
              'End-of-month reconciliation export comparing IO budget vs. actual platform spend',
            ],
            aiCapabilities:
              'Uses anomaly detection accounting for day-of-week and seasonal patterns to separate normal auction swings from true pacing bugs, sudden tracking failures, or runaway bids.',
            thirdPartyIntegrations: [
              'Google Ads / Meta Marketing API / TikTok / LinkedIn APIs',
              'The Trade Desk / DV360 DSP feeds',
              'Slack / PagerDuty urgent buyer alerts',
              'Google Sheets / Looker pacing mirrors',
            ],
            expectedBusinessImpact: [
              'Prevents costly agency make-goods caused by unspotted overspend or expired flights',
              'Catches broken client conversion tracking before days of spend go blind',
              'Eliminates tedious daily CSV exports into manual pacing spreadsheets',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + anomaly engine',
              'TimescaleDB / PostgreSQL',
              'Ad-platform OAuth sync workers',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-OPS-03',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.operations,
          title: 'Client Onboarding Asset, Ad-Account & Brand-Guideline Collection Chaos',
          summary:
            'Newly signed retainers stall during weeks one and two while account managers chase Meta Business Manager invites, GA4 access, high-res logos, legal disclaimers, and product lists.',
          detailedExplanation:
            'Kickoff enthusiasm fades quickly when delivery waits on fragmented client homework. Clients send wrong ad-account IDs, low-resolution logo PNGs pulled from websites, broken Drive links, or partial analytics permissions. Account managers play polite IT helpdesk across long email chains, delaying launch dates and shortening first-month impact.',
          currentWorkflow:
            'After signature, account leads email a long bulleted checklist of access steps, attach PDF guides, follow up manually item by item, discover missing permissions right before campaign build, and reschedule kickoff milestones repeatedly.',
          rootCause:
            'Onboarding relies on static email checklists with no live permission verification or guided client upload validation.',
          businessImpact:
            'Sluggish kickoffs undermine early client confidence, compress launch windows, and consume non-billable account-management hours.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Client Onboarding',
          solution: ToolSolution(
            toolName: 'KickoffKit Client Intake',
            tagline:
              'Guided client onboarding portal verifying ad-account access, brand assets, and legal requirements automatically.',
            problemItSolves:
              'Turns messy post-signature email chases into a brisk, self-verified client portal so delivery launches on schedule.',
            targetUsers: [
              'Account Managers',
              'Client Onboarding Coordinators',
              'Paid Media & Analytics Specialists',
              'New Agency Clients',
            ],
            mainObjective:
              'Collect 100% verified assets, brand rules, and platform access cleanly prior to internal production kickoff.',
            howItWorks: [
              'Generates a branded, service-specific onboarding portal the moment a deal signs (paid social, SEO, web, creative).',
              'Walks clients step by step through granting exact platform access (Meta, Google Ads, GA4, Shopify, CMS) with visual micro-guides.',
              'Validates uploaded brand assets automatically (vector vs. blurry PNG logos, font files, color specs, approved legal disclosures).',
              'Sends gentle consolidated reminders listing only missing items and green-lights internal team kickoff once complete.',
            ],
            keyFeatures: [
              'Dynamic onboarding checklist tailored to purchased service modules',
              'Automated check verifying vector logo format, asset resolution, and live shared links',
              'Guided partner-access verification replacing confusing email instructions',
              'Single status progress bar visible to both client sponsors and agency producers',
            ],
            requiredInputData: [
              'Signed SOW service modules defining required intake bundle',
              'Client contacts, stakeholders, and technical admins',
              'Uploaded brand guides, vector logos, fonts, product feeds, and legal notes',
              'Verified ad/analytics account IDs and access tokens',
            ],
            processingLogic: [
              'Spawns tailored task blocks based on contracted channels and deliverables.',
              'Validates uploaded file types/resolutions and tests read-access handshakes where APIs allow.',
              'Notifies internal production teams only after critical-path blockers clear.',
            ],
            expectedOutput: [
              'Verified client asset vault organized cleanly in Drive/Notion',
              'Access-readiness checklist signed off for media and analytics teams',
              'Automated gentle reminder digest for outstanding client items',
            ],
            aiCapabilities:
              'Extracts brand colors, typography, tone rules, and prohibited legal phrases from uploaded PDF brand books automatically to populate the agency\'s creative brief.',
            thirdPartyIntegrations: [
              'Google Drive / Dropbox / Notion',
              'Asana / ClickUp / Monday.com',
              'HubSpot / Salesforce deal-won triggers',
              'Leadsie / ad-platform access connectors',
            ],
            expectedBusinessImpact: [
              'Delivers a polished, confidence-building first impression right after contract signature',
              'Removes repetitive IT-troubleshooting emails from account managers\' weeks',
              'Prevents launch delays caused by missing permissions found on build day',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'Document/brand-book parser',
              'PostgreSQL + S3 vault',
            ],
            relatedBlueprintId: 'bp-customer-support',
          ),
        ),
        BusinessProblem(
          id: 'AGY-OPS-04',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.operations,
          title: 'Cross-Platform Campaign Reporting & Executive Narrative Assembly',
          summary:
            'Analysts and account leads spend days each week pulling screenshots and reconciling conflicting attribution figures into slide decks clients barely skim.',
          detailedExplanation:
            'Every ad platform counts conversions differently, while GA4, Shopify, and HubSpot tell slightly different revenue stories. Analysts stitch tables into Looker or Slides manually, debate discrepancies in Slack, and write executive summaries explaining what moved, why, and what changes next month—delaying strategic discussions.',
          currentWorkflow:
            'Before weekly calls or QBRs, junior analysts export CSVs from five platforms, paste screenshots into Google Slides, hand-write bullet takeaways late the night before, and field unexpected client questions about mismatched conversion totals.',
          rootCause:
            'Disconnected platform metrics lack standardized reconciliation notes and automated first-pass narrative drafting tied to logged campaign changes.',
          businessImpact:
            'Massive recurring reporting overhead squeezes retainer margins while leaving senior account leads with less time to focus on actual optimization strategy.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Client Reporting',
          solution: ToolSolution(
            toolName: 'StoryDeck Report Copilot',
            tagline:
              'Automated multi-platform reporting synced with change-logs and concise executive commentary.',
            problemItSolves:
              'Replaces weekly CSV-and-screenshot slide assembly with reconciled metric views and grounded strategic narrative drafts.',
            targetUsers: [
              'Analytics & Reporting Specialists',
              'Account Managers & Directors',
              'Client CMOs / Marketing Leads',
            ],
            mainObjective:
              'Deliver honest, clear, action-oriented performance narratives consistently while reclaiming analyst hours for deeper optimization.',
            howItWorks: [
              'Pulls standardized metrics across ad platforms, GA4, CRM/ecommerce backends, and internal campaign-change logs.',
              'Reconciles window/attribution differences explicitly so decks display clear "source of truth" footnotes.',
              'Correlates performance shifts with concrete logged actions (new creative batch launched, landing page swap, budget shift, platform outage).',
              'Drafts crisp executive bullets covering wins, watch-outs, and recommended next-week tests for human review.',
            ],
            keyFeatures: [
              'Attribution-variance explainer clarifying platform vs. CRM/GA4 gaps cleanly',
              'Change-log correlation linking metric shifts to creative or bid edits',
              'One-click branded deck / portal export ready for weekly check-ins or QBRs',
              'Grounded "no hallucinated numbers" verification citing exact source API figures',
            ],
            requiredInputData: [
              'Ad-platform performance exports (Google, Meta, TikTok, LinkedIn)',
              'GA4, Shopify, or HubSpot/Salesforce revenue & pipeline outcomes',
              'Internal campaign change log (launches, pauses, creative swaps, promos)',
            ],
            processingLogic: [
              'Computes period-over-period deltas deterministically in SQL/Python before any narrative touches an LLM.',
              'Pairs significant movers with overlapping change-log annotations and seasonality notes.',
              'Generates structured executive takeaways citing exact verified values.',
            ],
            expectedOutput: [
              'Weekly client-ready executive summary and slide/portal snapshot',
              'Actionable test-and-learn queue derived from creative/channel movers',
              'QBR trend digest highlighting cumulative strategic progress',
            ],
            aiCapabilities:
              'Uses LLM narrative generation strictly constrained to deterministically calculated warehouse tables to draft clear "what happened / why / what next" commentary and flag creative fatigue.',
            thirdPartyIntegrations: [
              'Supermetrics / Fivetran / BigQuery',
              'GA4 / Shopify / HubSpot / Salesforce',
              'Google Slides / Looker Studio / Pitch',
              'Slack / Asana change-log pulls',
            ],
            expectedBusinessImpact: [
              'Reclaims repetitive reporting hours across analysts and account managers weekly',
              'Elevates client calls from reading numbers aloud to debating strategic next tests',
              'Builds client trust by addressing cross-platform attribution gaps transparently',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + dbt/SQL metrics layer',
              'BigQuery / Snowflake',
              'LLM commentary service',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-OPS-05',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.operations,
          title: 'Ad-Spec Compliance, Platform Policy & Rights-Expiry Pre-Launch QA',
          summary:
            'Campaign launches stumble over broken UTM links, rejected platform ad copy, mismatched landing pages, or talent/music usage licenses expiring silently on live ads.',
          detailedExplanation:
            'Launching modern omnichannel campaigns involves dozens of tiny failure points: wrong pixel events, typos in promotional codes, mismatched aspect ratios, restricted healthcare/finance ad claims, broken UTM parameters, and paid stock/influencer usage windows expiring after 90 days. Missing one usage expiration exposes both agency and client to steep copyright takedowns.',
          currentWorkflow:
            'Trafficking specialists click through URLs manually, eyeball aspect ratios in Drive, skim ad policies by memory, and track influencer/stock licensing expiry dates inside forgotten spreadsheets.',
          rootCause:
            'Pre-launch QA relies on hurried human checklists rather than automated URL, policy, UTM, and asset-rights verification.',
          businessImpact:
            'Disapproved ads delay launch calendars, broken tracking pollutes optimization data, and expired usage licenses spark legal penalties and awkward client apologies.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.daily,
          category: 'Trafficking & QA',
          solution: ToolSolution(
            toolName: 'LaunchCheck QA & Rights Guard',
            tagline:
              'Automated pre-launch campaign verification covering UTMs, ad specs, policies, and talent-rights expiries.',
            problemItSolves:
              'Catches broken links, disapproved copy risks, formatting glitches, and expiring influencer/music licenses before campaigns air or overstay.',
            targetUsers: [
              'Ad Traffickers & Media Ops',
              'Creative Producers',
              'Legal / Rights-Clearance Coordinators',
            ],
            mainObjective:
              'Achieve crisp, error-free campaign launches and airtight post-launch protection against expired talent or stock usage rights.',
            howItWorks: [
              'Scans final launch sheets for valid HTTP responses, HTTPS security, properly formatted UTM tags, and promo-code consistency on destination pages.',
              'Validates asset dimensions, file weights, safe zones, and duration specs against target platform rules (Reels, TikTok, YouTube, Display).',
              'Flags copy or visual elements prone to platform policy rejections (personal attributes, medical/financial overclaims, trademark terms).',
              'Maintains a living asset-rights registry alerting teams 30/14/3 days before influencer, actor, photography, or music usage rights expire.',
            ],
            keyFeatures: [
              'Automated live-URL, mobile-load, UTM-taxonomy, and discount-code verifier',
              'Multi-platform aspect-ratio, safe-zone, and file-spec pre-flight check',
              'Ad-policy risk linter catching common Meta/Google/TikTok rejection triggers',
              'Usage-rights expiration ledger mapped to active live ad IDs',
            ],
            requiredInputData: [
              'Trafficking spreadsheets with destination URLs, UTMs, and copy variants',
              'Final video/image creative files awaiting launch',
              'Platform ad-policy and spec matrices',
              'Signed talent, influencer, music, and stock licensing contracts',
            ],
            processingLogic: [
              'Executes headless link, redirect, and UTM-schema tests against destination pages.',
              'Extracts media dimensions/bitrate and parses copy against platform policy rules.',
              'Links live ad IDs to license end-dates to trigger takedown or renewal workflows automatically.',
            ],
            expectedOutput: [
              'Pass/fail pre-launch QA scorecard pinpointing exact fixes needed',
              'Policy-risk rewrite hints preventing avoidable platform disapprovals',
              'Rights-expiry calendar paired with list of exact live ads to pause or renew',
            ],
            aiCapabilities:
              'Combines vision/OCR ad-text checks against platform policy rules with contract PDF extraction to pull exact usage territories, channels, and expiration dates.',
            thirdPartyIntegrations: [
              'Meta / Google / TikTok Ads APIs',
              'Frame.io / Google Drive',
              'Asana / ClickUp launch checklists',
              'DocuSign talent/usage contracts',
            ],
            expectedBusinessImpact: [
              'Prevents embarrassing launch-day broken links, missing UTMs, and rejected ads',
              'Protects agency and clients from costly expired talent or music usage claims',
              'Standardizes QA thoroughness even during high-pressure holiday launch crunches',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + Playwright URL checker',
              'FFmpeg/vision validator + OCR',
              'PostgreSQL',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
      ],
    ),
    DepartmentSection(
      id: 'marketing-agencies-finance',
      industryId: 'marketing-agencies',
      type: DepartmentType.finance,
      overview:
          'Agency finance teams defend net profitability across fast-moving engagements—preventing unbilled retainer over-servicing, reconciling pass-through media vendor invoices, forecasting project margins, accelerating milestone billing, and auditing shoot/usage markups.',
      problems: [
        BusinessProblem(
          id: 'AGY-FIN-01',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.finance,
          title: 'Unbilled Over-Servicing Hours vs. Retainer Cap Tracking Gaps',
          summary:
            'Finance only discovers that clients blew past monthly retainer hour caps after month-end closes—leaving excess labor unbilled and unrecoverable.',
          detailedExplanation:
            'Retainer agreements grant fixed monthly fees anchored to agreed hour budgets or deliverable counts. Because creative and account staff log time irregularly—or only at month-end—burn rates remain invisible until 130% or 150% of the retainer is already consumed. Asking a client to pay retroactively for overages weeks later almost always ends in write-offs.',
          currentWorkflow:
            'Controllers pull consolidated timesheet CSVs on the fifth business day of the next month, spot red-ink accounts exceeding monthly caps, and hold frustrating retrospective conversations with account leads who say "they just needed a few extra iterations."',
          rootCause:
            'Timesheet actuals and cap alerts run strictly in arrears on monthly accounting cadences rather than tracking live burn mid-month.',
          businessImpact:
            'Chronic unbilled over-servicing silently cannibalizes agency profit margins and masks which flagship logos are actually subsidizing losses.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.weekly,
          category: 'Retainer Governance',
          solution: ToolSolution(
            toolName: 'CapWatch Retainer Ledger',
            tagline:
              'Mid-month retainer burn-rate tracking preventing silent over-servicing before month-end write-offs.',
            problemItSolves:
              'Surfaces fast-burning retainers early enough to rebalance scope, log paid overages, or renegotiate fees cleanly.',
            targetUsers: [
              'Agency CFO / Finance Controllers',
              'Account Directors',
              'Operations & Production Leads',
            ],
            mainObjective:
              'Protect realized agency hourly rates by aligning weekly team effort visibly with contractual retainer caps.',
            howItWorks: [
              'Syncs contractual monthly hour/fee caps, rollover rules, and rate cards for every active retainer.',
              'Aggregates logged timesheets alongside scheduled upcoming task hours inside the current billing window.',
              'Alerts account directors automatically when an account crosses 60%, 80%, or 95% burn ahead of calendar pace.',
              'Suggests clean operational choices: pause non-urgent tasks until next month, draft an overage approval, or log approved goodwill investment.',
            ],
            keyFeatures: [
              'Mid-month burn-vs-calendar pacing bars by client and discipline',
              'Late-timesheet nudge catching unlogged team days distorting live burn',
              'Rollover-pool and quarterly reconciliation ledger supporting complex contracts',
              'Realized effective-rate scorecard contrasting billed fee vs. true labor cost',
            ],
            requiredInputData: [
              'Active retainer SOW fee caps, rollover terms, and hourly overage rates',
              'Weekly employee and contractor timesheets',
              'Internal labor cost rates by role/seniority',
              'Scheduled task hours remaining in the current month',
            ],
            processingLogic: [
              'Compares actual-plus-committed effort against linear calendar progression.',
              'Projects month-end landing fee coverage and highlights unrecoverable overage exposure.',
              'Records explicit account-lead actions (rebalance vs. bill overage vs. intentional investment).',
            ],
            expectedOutput: [
              'Weekly retainer-health digest delivered privately to Finance and Account Leads',
              'Client-facing transparent utilization recap ready for monthly check-ins',
              'Approved overage billing schedule feeding straight into invoicing',
            ],
            aiCapabilities:
              'Forecasts month-end overrun likelihood based on trailing weekly velocity plus remaining open project tasks and flags chronic under-priced client accounts.',
            thirdPartyIntegrations: [
              'Harvest / Productive / Scoro / Toggl',
              'QuickBooks Online / Xero / NetSuite',
              'Slack timesheet & burn alerts',
              'HubSpot / Asana project IDs',
            ],
            expectedBusinessImpact: [
              'Replaces painful month-end write-off surprises with timely mid-month adjustments',
              'Reveals true account-by-account profitability to guide renewal pricing',
              'Strengthens client trust through transparent, proactive retainer pacing updates',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI',
              'PostgreSQL',
              'ERP & timesheet sync workers',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
        BusinessProblem(
          id: 'AGY-FIN-02',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.finance,
          title: 'Pass-Through Media Vendor Invoice Reconciliation vs. Insertion Orders',
          summary:
            'Reconciling hundreds of monthly vendor bills (ad platforms, publishers, influencers, ad-tech fees) against signed IOs and delivered spend creates massive AP bottlenecks and leakage.',
          detailedExplanation:
            'Full-service and media agencies often act as paying agent—receiving bills from publishers, DSPs, Google/Meta, stock houses, and creators, then re-billing clients cleanly with approved fees or zero-markup pass-through. Subtle variances (FX fees, extra impressions billed above IO caps, wrong client code, duplicate creator invoices) easily slip through during rushed month-end billing.',
          currentWorkflow:
            'AP clerks download publisher PDFs, cross-check line items against Excel media plans manually, email media buyers asking "is this publisher bill valid?", split multi-client Meta/Google invoices manually, and key client pass-through bills into accounting software.',
          rootCause:
            'Insertion orders, actual platform-delivery logs, and vendor invoice PDFs sit disconnected across media teams and finance AP queues.',
          businessImpact:
            'Overpayments eat straight out of agency working capital, delayed client pass-through invoices squeeze cash flow, and messy reconciliations erode client audit trust.',
          priority: PriorityLevel.critical,
          frequency: OccurrenceFrequency.monthly,
          category: 'Media Billing',
          solution: ToolSolution(
            toolName: 'MediaBill IO Reconciler',
            tagline:
              'Automated three-way matching across insertion orders, actual ad delivery, and vendor invoices.',
            problemItSolves:
              'Eliminates manual month-end media billing chaos by validating every vendor PDF against signed IO ceilings and delivered platform spend.',
            targetUsers: [
              'Agency Media Billing Specialists',
              'AP / AR Accountants',
              'Media Operations Directors',
            ],
            mainObjective:
              'Verify every pass-through media and vendor dollar accurately before paying suppliers or invoicing clients.',
            howItWorks: [
              'Extracts vendor, campaign reference, flight window, impressions/spend, taxes, and agency fee terms from incoming PDF/CSV invoices.',
              'Runs automated three-way reconciliation matching billed lines against approved insertion orders and actual ad-server delivery reports.',
              'Splits consolidated multi-client ad-platform credit-card statements accurately by client campaign ID.',
              'Generates balanced client pass-through draft invoices and flags exact short-pay disputes back to media buyers.',
            ],
            keyFeatures: [
              'Line-level invoice OCR built for publisher, DSP, and influencer billing formats',
              'Automated IO cap and delivery-variance tolerance checking',
              'Multi-client platform-card statement splitter eliminating manual allocations',
              'Audit-ready backup packet attaching matched PDFs to client invoices',
            ],
            requiredInputData: [
              'Signed insertion orders and approved media plans',
              'Ad-platform actual spend/delivery exports (Google, Meta, DSPs, publishers)',
              'Incoming vendor invoice PDFs and consolidated corporate card statements',
              'Client pass-through markup/commission rules',
            ],
            processingLogic: [
              'Links extracted invoice identifiers to corresponding IO and client job codes.',
              'Computes billed vs. contracted vs. delivered variance per line item.',
              'Routes over-billed/unmatched lines to dispute approval and syncs verified lines to AR/AP.',
            ],
            expectedOutput: [
              'Three-way match verification board distinguishing clean vs. disputed vendor bills',
              'Balanced client pass-through draft invoices bundled with source receipts',
              'Working-capital aging tracker comparing payable due dates vs. client cash receipts',
            ],
            aiCapabilities:
              'Uses layout-aware document AI to parse irregular publisher/influencer invoices, map cryptic campaign descriptions to client IO codes, and detect duplicate billing windows.',
            thirdPartyIntegrations: [
              'QuickBooks Online / Xero / NetSuite / Advantage',
              'Google Ads / Meta / DSP billing feeds',
              'Bill.com / Ramp / Divvy corporate cards',
              'Bionic / Prisma media-buying plans',
            ],
            expectedBusinessImpact: [
              'Prevents unrecoverable agency cash leakage from over-billed or duplicate vendor invoices',
              'Accelerates month-end pass-through billing cycles to improve agency cash flow',
              'Builds rock-solid audit transparency for enterprise procurement clients',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + OCR/LLM extraction',
              'PostgreSQL',
              'ERP & card-feed connectors',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
        BusinessProblem(
          id: 'AGY-FIN-03',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.finance,
          title: 'Project-Margin & Effective-Rate Forecasting Across Active Retainers',
          summary:
            'Leadership sees overall bank-balance health but lacks forward-looking visibility into which active projects, retainers, and client teams will finish profitable vs. underwater.',
          detailedExplanation:
            'Agency revenue recognition shifts constantly across fixed-fee builds, monthly retainers, freelancer bursts, and pass-through production expenses. Looking solely at bank balances or last quarter\'s P&L hides brewing margin erosion when a senior-heavy pod runs over budget on a flagship fixed-fee launch.',
          currentWorkflow:
            'CFOs or fractional finance leads stitch Excel forecasts once a month mixing CRM stage weights, timesheet exports, freelancer POs, and billing schedules—arriving too late to adjust team seniority or scope mid-flight.',
          rootCause:
            'Revenue schedules, internal labor cost rates, freelance commitments, and remaining estimated-to-complete hours live in separate tools.',
          businessImpact:
            'Blind margin forecasting causes unexpected profit dips, reactive hiring freezes, and under-informed decisions about which clients deserve renewal investment.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.monthly,
          category: 'Profitability Analytics',
          solution: ToolSolution(
            toolName: 'MarginCast Agency FP&A',
            tagline:
              'Live gross-margin, effective-rate, and cash-flow forecasting across retainers and fixed-fee projects.',
            problemItSolves:
              'Gives founders and CFOs an accurate forward view of true delivery profit per client—net of pass-throughs, freelancers, and internal seniority costs.',
            targetUsers: [
              'Agency Founders / CEOs',
              'CFO / Fractional Finance Leads',
              'VP of Operations',
            ],
            mainObjective:
              'Separate vanity top-line billing from genuine agency gross income (AGI) and forecast profitability early enough to steer staffing decisions.',
            howItWorks: [
              'Combines active fee schedules, internal fully loaded hourly cost rates, freelancer POs, and pass-through deductions to calculate true AGI.',
              'Forecasts Estimate-at-Completion (EAC) margins by blending actual hours burned with scheduled remaining delivery allocations.',
              'Simulates staffing and pipeline scenarios ("if we win Pitch X and keep Retainer Y, do we need 2 FTEs or bench freelancers?").',
              'Ranks accounts and service lines by realized effective rate and margin stability ahead of renewals.',
            ],
            keyFeatures: [
              'True AGI (net of media/production pass-throughs) margin tracking by client',
              'Estimate-at-Completion forecasting catching drifting fixed-fee projects early',
              'Seniority-mix alert showing junior tasks consuming expensive director hours',
              '90-day hiring and cash-flow runway simulator tied to weighted CRM pipeline',
            ],
            requiredInputData: [
              'Contracted fees, billing milestones, and pass-through deductions',
              'Internal employee loaded cost rates and freelance PO commitments',
              'Historical timesheets and future resource-allocation schedules',
              'Weighted CRM new-business pipeline forecasts',
            ],
            processingLogic: [
              'Deducts external pass-throughs deterministically to isolate real agency revenue.',
              'Computes remaining estimated effort cost plus committed vendor POs against remaining unbilled/recognized revenue.',
              'Runs Monte Carlo / sensitivity bands over weighted pipeline close probabilities.',
            ],
            expectedOutput: [
              'Executive margin leaderboard ranking healthy, watch-list, and underwater accounts',
              'Rolling 90-day AGI, profit, and staffing capacity forecast',
              'Actionable renewal-pricing briefing citing realized hourly rate history',
            ],
            aiCapabilities:
              'Detects early margin-drift patterns on fixed-fee builds, surfaces hidden seniority over-staffing, and generates plain-English monthly CFO commentary explaining forecast swings.',
            thirdPartyIntegrations: [
              'QuickBooks Online / Xero / NetSuite',
              'Harvest / Productive / Float / Scoro',
              'HubSpot / Pipedrive / Salesforce CRM',
              'Gusto / Rippling payroll cost sync',
            ],
            expectedBusinessImpact: [
              'Replaces trailing spreadsheet surprises with proactive mid-quarter margin steering',
              'Confirms which service lines and niches genuinely drive sustainable agency profit',
              'Gives founders calmer confidence when timing permanent full-time hires',
            ],
            complexity: ComplexityLevel.high,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + forecasting engine',
              'PostgreSQL',
              'ERP & resource-sync connectors',
            ],
            relatedBlueprintId: 'bp-predictive-ops',
          ),
        ),
        BusinessProblem(
          id: 'AGY-FIN-04',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.finance,
          title: 'Milestone Billing Triggers & Delayed Client PO/Approval Sign-Offs',
          summary:
            'Completed campaign phases sit unbilled for weeks because Finance lacks confirmation that milestones cleared or the client\'s procurement PO hasn\'t arrived yet.',
          detailedExplanation:
            'Project-based scopes typically invoice on milestone triggers (kickoff deposit, strategy sign-off, production wrap, final launch). Because project managers rarely alert Finance immediately when a milestone delivers—and enterprise client AP teams reject any invoice lacking a valid PO number—cash conversion stretches painfully across quarters.',
          currentWorkflow:
            'Finance reviews a static billing spreadsheet once a month, emails PMs asking "did Phase 2 finish yet?", generates draft invoices lacking freshly issued client PO numbers, and watches AR aging creep past Net-45 or Net-60.',
          rootCause:
            'Project milestone completions, PO exhaustion tracking, and accounts-receivable invoicing run inside disconnected team silos.',
          businessImpact:
            'Slow billing creates avoidable working-capital crunches, forcing agencies to float payroll and freelancer payouts while earned revenue sits uninvoiced.',
          priority: PriorityLevel.high,
          frequency: OccurrenceFrequency.weekly,
          category: 'Accounts Receivable',
          solution: ToolSolution(
            toolName: 'MilestoneBill AR Trigger',
            tagline:
              'Automated milestone-to-invoice handoffs with proactive client PO exhaustion tracking.',
            problemItSolves:
              'Eliminates unbilled finished work and PO-rejection payment delays by linking delivery sign-offs straight to ready-to-send invoices.',
            targetUsers: [
              'AR / Billing Coordinators',
              'Agency Project Managers',
              'Account Directors',
            ],
            mainObjective:
              'Invoice earned project milestones cleanly within hours of approval and renew client POs before balances run dry.',
            howItWorks: [
              'Stores milestone billing schedules, required sign-off proof, and active client PO numbers/ceilings per SOW.',
              'Prompts the PM automatically for one-click billing clearance the instant a milestone task or client sign-off completes.',
              'Monitors remaining PO balance across cumulative invoices and alerts account teams to request PO renewals before hitting 80%.',
              'Pushes complete, PO-validated draft invoices into accounting with automated polite aging reminders attached.',
            ],
            keyFeatures: [
              'Delivery-to-invoice trigger linking PM task sign-off straight to AR drafts',
              'Client PO balance and expiry watchdog preventing procurement rejections',
              'One-click attachment of milestone sign-off proof satisfying enterprise AP rules',
              'Escalation cadence shifting friendly billing nudges to account-lead follow-up',
            ],
            requiredInputData: [
              'Signed SOW milestone billing schedules and payment terms',
              'Client procurement PO numbers, balances, and expiration dates',
              'PM tool milestone completion statuses and client sign-off PDFs',
              'Accounting AR invoice payment statuses',
            ],
            processingLogic: [
              'Matches milestone approval timestamps against scheduled invoice dates and active PO capacity.',
              'Blocks invoice release automatically if PO balance is insufficient, routing a renewal ask immediately.',
              'Tracks overdue aging and drafts context-aware collection messages citing exact deliverables.',
            ],
            expectedOutput: [
              'Weekly "ready to bill" draft invoice queue with attached milestone proofs',
              'Early PO-renewal request queue for enterprise procurement accounts',
              'AR cash-inflow calendar projecting verified near-term collections',
            ],
            aiCapabilities:
              'Parses incoming client PO PDFs to extract exact line ceilings, vendor codes, and billing instructions, minimizing manual setup errors and rejected submissions.',
            thirdPartyIntegrations: [
              'QuickBooks Online / Xero / NetSuite',
              'Asana / ClickUp / Productive / Monday.com',
              'DocuSign milestone sign-offs',
              'Slack / Gmail billing alerts',
            ],
            expectedBusinessImpact: [
              'Accelerates cash conversion by eliminating forgotten "delivered but unbilled" phases',
              'Prevents frustrating Net-60 resets caused by missing or exhausted client PO numbers',
              'Frees Finance from chasing PMs individually every month-end',
            ],
            complexity: ComplexityLevel.medium,
            suggestedTechStack: [
              'Flutter Web',
              'Node.js / TypeScript',
              'PostgreSQL',
              'Accounting & PM webhooks',
            ],
            relatedBlueprintId: 'bp-workflow-automation',
          ),
        ),
        BusinessProblem(
          id: 'AGY-FIN-05',
          industryId: 'marketing-agencies',
          industryName: 'Marketing & Advertising Agencies',
          department: DepartmentType.finance,
          title: 'Production Shoot Expense & Third-Party Usage-Fee Markup Audit Leakage',
          summary:
            'Props, catering, rush couriers, stock assets, gear rentals, and talent buyouts scatter across producer credit cards—leaving billable expenses unreimbursed or missing contracted markups.',
          detailedExplanation:
            'Commercial shoots, event activations, and creator productions generate dozens of quick card swipes and one-off vendor receipts in days. Producers upload messy phone photos inconsistently or tag them to the wrong client job. By wrap-up reconciliation, some legitimate pass-through items never make it onto the client invoice while others lose approved handling markups.',
          currentWorkflow:
            'After wrap, producers dump receipt bundles into shared folders, match blurry photos against corporate card statements manually, split mixed multi-job hardware rentals by guesswork, and forward totals late to Finance—often after the final shoot invoice already closed.',
          rootCause:
            'Receipt capture, job-code tagging, and client billability/markup rules happen manually after production wraps rather than in real time.',
          businessImpact:
            'Missed billable shoot costs and forfeited production markups silently shave net margin off otherwise well-priced creative campaigns.',
          priority: PriorityLevel.medium,
          frequency: OccurrenceFrequency.monthly,
          category: 'Expense Control',
          solution: ToolSolution(
            toolName: 'ShootLedger Wrap Reconciler',
            tagline:
              'Instant receipt-to-job tagging and billable-markup enforcement for agency productions.',
            problemItSolves:
              'Ensures every reimbursable shoot receipt, stock asset, and usage buyout lands on the right client wrap invoice with proper contracted handling fees.',
            targetUsers: [
              'Line Producers & Shoot Coordinators',
              'Agency Finance / AP Clerks',
              'Executive Producers',
            ],
            mainObjective:
              'Close production wrap budgets cleanly within days with zero orphaned credit-card receipts or missed billable markups.',
            howItWorks: [
              'Captures snapped receipt photos and emailed digital invoices (stock, fonts, rentals, catering) instantly via mobile or email forward.',
              'Extracts vendor, line items, date, and amount automatically, prompting producers immediately to tag the active job code if missing.',
              'Applies client-specific pass-through rules (reimbursable vs. non-billable vs. contracted production markup %) automatically.',
              'Cross-checks corporate card feeds against submitted receipts to catch missing documentation before final client wrap billing.',
            ],
            keyFeatures: [
              'Mobile receipt snap and email-forward capture built for on-set producers',
              'Card-feed gap detector flagging unmatched charges before wrap invoice closes',
              'Contracted production markup calculator separating true costs from handling fee',
              'Client-ready wrap-budget backup packet with organized receipt PDFs',
            ],
            requiredInputData: [
              'Corporate credit-card transaction feeds',
              'Receipt photos, rental invoices, and digital stock/font receipts',
              'Active production job codes and approved wrap-budget estimates',
              'Contracted SOW reimbursable/markup rules per client',
            ],
            processingLogic: [
              'Runs OCR over receipts to extract vendor totals and match against live card charges.',
              'Flags missing receipts within 48 hours of swipe while producers still remember context.',
              'Applies job-code allocations and contractual markup formulas to build wrap-billing drafts.',
            ],
            expectedOutput: [
              'Job-coded production actuals vs. approved estimate wrap sheet',
              'Missing-receipt action queue tied to specific producer cards',
              'Client-ready reimbursable backup PDF ready to attach to final billing',
            ],
            aiCapabilities:
              'Uses mobile receipt OCR and line-item categorization to suggest likely client job codes and flag mixed personal/multi-shoot vendor bills needing splits.',
            thirdPartyIntegrations: [
              'Ramp / Brex / Expensify / Divvy',
              'QuickBooks Online / Xero / NetSuite',
              'Google Drive / Dropbox wrap binders',
              'Slack missing-receipt reminders',
            ],
            expectedBusinessImpact: [
              'Captures legitimate billable production costs cleanly before final invoices close',
              'Protects agreed handling markups on stock, talent, and equipment pass-throughs',
              'Saves producers from agonizing end-of-month shoebox receipt hunts',
            ],
            complexity: ComplexityLevel.low,
            suggestedTechStack: [
              'Flutter Web',
              'Python FastAPI + OCR pipeline',
              'PostgreSQL + S3 receipt vault',
              'Card-feed webhook sync',
            ],
            relatedBlueprintId: 'bp-invoice-processing',
          ),
        ),
      ],
    ),
  ],
);
