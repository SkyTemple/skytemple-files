.org ModifyHpStatCap
	bl ModifyHpStatCapStub

.org CopyMonsterToStreamMaxHpBits
	mov r2, #0x10

.org CopyMonsterFromStreamMaxHpBits
	mov r2, #0x10

.org SaveActiveTeamSlotCurHpBits
	mov r2, #0x10

.org SaveActiveTeamSlotMaxHpBits
	mov r2, #0x10

.org LoadActiveTeamSlotCurHpBits
	mov r2, #0x10

.org LoadActiveTeamSlotMaxHpBits
	mov r2, #0x10

.org CreateMonsterSummaryFromTeamMemberMaxHpCap
	.word MaxHpCap

.org ReadHelperMonsterFromSaveMaxHpBits
	mov r2, #0x10

.org WriteHelperMonsterForSaveMaxHpBits
	mov r2, #0x10

.org AiMovementMaxHpCap
	.word MaxHpCap
