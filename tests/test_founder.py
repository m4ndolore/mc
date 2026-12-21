import json
import unittest
from pathlib import Path

plugin = Path(__file__).resolve().parents[1] / "plugins/mc-defense-funding"

class FounderTest(unittest.TestCase):
    def test_identity(self):
        manifest = json.loads((plugin / ".claude-plugin/plugin.json").read_text())
        self.assertEqual(manifest["displayName"], "Build What Matters")
        self.assertEqual(manifest["name"], "mc-defense-funding")

    def test_routing(self):
        servers = json.loads((plugin / ".mcp.json").read_text())["mcpServers"]
        self.assertEqual(servers["sam"]["url"], "https://sam.1102tools.com/mcp")
        instructions = (plugin / "skills/build-what-matters/SKILL.md").read_text()
        for term in ["search_builders", "search_opportunities", "usaspending", "sam", "references/builders.json"]:
            self.assertIn(term, instructions)

    def test_public_fallback(self):
        data = json.loads((plugin / "skills/build-what-matters/references/builders.json").read_text())
        self.assertTrue(data["exported"])
        self.assertTrue(any("Skyline" in b["name"] for b in data["builders"]))
        for b in data["builders"]:
            self.assertLessEqual(set(b), {"name", "productName", "missionArea", "description", "website", "technologyArea"})
