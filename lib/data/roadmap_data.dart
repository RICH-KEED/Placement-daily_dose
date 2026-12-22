class WeekPlan {
  final int week;
  final String date;
  final String phase;
  final String bus;
  final String block1;
  final String block2;
  final String block3;
  final String weekend;
  const WeekPlan(this.week, this.date, this.phase, this.bus, this.block1, this.block2, this.block3, this.weekend);
}

class StudyCategory {
  final String id;
  final String name;
  final int target;
  final String week;
  final String note;
  const StudyCategory(this.id, this.name, this.target, this.week, this.note);
}

class BusCard {
  final String id;
  final String cat;
  final String question;
  final String answer;
  const BusCard(this.id, this.cat, this.question, this.answer);
}

class SkillItem {
  final String id;
  final String domain;
  final String name;
  final String slot;
  const SkillItem(this.id, this.domain, this.name, this.slot);
}

class ProjectMilestone {
  final String id;
  final String project;
  final String weeks;
  final String title;
  const ProjectMilestone(this.id, this.project, this.weeks, this.title);
}

const List<WeekPlan> roadmapWeeks = [
  WeekPlan(1, '2026-12-22', 'Phase 1: SQL 50 & Core Polish', 'DBMS Normalization & ACID', 'SQL 50: Select + Basic Joins (14 Qs)', 'LLD Basics (SOLID) + Resume A/B', 'INSIDEX Audit & Eval Plan', 'INSIDEX pytest evals + Sat Contest + 5 Apps'),
  WeekPlan(2, '2026-12-29', 'Phase 1: SQL 50 & Core Polish', 'SQL Execution Order & Indexing', 'SQL 50: Aggregates + Grouping (15 Qs)', 'LLD Patterns + Docker multi-stage', 'INSIDEX Redis Caching', 'INSIDEX Redis cache + Timed LLD (Parking Lot)'),
  WeekPlan(3, '2027-01-05', 'Phase 1: SQL 50 & Core Polish', 'OS Processes, Threads, Deadlocks', 'SQL 50: Adv Joins + Subqueries (14 Qs)', 'FastAPI Async + Postgres Isolation', 'INSIDEX Docker Compose & CI', 'INSIDEX CI + 2-min demo + BI Wk 1 Mock'),
  WeekPlan(4, '2027-01-12', 'Phase 1: SQL 50 & Core Polish', 'OS Virtual Memory, Paging, TLB', 'SQL 50 Finish: Window/Regex (7 Qs)', 'LLD (Splitwise & LRU) + SQL EXPLAIN', 'INSIDEX README & Benchmarks', 'Ship INSIDEX + Timed LLD (Rate Limiter)'),
  WeekPlan(5, '2027-01-19', 'Phase 2: LC 75 + What\'s Next', 'CN: OSI, TCP/IP, DNS', 'LC 75: Array/String (9 Qs aloud)', 'HLD: Load Balancers, CDN, Cache', 'What\'s Next Metrics Audit', 'Document 300-user metrics + Contest'),
  WeekPlan(6, '2027-01-26', 'Phase 2: LC 75 + What\'s Next', 'HTTP/HTTPS, TLS, REST', 'LC 75: Two Pointers + Window (8 Qs)', 'HLD: SQL vs NoSQL, Sharding', 'What\'s Next Firebase Opt', 'What\'s Next architecture doc + BI Wk 4'),
  WeekPlan(7, '2027-02-02', 'Phase 2: LC 75 + What\'s Next', 'C/C++ Pointers, Padding, Bits', 'LC 75: Prefix Sum + HashMap (6 Qs)', 'MCP (Model Context Protocol)', 'What\'s Next CI & Polish', 'Ship What\'s Next case study + MCP lab'),
  WeekPlan(8, '2027-02-09', 'Phase 2: LC 75 + What\'s Next', 'STAR Stories 1–4', 'LC 75: Stack + Queue + LL (8 Qs)', 'HLD: Kafka, CAP, Rate Limiting', 'AgentGuard Architecture Spec', 'Finalize AgentGuard spec + Resume v2'),
  WeekPlan(9, '2027-02-16', 'Phase 3: AgentGuard + Design', 'STAR Stories 5–8', 'LC 75: Binary Tree DFS/BFS (8 Qs)', 'LLM Evals & Grounding Metrics', 'AgentGuard FastAPI + MCP', 'Build AgentGuard MCP server + BI Wk 7'),
  WeekPlan(10, '2027-02-23', 'Phase 3: AgentGuard + Design', 'RAG Chunking & Reranking', 'LC 75: BST + Graphs DFS (6 Qs)', 'LLD: Notification + Pub/Sub', 'AgentGuard Cost Router', 'Build fast-vs-frontier router + BI Wk 8'),
  WeekPlan(11, '2027-03-02', 'Phase 3: AgentGuard + Design', 'Vector DBs (pgvector/Qdrant)', 'LC 75: Graphs BFS + Heap (6 Qs)', 'HLD: URL Shortener + Pastebin', 'AgentGuard Guardrail Verifier', 'Tool-call guardrails (<50ms) + Mock'),
  WeekPlan(12, '2027-03-09', 'Phase 3: AgentGuard + Design', 'PyTorch & LoRA/QLoRA', 'LC 75: Binary Search + BT (6 Qs)', 'LoRA Lab on HF Pro ZeroGPU', 'AgentGuard pytest Evals', 'HF Pro LoRA lab + 25 pytest eval cases'),
  WeekPlan(13, '2027-03-16', 'Phase 3: AgentGuard + Design', 'Docker & Kubernetes Basics', 'LC 75: DP 1D + Multi-Dim (8 Qs)', 'HLD: Chat + News Feed', 'AgentGuard Redis Cache', 'Redis cache + latency/cost dashboard'),
  WeekPlan(14, '2027-03-23', 'Phase 3: AgentGuard + Design', 'OWASP Top 10 & Zero Trust', 'LC 75 Finish: Bits/Trie/Int (10 Qs)', 'Kubernetes + CI/CD Rollbacks', 'AgentGuard HF Spaces Deploy', 'Deploy AgentGuard live + p95 load test'),
  WeekPlan(15, '2027-03-30', 'Phase 4: Company Sprints', 'Deloitte Case Frameworks', '2027 Debugging & Code Reading', 'LLD: Payment Ledger (Idempotency)', 'AgentGuard Benchmark Post', 'Publish AgentGuard + Resume A/B v3'),
  WeekPlan(16, '2027-04-06', 'Phase 4: Company Sprints', 'Java/C++ Concurrency', 'Plain-Doc Med-Hard DSA', 'HLD: Payment Gateway', 'Spaced Rep: SQL + LC Hardest', 'Timed Splitwise 90m + 10 Apps'),
  WeekPlan(17, '2027-04-13', 'Phase 4: Company Sprints', 'Cisco CN: Subnetting, NAT', 'AI-Assisted Bug-Fix Drills', 'AI SD: Production RAG Scale', 'Code Review & Refactoring', 'Goldman/Oracle Mock OA (+5/-2 MCQs)'),
  WeekPlan(18, '2027-04-20', 'Phase 4: Company Sprints', 'Goldman Quant & Probability', 'Graphs & Adv DP Timed Set', 'HLD: Distributed Rate Limiter', 'Spaced Rep + GitHub Polish', 'Timed LLD (Food Dispatch) + Peer Mock'),
  WeekPlan(19, '2027-04-27', 'Phase 4: Company Sprints', 'AWS/Azure Core Services', 'Complex SQL Window Speed', 'AI SD: Agentic Guardrails', '5-Min Project Demo Rehearsal', 'Cisco/Oracle/Walmart Sim + 10 Apps'),
  WeekPlan(20, '2027-05-04', 'Phase 5: Big Tech & Mocks', 'Amazon 16 Leadership Principles', 'Razorpay/Flipkart Tagged DSA', 'HLD: Notification + Inventory', 'STAR Bar-Raiser Polish', 'Razorpay/Flipkart Loop + Resume v4'),
  WeekPlan(21, '2027-05-11', 'Phase 5: Big Tech & Mocks', 'Atlassian 5 Values & Google', 'Amazon/MS Trees, Heaps, DP', 'LLD: Task Scheduler + Cache', 'Behavioral + AI-Usage Ethics', 'Full Amazon L4 Mock Loop'),
  WeekPlan(22, '2027-05-18', 'Phase 5: Big Tech & Mocks', 'NVIDIA/Qualcomm C/C++ OS', 'Google/Uber Plain-Doc DSA', 'HLD: Ride Matching (Uber)', 'C/C++ Pointers & Bits Review', 'Microsoft L59 / NVIDIA Mock + 10 Apps'),
  WeekPlan(23, '2027-05-25', 'Phase 5: Big Tech & Mocks', 'Frontier AI Startup Pitch', '45m Dual-Problem OA Sprints', 'AI SD: Eval & Cost Routing', 'GitHub Live Demo Audit', 'Full Applied AI / GenAI Mock Loop'),
  WeekPlan(24, '2027-06-01', 'Phase 5: Big Tech & Mocks', 'OS/DBMS/CN Cheat-Sheet', 'Weak-Pattern DSA Remediation', 'HLD 25-Min Capstone', 'SQL 50 Top-15 Re-Solve', '2x Full-Loop Sims (SDE-1 + Applied AI)'),
  WeekPlan(25, '2027-06-08', 'Phase 5: Big Tech & Mocks', 'Company JD Cheat-Sheets', 'Zero WA/TLE OA Simulation', 'LLD 60-Min Capstone', 'Final Resume & LinkedIn', 'Day-1 Campus Drive Dress Rehearsal'),
  WeekPlan(26, '2027-06-15', 'Phase 5: Big Tech & Mocks', 'STAR & Offer Negotiation', '1 Med/Day Sharpness Maintenance', 'Review All HLD/LLD Diagrams', 'Verify All Live Deployments', 'Mock Debrief + Weak-Spot Patch'),
  WeekPlan(27, '2027-06-22', 'Phase 5: Big Tech & Mocks', 'Calm Mental Checklist', 'Final SQL + DSA Benchmark', 'Final Board Infinity Wk 26', 'Organize Interview Links', 'Ready for July 2027 Campus Season!'),
];

