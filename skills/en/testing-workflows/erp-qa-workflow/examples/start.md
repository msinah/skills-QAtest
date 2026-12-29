# Starting examples

Provide only information missing from the current task. These are prompts, not execution evidence.

## Design only

```text
Use $erp-qa-workflow.
Requirement: <current source>; scope/version: <current scope>.
Existing cases: <latest file, or create new>; output: <task directory>.
Review rules and design cases only. Do not operate business systems or update the knowledge base.
```

## Actual execution

```text
Use $erp-qa-workflow to execute the designated cases.
Environment/organization: <confirmed target>; primary file: <latest cases>.
For this task, I authorize creating/adjusting dedicated QA data in this test environment and performing the business actions required by these cases.
Discover tools from local configuration, verify downstream checkpoints, diagnose errors, and update the primary file.
```

## Resume or diagnose read-only

```text
Use $erp-qa-workflow. Restore the current rule ledger and manual edits; retest only cases affected by this change and preserve IDs.
```

```text
Use $erp-qa-workflow to diagnose <business key/time/error> read-only. Verify the target environment and do not retrigger business operations.
```

The actual user must adopt any write-authorization example within their own task and permissions. Installing this Skill or copying an example grants no authorization.
