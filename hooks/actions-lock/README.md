# GitHub Actions Lockfile

Runs [github/gh-actions-lock](https://github.com/github/gh-actions-lock) to verify or fix the GitHub Actions lockfile.

## Requirements

The hooks require the GitHub CLI, the `gh-actions-lock` extension, network access and GitHub authentication.

## Hooks

|         Hook          |                      Behaviour                      |
| :-------------------: | :-------------------------------------------------: |
| `actions-lock-verify` |     Checks the lockfile without changing files      |
|  `actions-lock-fix`   | Fixes resolvable issues without interactive prompts |

Both hooks run on every commit and let `gh actions-lock` find the workflows itself rather than passing staged filenames.

## Usage

Add a hook to `.pre-commit-config.yaml`:

```yaml
---
repos:
  - repo: https://github.com/ministryofjustice/pre-commit
    rev: <commit SHA> # frozen: vx.x.x
    hooks:
      - id: actions-lock-verify
```

### Fixing the Lockfile

To fix resolvable issues instead of only verifying them, select the fix hook:

```yaml
repos:
  - repo: https://github.com/ministryofjustice/pre-commit
    rev: <commit SHA> # frozen: vx.x.x
    hooks:
      - id: actions-lock-fix
```

> [!NOTE]
> The fix hook can modify workflow files as well as `.github/workflows/actions.lock`.
> Review and stage all changes, including any newly created lockfile, before committing again.
> The hook fails if the lockfile exists but is not tracked or staged by Git.
> Some findings may still require manual intervention.