const List<StudyCategory> sql50Categories = [
  StudyCategory('sql_1', 'Select', 5, 'Wk 1', 'WHERE, LENGTH, filtering basics'),
  StudyCategory('sql_2', 'Basic Joins', 9, 'Wk 1', 'LEFT/SELF JOIN, NULLs, date diffs'),
  StudyCategory('sql_3', 'Basic Aggregate Functions', 8, 'Wk 2', 'COUNT/SUM/AVG, CASE WHEN'),
  StudyCategory('sql_4', 'Sorting and Grouping', 7, 'Wk 2', 'GROUP BY, HAVING vs WHERE'),
  StudyCategory('sql_5', 'Advanced Select & Joins', 7, 'Wk 3', 'Self-joins, hierarchies'),
  StudyCategory('sql_6', 'Subqueries', 7, 'Wk 3', 'Correlated subqueries, CTEs'),
  StudyCategory('sql_7', 'Adv String / Regex / Window', 7, 'Wk 4', 'ROW_NUMBER, DENSE_RANK'),
];

const List<StudyCategory> lc75Categories = [
  StudyCategory('lc_1', 'Array / String', 9, 'Wk 5', 'In-place ops, O(1) space narration'),
  StudyCategory('lc_2', 'Two Pointers', 4, 'Wk 6', 'Opposite-end, fast/slow'),
  StudyCategory('lc_3', 'Sliding Window', 4, 'Wk 6', 'Expand/shrink invariants'),
  StudyCategory('lc_4', 'Prefix Sum', 2, 'Wk 7', 'Running balance, pivot index'),
  StudyCategory('lc_5', 'Hash Map / Set', 4, 'Wk 7', 'Frequency maps, pair hashing'),
  StudyCategory('lc_6', 'Stack', 3, 'Wk 8', 'Nested state, decode string'),
  StudyCategory('lc_7', 'Queue', 2, 'Wk 8', 'Sliding window queue'),
  StudyCategory('lc_8', 'Linked List', 4, 'Wk 8', 'Pointer reversal, midpoint'),
  StudyCategory('lc_9', 'Binary Tree - DFS', 6, 'Wk 9', 'LCA, path sum, recursion'),
  StudyCategory('lc_10', 'Binary Tree - BFS', 2, 'Wk 9', 'Level order, right view'),
  StudyCategory('lc_11', 'Binary Search Tree', 2, 'Wk 10', 'BST search & deletion'),
  StudyCategory('lc_12', 'Graphs - DFS', 4, 'Wk 10', 'Components, cycles'),
  StudyCategory('lc_13', 'Graphs - BFS', 2, 'Wk 11', 'Multi-source BFS, shortest path'),
  StudyCategory('lc_14', 'Heap / Priority Queue', 4, 'Wk 11', 'Top-K, greedy scheduling'),
  StudyCategory('lc_15', 'Binary Search', 4, 'Wk 12', 'Binary search on answer'),
  StudyCategory('lc_16', 'Backtracking', 2, 'Wk 12', 'Pruning, combination sum'),
  StudyCategory('lc_17', 'DP - 1D', 4, 'Wk 13', 'House robber, state transitions'),
  StudyCategory('lc_18', 'DP - Multidimensional', 4, 'Wk 13', 'Grid paths, LCS, edit distance'),
  StudyCategory('lc_19', 'Bit Manipulation', 3, 'Wk 14', 'XOR tricks, NVIDIA favorite'),
  StudyCategory('lc_20', 'Trie', 2, 'Wk 14', 'Prefix tree, autocomplete'),
  StudyCategory('lc_21', 'Intervals', 2, 'Wk 14', 'Sort by end time, greedy'),
  StudyCategory('lc_22', 'Monotonic Stack', 2, 'Wk 14', 'Next greater, stock span'),
];

