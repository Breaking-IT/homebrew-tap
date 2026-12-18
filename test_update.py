import hashlib
import unittest

from update import generate


class UpdateTests(unittest.TestCase):
    def setUp(self):
        names = [
            f"bt-1.2.3-{os}-{arch}.tar.gz"
            for os in ("macos", "linux") for arch in ("arm64", "x86_64")
        ] + ["BreakTest-1.2.3-macos-arm64.pkg", "BreakTest-1.2.3-macos-x86_64.pkg"]
        hashes = {name: hashlib.sha256(name.encode()).hexdigest() for name in names}
        self.sums = "".join(f"{digest}  {name}\n" for name, digest in hashes.items()).encode()
        hashes["SHA256SUMS.txt"] = hashlib.sha256(self.sums).hexdigest()
        self.assets = [{"name": name, "digest": "sha256:" + digest} for name, digest in hashes.items()]
        self.release = dict(tag_name="v1.2.3", draft=False, prerelease=False, assets=self.assets)

    def test_new_release(self):
        formula, cask = generate(self.release, self.sums).values()
        for content in (formula, cask):
            self.assertIn('version "1.2.3"', content)
        for asset in self.assets[:-1]:
            target = cask if asset["name"].endswith(".pkg") else formula
            self.assertIn(asset["digest"][7:], target)

    def test_incomplete_release(self):
        del self.assets[2]
        with self.assertRaises(KeyError):
            generate(self.release, self.sums)

    def test_digest_mismatch(self):
        self.assets[0]["digest"] = self.assets[1]["digest"]
        with self.assertRaises(ValueError):
            generate(self.release, self.sums)

    def test_unstable(self):
        for field in ("draft", "prerelease"):
            with self.assertRaises(ValueError):
                generate({**self.release, field: True}, self.sums)
