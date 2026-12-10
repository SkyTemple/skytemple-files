.org UpdateStatusIconFlagsMaxHpCap
	.word MaxHpCap

.org UpdateTopScreenTeamStatusMaxHpCap
	.word MaxHpCap

.org CreateMonsterSummaryFromEntityMaxHpCap
	.word MaxHpCap

.org TryActivateNewFloorHpRestorationMaxHpCap
	.word MaxHpCap

.org HasLowHealthMaxHpCap
	.word MaxHpCap

.org SetHpRegenCap1
	.word MaxHpCap

.org SetHpRegenCap2
	.word MaxHpCap

.org SpawnMonsterMaxHpCap
	.word MaxHpCap

.org MonsterHasQuarterHpMaxHpCap
	.word MaxHpCap

.org ShouldMonsterRunAwayMaxHpCap
	.word MaxHpCap

.org DisplayRunAwayIfTriggeredMaxHpCap
	.word MaxHpCap

.org EnemyEvolutionMaxHpCap
	.word MaxHpCap

.org LevelUpItemEffectMaxHpCap
	.word MaxHpCap

.org LevelUpMaxHpCap
	.word MaxHpCap

.org LevelDownMaxHpCap
	.word MaxHpCap

.org TickStatusAndHealthRegenMaxHpCap
	.word MaxHpCap

.org TryRestoreHpMaxHpCap
	.word MaxHpCap

.org TryIncreaseHpMaxHpCap
	.word MaxHpCap

.org ApplyAquaRingHealingMaxHpCap
	.word MaxHpCap

.org GetAiUseItemProbabilityMaxHpCap
	.word MaxHpCap

.org DoMovePainSplitMaxHpCap
	.word MaxHpCap

.org DoMoveReversalMaxHpCap
	.word MaxHpCap

.org DoMoveWaterSpoutMaxHpCap
	.word MaxHpCap

.org DoMoveRecoverHpMaxHpCap
	.word MaxHpCap

.org DoMoveRecoverHpTeamMaxHpCap
	.word MaxHpCap

.org DoMoveEruptionMaxHpCap
	.word MaxHpCap

.org DoMoveDamageHpDependentMaxHpCap
	.word MaxHpCap

.org DoMoveTag0x1A7MaxHpCap
	.word MaxHpCap

.org DisplayUiMaxHpCap
	.word MaxHpCap

.org UpdateDungeonDisplayMaxHpCap
	.word MaxHpCap

.org ApplyStealthRockTrapEffectMaxHpCap
	.word MaxHpCap

.org UseThrowableItemMaxHpCap
	.word MaxHpCap

.org InitTeamMemberMaxHpCap
	.word MaxHpCap

.org CalcTypeBasedDamageEffectsMaxHpCap1
	.word MaxHpCap

.org CalcTypeBasedDamageEffectsMaxHpCap2
	.word MaxHpCap

.org EndOfTurnMaxHpCap
	.word MaxHpCap

.org MoveHitCheckMaxHpCap
	.word MaxHpCap

.org DoMoveDamageWithRecoilMaxHpCap
	.word MaxHpCap

.org DoMoveDoubleEdgeMaxHpCap
	.word MaxHpCap

.org DoMovePresentMaxHpCap
	.word MaxHpCap

.org DoMoveStruggleMaxHpCap
	.word MaxHpCap

.org DoMoveBrineMaxHpCap
	.word MaxHpCap

.org DoMoveFlareBlitzMaxHpCap
	.word MaxHpCap

.org DoMoveHeadSmashMaxHpCap
	.word MaxHpCap

; Instructions loading 999 into r0 (rsb r0, r3, #0x3e8 or shared literal pool in ApplyDamage)
.org RunDungeonRestoreHpMaxHpCap
	bl LoadMaxHpCapR0Stub

.org ApplyDamageReviveMaxHpCap1
	bl LoadMaxHpCapR0Stub

.org ApplyDamageReviveMaxHpCap2
	bl LoadMaxHpCapR0Stub

.org ApplyDamageReviveMaxHpCap3
	bl LoadMaxHpCapR0Stub

.org OpenMenuRestoreHpMaxHpCap
	bl LoadMaxHpCapR0Stub

; InitOtherMonsterData: replaces `rsb lr, r6, #0x3e8; cmp r5, lr; movgt r5, lr`
.org InitOtherMonsterDataMaxHpCap
	bl ClampR5ToMaxHpCapStub
	nop
	nop

; Shift player HP bar right (+18px: 0x90 -> 0xA2) and narrow max width (0x70 -> 0x5A)
; so 4-digit HP values (HPxxxx/xxxx) never touch the green/orange bar.
; Patch only the immediate low byte so region register differences (e.g. EU r4/r9) stay intact.
.org DisplayUiBarX1
	.byte 0xA2
.org DisplayUiBarWidth1
	.byte 0x5A
.org DisplayUiBarX2
	.byte 0xA2
.org DisplayUiBarWidth2
	.byte 0x5A
.org DisplayUiBarWidth3
	.byte 0x5A
.org DisplayUiBarWidth4
	.byte 0x5A
.org DisplayUiBarX3
	.byte 0xA2
.org DisplayUiBarX4
	.byte 0xA2
.org DisplayUiBarX5
	.byte 0xA2
