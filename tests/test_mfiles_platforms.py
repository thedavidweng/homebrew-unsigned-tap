import json
import re
import subprocess
import unittest
from pathlib import Path


class MfilesPlatformTests(unittest.TestCase):
    def test_platforms_keep_compatible_versions(self):
        script = '''
          require "json"
          require "cask/cask_loader"
          require "simulate_system"
          source = File.read(ARGV.fetch(0))
          results = [:big_sur, :monterey, :sequoia].flat_map do |os|
            [:arm, :intel].map do |arch|
              Homebrew::SimulateSystem.with(os: os, arch: arch) do
                cask = Cask::CaskLoader::FromContentLoader.new(source).load(config: nil)
                [os, arch, cask.version.to_s, cask.livecheck.skip?]
              end
            end
          end
          puts JSON.generate(results)
        '''
        path = Path(__file__).resolve().parents[1] / "Casks/mfiles.rb"
        result = subprocess.check_output(["brew", "ruby", "-e", script, str(path)], text=True)
        # Automated bumps update the current version; the legacy version stays fixed.
        current = re.search(
            r'on_monterey :or_newer do\s+version "([^"]+)"',
            path.read_text(),
        )
        self.assertIsNotNone(current)
        self.assertNotEqual(current.group(1), "2.5.3,20240328")
        self.assertEqual(json.loads(result), [
            ["big_sur", "arm", "2.5.3,20240328", True],
            ["big_sur", "intel", "2.5.3,20240328", True],
            ["monterey", "arm", current.group(1), False],
            ["monterey", "intel", current.group(1), False],
            ["sequoia", "arm", current.group(1), False],
            ["sequoia", "intel", current.group(1), False],
        ])