const List<BusCard> busFlashcards = [
  BusCard('fc1', 'DBMS', 'What is SQL\'s logical execution order?', 'FROM & JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT.'),
  BusCard('fc2', 'DBMS', 'RANK() vs DENSE_RANK() vs ROW_NUMBER()?', 'For ties [100,100,90]: ROW_NUMBER=1,2,3; RANK=1,1,3; DENSE_RANK=1,1,2.'),
  BusCard('fc3', 'OS', '4 Coffman conditions for Deadlock?', 'Mutual Exclusion, Hold & Wait, No Preemption, Circular Wait.'),
  BusCard('fc4', 'CN', 'What happens when you type google.com?', 'DNS lookup -> TCP 3-way handshake -> TLS -> HTTP GET -> Load Balancer -> Response -> DOM render.'),
  BusCard('fc5', 'HLD', 'How do you prevent double-charging in a Payment API?', 'Use a unique Idempotency-Key stored with a DB unique constraint; retries return cached result.'),
  BusCard('fc6', '2027 AI', 'What is MCP (Model Context Protocol)?', 'Open JSON-RPC standard decoupling LLM clients from external tools/data with typed schemas.'),
  BusCard('fc7', '2027 AI', 'LoRA vs QLoRA?', 'LoRA trains low-rank adapters on frozen weights; QLoRA quantizes base weights to 4-bit NF4.'),
  BusCard('fc8', 'STAR', 'How do you answer "How do you use AI tools in coding?"', 'AI speeds up boilerplate/tests; I own architecture, core logic, unit tests, and debug cold.'),
];

