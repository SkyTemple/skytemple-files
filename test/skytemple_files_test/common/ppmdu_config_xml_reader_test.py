#  Copyright 2020-2026 SkyTemple Contributors
#
#  This file is part of SkyTemple.
#
#  SkyTemple is free software: you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation, either version 3 of the License, or
#  (at your option) any later version.
#
#  SkyTemple is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with SkyTemple.  If not, see <https://www.gnu.org/licenses/>.
import os
import tempfile
import unittest
from types import SimpleNamespace
from unittest.mock import MagicMock, patch
from xml.etree import ElementTree
from xml.etree.ElementTree import ParseError

from skytemple_files.common.ppmdu_config.data import (
    Pmd2Patch,
    Pmd2PatchParameter,
    Pmd2PatchParameterOption,
    Pmd2PatchParameterType,
)
from skytemple_files.common.ppmdu_config.xml_reader import (
    Pmd2AsmPatchesConstantsXmlReader,
    Pmd2XmlReader,
)
from skytemple_files.patch.arm_patcher import ArmPatcher
from skytemple_files.patch.errors import PatchNotConfiguredError
from skytemple_files.patch.patches import Patcher

EXPECTED_SELECT_PARAMS = {
    ("AddTypes", "FairyTypeMatchup"): [0, 1, 2],
    ("ChangeMoveStatsDisplay", "DisplayVal"): [1, 0],
    ("PushAllies", "ReplaceStrings"): [1, 0],
    ("DungeonInterrupt", "InterruptHeal"): [0, 1, 2, 3],
    ("AppraiseAll", "ReplaceStrings"): [1, 0],
    ("BetterEnemyEvolution", "_UpdateStats"): [1, 0],
    ("BetterEnemyEvolution", "_FullHeal"): [1, 0],
    ("BetterEnemyEvolution", "_UpdateMoves"): [1, 0],
    ("BetterEnemyEvolution", "_EvolveWithRevive"): [1, 0],
}


def _parse_patch_xml(params_xml: str):
    xml = ElementTree.fromstring(
        f"""
        <ASMPatchesConstants>
            <LooseBinFiles />
            <PatchesDir>
                <Game id="EoS_NA" filepath="asm_patches" stubpath="stub.asm" />
            </PatchesDir>
            <Patches>
                <Game id="EoS_NA">
                    <Patch id="TestPatch">
                        <Parameters>
                            {params_xml}
                        </Parameters>
                    </Patch>
                </Game>
            </Patches>
        </ASMPatchesConstants>
        """
    )
    return Pmd2AsmPatchesConstantsXmlReader("EoS_NA").read(xml).patches["TestPatch"]


