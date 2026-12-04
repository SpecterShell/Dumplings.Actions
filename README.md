# Dumplings Actions

Run a checked-out Dumplings composition on a Windows runner. The caller owns its tasks, presets, credentials, schedule, and state commits. Neither action checks out repositories or changes permissions.

Use `setup` to restore the PowerShell modules pinned by the composition. Set `browser: "true"` for tasks that use Playwright. This step expects the module cache helper in `Utilities/GitHubActions` and the optional browser helper in the installed browser plugin.

The root action runs `Core/Index.ps1`. It defaults to preview mode, passes `-EnableSubmit -Dry`, and does not request messaging or state writes. Custom task code still runs. Use trusted tasks only. Set `mode: update` to enable writes, messages, and submission. Forward only the secrets your composition needs.

```yaml
steps:
  - uses: actions/checkout@11d5960a326750d5838078e36cf38b85af677262
    with:
      submodules: recursive
  - uses: OWNER/Dumplings.Actions/setup@cc56e081b77814bca5d6057bfbdf4f22ecd3c0c5
  - uses: OWNER/Dumplings.Actions@cc56e081b77814bca5d6057bfbdf4f22ecd3c0c5
    with:
      tasks: |
        Example.First
        Example.Second
      throttle-limit: "2"
```

Pin both actions to the same reviewed commit SHA. When the checkout has a custom location, set `working-directory` on both actions. The repository is public; the caller's Actions policy must allow this action.

The run action takes typed inputs, not a free-form PowerShell argument string. Use it for calls that fit those inputs, such as a scheduled update with `mode: update` and `throttle-limit: "2"`. If a manual workflow accepts arbitrary Core arguments, keep that invocation in the caller.

The setup action uses the cache action's post-job save. Keep separate restore and save steps if the caller needs to persist its cache before running Core, even when a later step fails.

Run `./tests/Test-Action.ps1` with PowerShell 7.4 or later for an offline smoke test.
