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
import unittest
from xml.etree import ElementTree

from skytemple_files.common.ppmdu_config.data import Pmd2PatchParameterType
from skytemple_files.common.ppmdu_config.xml_reader import (
    Pmd2AsmPatchesConstantsXmlReader,
    Pmd2XmlReader,
)


class Pmd2PatchParameterXmlReaderTestCase(unittest.TestCase):
    def test_select_option_types_are_parsed_from_option_element(self):
        xml = ElementTree.fromstring(
            """
            <ASMPatchesConstants>
                <LooseBinFiles />
                <PatchesDir>
                    <Game id="EoS_NA" filepath="asm_patches" stubpath="stub.asm" />
                </PatchesDir>
                <Patches>
                    <Game id="EoS_NA">
                        <Patch id="TestPatch">
                            <Parameters>
                                <Param name="IntSelect" label="Int select" type="select">
                                    <Option label="Zero" type="int">0</Option>
                                    <Option label="Hex" type="int">0x10</Option>
                                </Param>
                                <Param name="StrSelect" label="Str select" type="select">
                                    <Option label="NumericText" type="str">42</Option>
                                </Param>
                            </Parameters>
                        </Patch>
                    </Game>
                </Patches>
            </ASMPatchesConstants>
            """
        )

        constants = Pmd2AsmPatchesConstantsXmlReader("EoS_NA").read(xml)
        patch = constants.patches["TestPatch"]

        int_options = patch.parameters["IntSelect"].options
        assert int_options is not None
        self.assertEqual(Pmd2PatchParameterType.INTEGER, int_options[0].type)
        self.assertIs(int, type(int_options[0].value))
        self.assertEqual(0, int_options[0].value)
        self.assertEqual(Pmd2PatchParameterType.INTEGER, int_options[1].type)
        self.assertIs(int, type(int_options[1].value))
        self.assertEqual(16, int_options[1].value)

        str_options = patch.parameters["StrSelect"].options
        assert str_options is not None
        self.assertEqual(Pmd2PatchParameterType.STRING, str_options[0].type)
        self.assertIs(str, type(str_options[0].value))
        self.assertEqual("42", str_options[0].value)

    def test_bundled_select_int_options_parse_as_int(self):
        config = Pmd2XmlReader.load_default("EoS_NA")
        found = 0
        for patch in config.asm_patches_constants.patches.values():
            for param in patch.parameters.values():
                if param.type == Pmd2PatchParameterType.SELECT:
                    assert param.options is not None
                    for option in param.options:
                        if option.type == Pmd2PatchParameterType.INTEGER:
                            self.assertIs(int, type(option.value))
                            found += 1
        self.assertGreater(found, 0)
