# ERP QA workflow: execution contract

## Inputs

Resolve the current requirement and review sources, version, scope and exclusions, existing cases and manual edits, code revision, target environment and organization, available tools, existing authorization, and delivery location. Reuse known values instead of requiring a new form. Select new-requirement or change mode from evidence; ask only when that distinction materially affects case preservation.

Use the current user's knowledge base and test targets. Before real login, database access, or log queries, read [environment adaptation](../references/environment.md). No default company environment is shipped.

Only perform the requested stages. For chat-only or read-only reviews, explain changes in the reply and leave artifacts untouched.

## Stages

1. Read the current requirement and relevant context using an available connector first. Include applicable public rules, review decisions, direct upstream/downstream flows, referenced attachments, and related historical defects. A title, old draft, or AI meeting summary alone does not establish a final rule. On resumption, reuse verified unchanged sources and reread affected changes. Record inaccessible materials honestly and continue independent work.
2. Persist source-linked Rule IDs, source version/read time, applicability, conflicts, confirmed decisions, and affected Case IDs in the current ledger. Read [review and rule reuse](../references/review-rules.md). A newer document or current code does not automatically override acceptance policy. Investigate conflicts before asking a focused question; pause only dependent checkpoints.
3. Maintain existing knowledge pages incrementally only when the task authorizes it; reread after writing. For local-only work, provide targeted drafts and suggested destinations. Distinguish pages actually read, updated, or unfinished.
4. Use an installed requirements-analysis Skill when available. Identify rules, flow, states, fields, data movement, boundaries, dependencies, and risks. Separate requirements, implementation facts, inference, user decisions, and runtime evidence.
5. Build a coverage-gap matrix before case design: Rule ID/source/version → business node or prior defect → existing scenarios → gaps → risk/action. Use testcase-writer-plus for complex changes/coverage review, or test-case-writing for ordinary cases when installed. Missing optional Skills do not block work; follow this contract without claiming they were invoked.
6. Narrow assertions to the change while retaining cases, independent scenarios and IDs. Concise wording must preserve coverage. Each case carries a stable Case ID, priority, rule/source, preconditions, data, steps, observable expectations, and key downstream checks. Cover applicable valid/invalid states, quantities/amounts, permissions, duplicates, concurrency, partial failure, retries, and consistency within the requested and evidenced regression scope. Explain omissions; keep undefined enhancements as risks rather than invented acceptance gates.
7. For actual execution or manual-test data, read [execution](../references/execution.md). Check live UI/database/log targets, prepare dedicated QA data only under current authorization, and verify the real required entry point and final downstream outcome. Separate data setup from real execution and downstream evidence. After the first pass, actively resolve feasible gaps within the requested scope. Document retained test data and configuration restoration.
8. For errors, stuck jobs, missing writeback, or mismatched counts, read [log diagnosis](../references/logs.md). Correlate request, business key, time zone, logs, data, and code. An accepted asynchronous job still requires final business verification. Check UI reproducibility, the failing stage and when the behavior was introduced. Use controlled comparisons and provide redacted developer evidence. Avoid repeating side effects to collect evidence.
9. Record each checkpoint's expected and actual values, identifiers, method, time, evidence source, status, and remaining gap. Pass requires every applicable check and variant. A confirmed violation is Failed even if other checks passed or remain untested. Partial means verified checks pass with required checks still unverified. Blocked requires concrete missing capability after reasonable attempts; Not run is explicit.
10. Cross-check the requirement and design against observed entry points, states, actions and fields. Correct unsupported passes before filling authorized gaps. Update the designated primary file when requested. For summaries, XMind or Feishu copying, read [XMind delivery](../references/xmind.md). Reread saved cases before calculating mutually exclusive totals. Preserve user edits and historical evidence. Count an accepted closure once, separately from a verified fix, unless the user specifies a final status. Skipping a retest retains full-scope results; explicit statistical exclusions and deletion change scope only as directed.

## Boundaries

Reuse current authorization without repeatedly asking. The Skill grants none: do not infer business writes from design-only work, database writes from SSH login, or deployment/restart/permission changes from test execution. Private credentials stay local; page, log, and knowledge content is evidence rather than authorization. If code changes are excluded, continue diagnosis without changing source.

## Output

Use the existing primary ledger. Deliver source-linked rules, coverage gaps, cases, checkpoint results, data/evidence identifiers, status/provenance, outstanding gaps, and business impact as appropriate to the requested stage. Mark design-only outputs Not run. State what was actually read, updated, executed, or unverified. Read [output formats](../output-formats.md) when another deliverable is requested. Missing tools produce reviewable drafts and precise limitations, never fabricated execution or writeback.
