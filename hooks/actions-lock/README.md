# GitHub Actions Lockfile

Runs [github/gh-actions-lock](https://github.com/github/gh-actions-lock) to verify or fix the GitHub Actions lockfile.

## Requirements

The hooks require the GitHub CLI, the `gh-actions-lock` extension, network access and GitHub authentication.

## Hooks

|         Hook          |                      Behaviour                      |
| :-------------------: | :-------------------------------------------------: |
|  `actions-lock-fix`   | Fixes resolvable issues without interactive prompts |
| `actions-lock-verify` |     Checks the lockfile without changing files      |

Both hooks run on every commit and let `gh actions-lock` find the workflows itself rather than passing staged filenames.
Both fail if the lockfile exists but is not tracked or staged by Git.

## Usage

Choose one hook for `.pre-commit-config.yaml`: we recommend `actions-lock-fix` to fix resolvable issues automatically.
Use `actions-lock-verify` instead if you prefer a read-only check.
Running both is generally redundant and performs two network checks.
Run independent lockfile verification in CI regardless of which hook you choose.

### Fixing the Lockfile

```yaml
---
repos:
  - repo: https://github.com/ministryofjustice/pre-commit
    rev: <commit SHA> # frozen: vx.x.x
    hooks:
      - id: actions-lock-fix
```

> [!NOTE]
> The fix hook can modify workflow files as well as `.github/workflows/actions.lock`.
> Review and stage all changes, including any newly created lockfile, before committing again.
> Some findings may still require manual intervention.

### Read-only Verification

To check the lockfile without changing files, select the verify hook instead:

```yaml
repos:
  - repo: https://github.com/ministryofjustice/pre-commit
    rev: <commit SHA> # frozen: vx.x.x
    hooks:
      - id: actions-lock-verify
```
