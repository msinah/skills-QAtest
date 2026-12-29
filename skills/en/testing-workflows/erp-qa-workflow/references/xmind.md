# XMind result delivery

## Preserve the latest source

Reread the user's latest designated file before editing; preserve manual changes, Case IDs, other modules, topic IDs, and archive assets. Never overwrite it wholesale with old extracted JSON. Back up before editing. Modern XMind keeps a top-level Sheet array in content.json; preserve ZIP resources. Parsing proves structure only. Opening in the target client is necessary to verify appearance/editability; disclose when not done.

For changed rules, restore the current rule ledger and affected cases. Preserve Rule ID/Case ID links, sources, user decisions, and old observations. Mark old affected results pending verification; rule extraction itself is not execution.

## Concise and copyable layouts

When the user selects a concise/plain-language format, follow the existing concise case template: cases → requirement → module → plain-language test point. Show Preconditions and Expected result; put steps, Case ID, priority, and rule/source in notes unless the user's sample differs. Add Execution result after actual testing with environment-specific evidence and uncovered checks. Preserve this structure on resumption.

For Feishu copying, status should be a normal text child topic beneath the result; tags, icons, and colors alone may be lost. Put Case IDs in normal text when they must survive copying. Default colors, only if requested/applicable: pass pale green (#D9EAD3), fail pale red (#F4CCCC), partial pale yellow (#FFF2CC); retain unexecuted appearance and do not invent other mappings. Verify current format/client support and contrast. Modern inline styles need both id and properties; fill may use svg:fill with a roundedRect shape.

## One current status ledger

If current user labels govern status, import those first, then align body, status children, notes, and totals. Retain provenance even if labels are later removed. User-manual acceptance must not become an AI retest claim. A confirmed violation remains Failed; Partial identifies unmet verification coverage only.

## Delivery verification

- Preserve IDs and module scope; additions, exclusions, or deletion require current-task grounds. Do not renumber merely to remove gaps.
- Trace each result to actual checkpoints, identifiers, before/after values, source, and evidence. A success message, fixture, inference, or partial sample cannot establish a full pass.
- Explain failed differences, partial checks, blocked attempts, unverified old passes, and suspected causes without upgrading confidence.
- Reread the saved archive and count unique case nodes using mutually exclusive states; never count status-word occurrences. Total equals the sum of state counts.
- Align title status, normal status children, structured notes, labels/colors, and rule summaries; update legacy content.xml when applicable. Clearly mark historical design notes that conflict with current execution.
- Verify unique topic IDs, ZIP integrity, retained resources, history, and current usability of manual-test data. Record inventory/document effects.

Skipping this retest preserves full-scope results. Explicit statistical exclusions remove those cases from current counts; explicit deletions require verifying removal of both case nodes and summary references. Only modify the instructed branches when removing markers. Local XMind work does not authorize remote Feishu writes; deliver links to actual saved files.
