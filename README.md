# Dumplings Actions

Run a checked-out Dumplings composition on a Windows runner. The caller owns its tasks, presets, credentials, schedule, and state commits. Neither action checks out repositories or changes permissions.

Use `setup` to restore the PowerShell modules pinned by the composition. Set `browser: "true"` for tasks that use Playwright. This step expects the module cache helper in `Utilities/GitHubActions` and the optional browser helper in the installed browser plugin.

The root action runs `Core/Index.ps1`. It defaults to preview mode, passes `-EnableSubmit -Dry`, and does not request messaging or state writes. Custom task code still runs. Use trusted tasks only. Set `mode: update` to enable writes, messages, and submission. Forward only the secrets your composition needs.

```yaml
steps:
  - uses: actions/checkout@11d5960a326750d5838078e36cf38b85af677262
    with:
      submodules: recursive
  - uses: OWNER/Dumplings.Actions/setup@COMMIT
  - uses: OWNER/Dumplings.Actions@COMMIT
    with:
      tasks: |
        Example.First
        Example.Second
      throttle-limit: "2"
```

Replace the placeholders with the repository owner and the same reviewed commit SHA in both steps. When the checkout has a custom location, set `working-directory` on both actions.

GitHub permits direct use of personal private actions only from eligible private repositories with access enabled. A public template must also work without this action. See [GitHub's access rules](https://docs.github.com/en/actions/how-tos/reuse-automations/share-across-private-repositories).

Run `./tests/Test-Action.ps1` with PowerShell 7.4 or later for an offline smoke test.
