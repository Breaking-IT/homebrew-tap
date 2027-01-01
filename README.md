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

[Sync BreakTest](https://github.com/Breaking-IT/homebrew-tap/actions/workflows/sync.yml) runs when [BreakTest publishes a stable release](https://github.com/Breaking-IT/breaktest/actions/workflows/homebrew.yml).
It always uses the latest stable release, so retrying an older run cannot roll back the tap. It checks all six package hashes against both
SHA256SUMS.txt and GitHub asset digests before updating either package.
A missing or inconsistent asset fails the run and leaves the previous version available.
Edit the Ruby files under `templates/` and run `python3 update.py` with an authenticated
GitHub CLI to regenerate locally.

After publishing, the workflow tests the exact commit on macOS and Linux and fetches
the Studio package on macOS. Run `python3 -B -m unittest` to test the generator offline.

If the release was published before all assets were ready, use **Run workflow** under
**Sync BreakTest** after uploading them. If dispatch fails, check the
`HOMEBREW_TAP_DISPATCH_TOKEN` Actions secret in the BreakTest repository. It needs
Actions read and write on this tap only. Renew it before its expiration date.