class Pmd2PatchParameterXmlReaderTestCase(unittest.TestCase):
    def test_select_option_types_are_parsed_from_option_element(self):
        patch_data = _parse_patch_xml(
            """
            <Param name="IntSelect" label="Int select" type="select">
                <Option label="Zero" type="int">0</Option>
                <Option label="Hex" type="int">0x10</Option>
                <Option label="Neg" type="int"> -2 </Option>
            </Param>
            <Param name="StrSelect" label="Str select" type="select">
                <Option label="NumericText" type="str">42</Option>
                <Option label="Untyped">1</Option>
                <Option label="Empty" type="str" />
                <Option value="AttrFallback">fallback_text</Option>
                <Option>plain_text</Option>
            </Param>
            """
        )

        int_options = patch_data.parameters["IntSelect"].options
        assert int_options is not None
        self.assertEqual(
            [
                (Pmd2PatchParameterType.INTEGER, int, 0),
                (Pmd2PatchParameterType.INTEGER, int, 16),
                (Pmd2PatchParameterType.INTEGER, int, -2),
            ],
            [(o.type, type(o.value), o.value) for o in int_options],
        )

        str_options = patch_data.parameters["StrSelect"].options
        assert str_options is not None
        self.assertEqual(
            [
                (Pmd2PatchParameterType.STRING, str, "42", "NumericText"),
                (Pmd2PatchParameterType.STRING, str, "1", "Untyped"),
                (Pmd2PatchParameterType.STRING, str, "", "Empty"),
                (Pmd2PatchParameterType.STRING, str, "fallback_text", "AttrFallback"),
                (Pmd2PatchParameterType.STRING, str, "plain_text", "plain_text"),
            ],
            [(o.type, type(o.value), o.value, o.label) for o in str_options],
        )

    def test_invalid_select_options_raise_parse_error(self):
        cases = [
            '<Option label="Nested" type="select">0</Option>',
            '<Option label="Unknown" type="float">1.5</Option>',
            '<Option label="EmptyInt" type="int" />',
            '<Option label="WhitespaceInt" type="int">   </Option>',
        ]
        for option_xml in cases:
            with self.subTest(option_xml=option_xml):
                with self.assertRaises(ParseError):
                    _parse_patch_xml(f'<Param name="P" label="P" type="select">{option_xml}</Param>')

    def test_bundled_select_options_match_expected_int_values(self):
        for region in ("EoS_NA", "EoS_EU", "EoS_JP"):
            config = Pmd2XmlReader.load_default(region)
            actual = {}
            for patch_id, patch_data in config.asm_patches_constants.patches.items():
                for name, param in patch_data.parameters.items():
                    if param.type == Pmd2PatchParameterType.SELECT:
                        assert param.options is not None
                        for option in param.options:
                            self.assertEqual(Pmd2PatchParameterType.INTEGER, option.type)
                            self.assertIs(int, type(option.value))
                        actual[(patch_id, name)] = [o.value for o in param.options]
            self.assertEqual(EXPECTED_SELECT_PARAMS, actual, region)

    def test_patcher_rejects_bool_and_str_for_int_select_option(self):
        param = Pmd2PatchParameter(
            name="Flag",
            type=Pmd2PatchParameterType.SELECT,
            label="Flag",
            options=[
                Pmd2PatchParameterOption(Pmd2PatchParameterType.INTEGER, "No", 0),
                Pmd2PatchParameterOption(Pmd2PatchParameterType.INTEGER, "Yes", 1),
            ],
        )
        patch_data = Pmd2Patch("TestPatch", [], [], [param])
        fake_handler = MagicMock()
        fake_patcher = SimpleNamespace(
            _loaded_patches={"TestPatch": fake_handler},
            _config=SimpleNamespace(asm_patches_constants=SimpleNamespace(patches={"TestPatch": patch_data})),
            _rom=MagicMock(),
            _apply_armips=MagicMock(),
        )

        for bad_value in ("0", "1", False, True):
            with self.subTest(bad_value=bad_value):
                with self.assertRaises(PatchNotConfiguredError):
                    Patcher.apply(fake_patcher, "TestPatch", {"Flag": bad_value})  # type: ignore[arg-type]

        Patcher.apply(fake_patcher, "TestPatch", {"Flag": 1})  # type: ignore[arg-type]
        fake_handler.supply_parameters.assert_called_once_with({"Flag": 1})

    def test_arm_patcher_formats_int_unquoted_and_str_quoted(self):
        fake_rom = MagicMock()
        arm_patcher = ArmPatcher(fake_rom)
        patch_data = Pmd2Patch("TestPatch", [], [], [])
        captured = {}

        class FakeProc:
            def wait(self):
                return 0

        def fake_popen(cmd_line, **_kwargs):
            captured["cmd_line"] = cmd_line
            return FakeProc()

        with tempfile.TemporaryDirectory() as patch_dir:
            with open(os.path.join(patch_dir, "stub.asm"), "w", encoding="utf-8"):
                pass
            with patch("skytemple_files.patch.arm_patcher.subprocess.Popen", side_effect=fake_popen):
                arm_patcher.apply(
                    patch_data,
                    {},
                    patch_dir,
                    "stub.asm",
                    "EoS_NA",
                    {"IntVal": 1, "StrVal": "1"},
                )

        self.assertEqual(
            ["-equ", "IntVal", "1", "-equ", "StrVal", '"1"'],
            captured["cmd_line"][2:],
        )
