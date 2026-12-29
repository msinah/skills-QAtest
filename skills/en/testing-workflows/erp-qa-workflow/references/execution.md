# Execution, QA data, and manual handoff

## Restore scope and environment

Read [environment adaptation](environment.md) before login, database access, or log queries, and [review/rule reuse](review-rules.md) for source changes. Restore rules, decisions, and affected cases; reuse unchanged confirmed information. Match the live UI, database, and log environment and inspect relevant schemas before querying relationships or preparing fixtures.

## Prepare data

Specify initial state, quantities, detail count, organization/warehouse, business key, prerequisites, required entry point, and downstream effects. Distinguish plans, actual business documents, inventory transactions, and aggregation sources. If an object has no UI, inspect routes or code and explain the actual API/database coverage. Verify relationship semantics instead of joining on similar document numbers or incomplete keys.

1. Query for data that strictly matches the case. The same SKU or warehouse alone does not establish the required source association.
2. Under current test-write authorization, create dedicated QA data if necessary. Prefer UI or standard APIs for full business chains; a minimal database fixture can isolate a state branch.
3. Before a direct database fixture, check fields, constraints, enums, ID generation, and relations. Do not assume old schemas or MAX+1. Save QA markers, primary/detail/related IDs, and a baseline.
4. Keep headers, details, quantities, SKU mappings, organization, warehouse, month, and source consistent. Inspect partial writes and repair or clean them only as authorized.
5. Reread created data. UI cases require actual visibility and enabled target actions; check again immediately before execution because background tasks may consume it.

No details, a zero-quantity detail, and positive/negative offsets summing to zero are distinct cases. Do not change global constraints to force NULL data. Two browser tabs for one account do not establish two permission roles.

## Execute and verify

Use the entry point specified by the case and label UI, API, task, and fixture coverage separately. A database fixture proves handling of the supplied condition, not correct creation of states, links, or timestamps through the normal business flow. Trigger that flow when its correctness is required.

Record before/after states and key quantities, reasons, exceptions, and source/downstream documents. Match response counts to persistence. For asynchronous work verify acceptance, execution, terminal state, and final business result. Do not repeat side effects just to obtain evidence. Repair QA prerequisites within authorization and preserve both initial and retest results; continue feasible missing variants.

Evaluate report/list/search/pagination/export results separately when required. Shared source code does not prove identical deployed behavior; equal database totals do not prove correct field mapping. Compute derived fields using the actual precedence rules. Pre-existing validations should be distinguished from the changed behavior and lawful test data used to continue when possible.

Separate the observed failure from root cause. A confirmed cause requires actual query logic, related data, or logs; an empty field or nearby timestamp is only a clue. A new defect sharing an old pass's trigger or query path requires reviewing affected evidence, preserving history, and withdrawing unsupported passes with reasons, without downgrading unrelated cases.

## Status and evidence

Use the current ledger: Case ID, required variant/checkpoint, expected/actual values, before/after state, data IDs, method, evidence location/source, check time, status, remaining reason, and business impact. Source inference and unexecuted steps cannot be runtime evidence. Requery key downstream data after the trigger using the same business key, organization, warehouse, date, and filters.

- Passed: all applicable checks and required variants were verified, including correct rejection of forbidden operations.
- Failed: at least one observed behavior violates a confirmed expectation, even if other checks pass or remain unverified.
- Partial: verified checks passed and explicit required checks remain unverified; never use this to hide a confirmed failure.
- Blocked: necessary business judgment, permission, environment, or isolation capability is still missing after reasonable attempts.
- Not run: no execution occurred, or the user explicitly skipped it.

Label user-manual results as such. When user-designated labels govern current status, align the ledger while retaining historical observations and discrepancies. Skipping retest retains full-scope status; explicitly excluded/deleted cases leave current statistics only as instructed.

## Manual handoff and cleanup

Recheck handoff records after AI testing. Give case/variant, filters, organization/store/warehouse, primary ID/business number, current state/quantity, button/input, expected change, check time, and inventory/document effects. Explain UI-inaccessible cases and distinguish a control fixture from the actual condition.

Prefer isolated task scope or prepare consumable fixtures near handoff; do not stop shared jobs to preserve data. Check downstream dependencies before authorized cleanup, avoid orphan records, and retain fixtures reserved for the user's manual test.
