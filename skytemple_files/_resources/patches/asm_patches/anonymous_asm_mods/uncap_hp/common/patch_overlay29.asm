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
