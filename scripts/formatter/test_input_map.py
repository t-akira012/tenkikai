from __future__ import annotations

import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent.parent
AUTOMATION_MASK = -2147483648
INPUTS = (
    (0, "holdfwd", "/$F", 1),
    (1, "holdback", "/$B", 2),
    (2, "holdup", "/$U", 4),
    (3, "holddown", "/$D", 8),
    (4, "x", "x", 16),
    (5, "y", "y", 32),
    (6, "z", "z", 64),
    (7, "a", "a", 128),
    (8, "b", "b", 256),
    (9, "c", "c", 512),
    (10, "s", "s", 1024),
    (11, "recovery", "x+y", 2048),
    (12, "FF", "F,F", 4096),
    (13, "BB", "B,B", 8192),
    (14, "rush", "D,DF,F,a", 16384),
    (14, "rush_26", "D,F,a", 16384),
    (15, "two_handed_projectile", "D,D,a", 32768),
    (16, "one_handed_projectile", "D,D,b", 65536),
    (18, "bachibachi", "D,D,y", 262144),
    (19, "light_pillar", "D,D,x", 524288),
    (20, "super_cut_in", "D,D,s", 1048576),
)


def source_text(relative_path: str) -> str:
    return (ROOT / relative_path).read_bytes().decode("latin-1")


class InputMapTest(unittest.TestCase):
    def test_command_definitions_match_input_map(self) -> None:
        command_text = source_text("cns/command.cmd")
        command_header = command_text.split("[statedef -1]", 1)[0]
        actual = {
            name: input_definition
            for name, input_definition in re.findall(
                r'^\[Command\]\nname="([^"]+)"\ncommand=(.+)\ntime=\d+$',
                command_header,
                re.MULTILINE,
            )
        }
        expected = {name: input_definition for _, name, input_definition, _ in INPUTS}

        self.assertEqual(actual, expected)

    def test_command_conversion_matches_input_map(self) -> None:
        command_text = source_text("cns/command.cmd")
        state_minus_one = command_text.split("[statedef -1]", 1)[1]

        first_change_state = state_minus_one.index("type=changestate")
        reset = f"var(2)=var(2)&{AUTOMATION_MASK}"
        self.assertEqual(state_minus_one.count(reset), 1)
        self.assertLess(state_minus_one.index(reset), first_change_state)
        for _, name, _, mask in INPUTS:
            conversion = (
                "type=varset\n"
                "triggerall=roundstate=2\n"
                f"trigger1=(var(2)&{AUTOMATION_MASK})=0\n"
                f'trigger1=command="{name}"\n'
                f"var(2)=var(2)|{mask}"
            )
            self.assertEqual(state_minus_one.count(conversion), 1, name)
            self.assertLess(state_minus_one.index(conversion), first_change_state)

    def test_automation_flag_is_first_state_minus_two_controller(self) -> None:
        observ_text = source_text("cns/observ.cns")
        state_minus_two = observ_text.split("[statedef -2]", 1)[1]
        first_controller = state_minus_two.index("[state ]")
        next_controller = state_minus_two.index("[state ]", first_controller + 1)
        automation_controller = state_minus_two[first_controller:next_controller]

        self.assertIn("type=varset", automation_controller)
        self.assertIn("triggerall=!ishelper", automation_controller)
        self.assertIn(f"var(2)=var(2)|{AUTOMATION_MASK}", automation_controller)

    def test_input_consumers_do_not_use_command(self) -> None:
        for relative_path in (
            "cns/state.cns",
            "cns/observ.cns",
            "cns/helper.cns",
            "cns/common1.cns",
        ):
            self.assertNotRegex(
                source_text(relative_path),
                re.compile(r"\bcommand\b", re.IGNORECASE),
            )

    def test_fixed_document_contains_each_bit_assignment(self) -> None:
        document = (ROOT / "docs/AGENTS.input-map.md").read_text(encoding="utf-8")
        for bit, name, input_definition, mask in INPUTS:
            row = f"| {bit} | `{mask}` | `{name}` | `{input_definition}` |"
            self.assertIn(row, document)

        self.assertIn("ビット31は自動運用フラグ専用", document)
        self.assertIn(f"var(2)=var(2)&{AUTOMATION_MASK}", document)

    def test_automation_document_defines_cpu_command_arbitration(self) -> None:
        document = (ROOT / "docs/AGENTS.automation.md").read_text(encoding="utf-8")

        self.assertIn("CPUモードでも`command`は入力される", document)
        self.assertIn("その内容はランダム", document)
        self.assertIn(f"(var(2)&{AUTOMATION_MASK})=0", document)
        self.assertIn("`docs/automation/`", document)


if __name__ == "__main__":
    unittest.main()