const List<SkillItem> skillMatrix = [
  SkillItem('sk1', 'LLD', 'Parking Lot System (SOLID + Strategy)', 'Weekend'),
  SkillItem('sk2', 'LLD', 'Splitwise Ledger (Exact Money)', 'Weekend'),
  SkillItem('sk3', 'LLD', 'Thread-Safe LRU / LFU Cache', 'Evening Desk'),
  SkillItem('sk4', 'LLD', 'API Rate Limiter (Token Bucket)', 'Weekend'),
  SkillItem('sk5', 'LLD', 'Payment Ledger w/ Idempotency', 'Weekend'),
  SkillItem('sk6', 'HLD', 'Load Balancing, Caching & Sharding', '8 AM Bus'),
  SkillItem('sk7', 'HLD', 'Kafka, CAP Theorem & Rate Limiter', 'Evening Desk'),
  SkillItem('sk8', 'HLD', 'Production RAG & Agentic AI Design', 'Weekend'),
  SkillItem('sk9', 'Core CS', 'OS: Threads, Deadlocks, Virtual Memory', '8 AM Bus'),
  SkillItem('sk10', 'Core CS', 'DBMS ACID + CN TCP/IP/TLS/NAT', '8 AM Bus'),
  SkillItem('sk11', '2027 AI', 'MCP Servers & Automated pytest Evals', 'Evening Desk'),
  SkillItem('sk12', '2027 AI', 'LoRA Fine-Tuning Lab (HF Pro)', 'Weekend'),
  SkillItem('sk13', '2027 AI', 'Docker Multi-Stage & Kubernetes Basics', 'Evening Desk'),
  SkillItem('sk14', 'STAR', '8 Amazon LP / Behavioral STAR Stories', '8 AM Bus'),
];

const List<ProjectMilestone> projectMilestones = [
  ProjectMilestone('m1', 'Polish 1: INSIDEX', 'Wks 1–2', 'Add pytest citation-grounding & guardrail evals'),
  ProjectMilestone('m2', 'Polish 1: INSIDEX', 'Wks 2–3', 'Add Redis caching + p50/p95 latency telemetry'),
  ProjectMilestone('m3', 'Polish 1: INSIDEX', 'Wks 3–4', 'Docker Compose + GitHub Actions CI + demo video'),
  ProjectMilestone('m4', 'Polish 2: What\'s Next', 'Wks 5–6', 'Document 300+ user metrics & OCR latency'),
  ProjectMilestone('m5', 'Polish 2: What\'s Next', 'Wks 6–8', 'Optimize Firebase queries + architecture case study'),
  ProjectMilestone('m6', 'New 2027: AgentGuard', 'Wks 8–10', 'FastAPI gateway + MCP tool server + schema validation'),
  ProjectMilestone('m7', 'New 2027: AgentGuard', 'Wks 10–12', 'Cost/latency router + sub-50ms guardrail verifier'),
  ProjectMilestone('m8', 'New 2027: AgentGuard', 'Wks 12–14', 'Automated pytest evals + Redis cache + metrics UI'),
  ProjectMilestone('m9', 'New 2027: AgentGuard', 'Wks 14–16', 'Deploy live on HF Pro Spaces + benchmark launch'),
];
