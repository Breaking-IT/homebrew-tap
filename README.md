# BreakTest Homebrew tap

Install the [BreakTest](https://github.com/Breaking-IT/breaktest) CLI on macOS or Linux (Apple silicon, ARM64 or x86-64).

```sh
brew install breaking-it/tap/breaktest
bt --version
```

Update with `brew upgrade breaking-it/tap/breaktest`. Remove with `brew uninstall breaktest`.

## Studio on macOS

Studio includes the CLI. Choose one installation to avoid conflicting copies of `bt`.
The package requires administrator privileges and downloads Chromium by default.
The current unsigned installer may be blocked by Gatekeeper. See the
[installation guide](https://github.com/Breaking-IT/breaktest/blob/main/docs/INSTALL.md).

```sh
brew install --cask breaking-it/tap/breaktest-studio
```

Update with `brew upgrade --cask breaking-it/tap/breaktest-studio`.

## Releases

[Sync BreakTest](https://github.com/Breaking-IT/homebrew-tap/actions/workflows/sync.yml) checks the latest stable GitHub release
hourly and can also be run manually. It checks all six package hashes against both
SHA256SUMS.txt and GitHub asset digests before updating either package.
A missing or inconsistent asset fails the run and leaves the previous version available.
Edit the Ruby files under `templates/` and run `python3 update.py` with an authenticated
GitHub CLI to regenerate locally.

After publishing, the workflow tests the exact commit on macOS and Linux and fetches
the Studio package on macOS. Run `python3 -B -m unittest` to test the generator offline.
If the tap is inactive for 60 days, [GitHub pauses scheduled runs](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/disable-and-enable-workflows).
Re-enable Sync BreakTest under Actions and use **Run workflow** to catch up.
