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
from __future__ import annotations

from collections.abc import Callable

from ndspy.rom import NintendoDSRom

from skytemple_files.common.i18n_util import _
from skytemple_files.common.ppmdu_config.data import (
    GAME_REGION_EU,
    GAME_REGION_JP,
    GAME_REGION_US,
    GAME_VERSION_EOS,
    Pmd2Data,
)
from skytemple_files.common.util import get_binary_from_rom, read_u32
from skytemple_files.patch.category import PatchCategory
from skytemple_files.patch.handler.abstract import AbstractPatchHandler, DependantPatch

MODIFY_HP_STAT_ORIGINAL_INSTR = 0xE2623FFA  # rsb r3, r2, #0x3e8
MODIFY_HP_STAT_OFFSET_US = 0x54FD4
MODIFY_HP_STAT_OFFSET_EU = 0x55350
MODIFY_HP_STAT_OFFSET_JP = 0x5530C

MOV_R2_16_INSTR = 0xE3A02010  # mov r2, #0x10
SAVE_TEAM_SLOT_OFFSET_US = 0x596BC
SAVE_TEAM_SLOT_OFFSET_EU = 0x59A38
SAVE_TEAM_SLOT_OFFSET_JP = 0x599B8

DISPLAY_UI_BAR_OFFSET_US = 0x59B08
DISPLAY_UI_BAR_OFFSET_EU = 0x59D98
DISPLAY_UI_BAR_OFFSET_JP = 0x59838
DISPLAY_UI_BAR_SHIFTED_X = 0xA2


class UncapHpPatchHandler(AbstractPatchHandler, DependantPatch):
    @property
    def name(self) -> str:
        return "UncapHp"

    @property
    def description(self) -> str:
        return _(
            "Raises the maximum HP cap from 999 to MaxHpCap (default 9999) for dungeon enemies, "
            "bosses, the player, and recruited allies across dungeon gameplay, move effects and "
            "full-HP healing moves, dungeon menus and result summary, overworld team status, HP "
            "gauge icons, and Luminous Spring evolution, widens monster and active-team HP save "
            "serialization from 10 to 16 bits, and adjusts the dungeon HUD HP bar to fit 4-digit "
            "values.\n"
            "WARNING: Widening HP fields changes the regular save bitstream layout (also written "
            "during quicksaves). Existing save files created before applying this patch will be "
            "incompatible and fail to load; a new save file is required."
        )

    @property
    def author(self) -> str:
        return "Anonymous"

    @property
    def version(self) -> str:
        return "0.1.0"

    def depends_on(self) -> list[str]:
        return ["ExtraSpace"]

    @property
    def category(self) -> PatchCategory:
        return PatchCategory.IMPROVEMENT_TWEAK

    def is_applied(self, rom: NintendoDSRom, config: Pmd2Data) -> bool:
        if config.game_version == GAME_VERSION_EOS:
            overlay29 = get_binary_from_rom(rom, config.bin_sections.overlay29)
            if config.game_region == GAME_REGION_US:
                return (
                    read_u32(rom.arm9, MODIFY_HP_STAT_OFFSET_US) != MODIFY_HP_STAT_ORIGINAL_INSTR
                    and read_u32(rom.arm9, SAVE_TEAM_SLOT_OFFSET_US) == MOV_R2_16_INSTR
                    and (read_u32(overlay29, DISPLAY_UI_BAR_OFFSET_US) & 0xFF) == DISPLAY_UI_BAR_SHIFTED_X
                )
            if config.game_region == GAME_REGION_EU:
                return (
                    read_u32(rom.arm9, MODIFY_HP_STAT_OFFSET_EU) != MODIFY_HP_STAT_ORIGINAL_INSTR
                    and read_u32(rom.arm9, SAVE_TEAM_SLOT_OFFSET_EU) == MOV_R2_16_INSTR
                    and (read_u32(overlay29, DISPLAY_UI_BAR_OFFSET_EU) & 0xFF) == DISPLAY_UI_BAR_SHIFTED_X
                )
            if config.game_region == GAME_REGION_JP:
                return (
                    read_u32(rom.arm9, MODIFY_HP_STAT_OFFSET_JP) != MODIFY_HP_STAT_ORIGINAL_INSTR
                    and read_u32(rom.arm9, SAVE_TEAM_SLOT_OFFSET_JP) == MOV_R2_16_INSTR
                    and (read_u32(overlay29, DISPLAY_UI_BAR_OFFSET_JP) & 0xFF) == DISPLAY_UI_BAR_SHIFTED_X
                )
        raise NotImplementedError()

    def apply(self, apply: Callable[[], None], rom: NintendoDSRom, config: Pmd2Data) -> None:
        apply()

    def unapply(self, unapply: Callable[[], None], rom: NintendoDSRom, config: Pmd2Data) -> None:
        raise NotImplementedError()
