# Execution, QA data, and manual handoff

## Restore scope and environment

Read [environment adaptation](environment.md) before login, database access, or log queries, and [review/rule reuse](review-rules.md) for source changes. Restore rules, decisions, and affected cases; reuse unchanged confirmed information. Match the live UI, database, and log environment and inspect relevant schemas before querying relationships or preparing fixtures.

## Bound side effects

Verify the actual downstream account and environment. Check automatic registration, retries, fees, inventory and external document creation. A test UI may still call a live service. Pause affected writes if the destination or permission is unclear and continue independent work.

Prefer dedicated data. Changes to shared rules, stores, warehouse accounts, permissions and jobs require their own authorization. Capture a redacted baseline for agreed temporary changes. On completion or interruption, check for concurrent edits before restoring as agreed. Verify restoration and report any conflicts, remaining changes, retained documents and other effects. Preserve records requested for reproduction.

## Prepare data

Specify initial state, quantities, detail count, organization/warehouse, business key, prerequisites, required entry point, and downstream effects. Distinguish plans, actual business documents, inventory transactions, and aggregation sources. If an object has no UI, inspect routes or code and explain the actual API/database coverage. Verify relationship semantics instead of joining on similar document numbers or incomplete keys.

1. Query for data that strictly matches the case. The same SKU or warehouse alone does not establish the required source association.
2. Under current test-write authorization, create dedicated QA data if necessary. Prefer UI or standard APIs for full business chains; a minimal database fixture can isolate a state branch.
3. Before a direct database fixture, check fields, constraints, enums, ID generation, and relations. Do not assume old schemas or MAX+1. Save QA markers, primary/detail/related IDs, and a baseline.
4. Keep headers, details, quantities, SKU mappings, organization, warehouse, month, and source consistent. Inspect partial writes and repair or clean them only as authorized.
5. Reread created data. UI cases require actual visibility and enabled target actions; check again immediately before execution because background tasks may consume it.

No details, a zero-quantity detail, and positive/negative offsets summing to zero are distinct cases. Do not change global constraints to force NULL data. Two browser tabs for one account do not establish two permission roles.

## Execute and verify

Run the main flow first. Prefer fresh documents with valid configuration where feasible. Retain historical samples for compatibility checks. Separate setup, actual entry point and observed result. A simulated clock, isolated method or direct downstream call covers only the stage exercised.

Trace the same business key through source details, outgoing payload, receiving document and readback. Separate transmitted values from downstream recalculation. For expected rejections, confirm the reason and absence of unintended changes. Explain any missing links.

Use the entry point specified by the case and label UI, API, task, and fixture coverage separately. A database fixture proves handling of the supplied condition, not correct creation of states, links, or timestamps through the normal business flow. Trigger that flow when its correctness is required.

Record before/after states and key quantities, reasons, exceptions, and source/downstream documents. Match response counts to persistence. For asynchronous work verify acceptance, execution, terminal state, and final business result. Do not repeat side effects just to obtain evidence. Repair QA prerequisites within authorization and preserve both initial and retest results; continue feasible missing variants.

Evaluate report/list/search/pagination/export results separately when required. Shared source code does not prove identical deployed behavior; equal database totals do not prove correct field mapping. Compute derived fields using the actual precedence rules. Pre-existing validations should be distinguished from the changed behavior and lawful test data used to continue when possible.

Separate the observed failure from root cause. A confirmed cause requires actual query logic, related data, or logs; an empty field or nearby timestamp is only a clue. A new defect sharing an old pass's trigger or query path requires reviewing affected evidence, preserving history, and withdrawing unsupported passes with reasons, without downgrading unrelated cases.

## Follow up and audit coverage

1. Review partial, blocked and unexecuted cases after the first pass. List missing actions, variants or evidence. Respect an explicit retest subset, pause or skip.
2. Find valid samples or create authorized QA records. Locate unclear entry points through menus, code or scheduled jobs. Resume unfinished work after recovery. Check a timed-out job before retrying.
3. Preserve failures and use [controlled comparisons](logs.md). After a fix, retest the original conditions and directly affected branches. Continue feasible independent work. Stop unsafe repeats and record attempts, missing conditions and what would allow resumption.
4. Work from the requirement and prototype back to entry point, state, action, field, Case ID and actual values. Check create versus edit, draft versus completed, manual versus automatic and list versus export separately where required. Withdraw unsupported passes, preserve their evidence and fill authorized gaps.
5. Check the actual export against applicable requirements for filters, counts, duplicates, omissions, fields, quantities, time zones and pagination boundaries. State the extent of sampling. Keep unrelated findings separate.

## Status and evidence

Use the current ledger: Case ID, required variant/checkpoint, expected/actual values, before/after state, data IDs, method, evidence location/source, check time, status, remaining reason, and business impact. Source inference and unexecuted steps cannot be runtime evidence. Requery key downstream data after the trigger using the same business key, organization, warehouse, date, and filters.

- Passed: all applicable checks and required variants were verified, including correct rejection of forbidden operations.
- Failed: at least one observed behavior violates a confirmed expectation, even if other checks pass or remain unverified.
- Partial: verified checks passed and explicit required checks remain unverified; never use this to hide a confirmed failure.
- Blocked: necessary business judgment, permission, environment, or isolation capability is still missing after reasonable attempts.
- Not run: none of the required checks were performed. Testing Edit alone leaves a Create-only case unexecuted. Skipping a retest retains the prior result.

Distinguish user testing, accepted closure, revised scope and a reported fix pending retest. Verify commit, deployment and runtime behavior independently. When user-designated labels govern current status, align the ledger while retaining historical observations and discrepancies. Skipping retest retains full-scope status; explicitly excluded/deleted cases leave current statistics only as instructed.

## Manual handoff and cleanup

Recheck handoff records after AI testing. Give case/variant, filters, organization/store/warehouse, primary ID/business number, current state/quantity, button/input, expected change, check time, and inventory/document effects. Explain UI-inaccessible cases and distinguish a control fixture from the actual condition.

Prefer isolated task scope or prepare consumable fixtures near handoff; do not stop shared jobs to preserve data. Check downstream dependencies before authorized cleanup, avoid orphan records, and retain fixtures reserved for the user's manual test.
