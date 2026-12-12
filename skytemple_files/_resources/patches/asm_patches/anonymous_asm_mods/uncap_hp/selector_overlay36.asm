.relativeinclude on

.if PPMD_GameVer == GameVer_EoS_NA
	.include "common/patch_overlay36.asm"
.elseif PPMD_GameVer == GameVer_EoS_EU
	.include "common/patch_overlay36.asm"
.elseif PPMD_GameVer == GameVer_EoS_JP
	.include "common/patch_overlay36.asm"
.endif

.relativeinclude off
