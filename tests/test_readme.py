import unittest
from pathlib import Path

README = Path(__file__).resolve().parent.parent / "README.md"
PROOF_LINE = "agent-proof a ba85956ffc68"


class ReadmeTest(unittest.TestCase):
    def test_last_line_is_proof_line(self):
        lines = [line for line in README.read_text(encoding="utf-8").splitlines() if line.strip()]
        self.assertEqual(lines[-1], PROOF_LINE)


if __name__ == "__main__":
    unittest.main()
