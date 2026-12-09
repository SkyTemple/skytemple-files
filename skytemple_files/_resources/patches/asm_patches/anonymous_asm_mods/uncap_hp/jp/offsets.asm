.relativeinclude on
.nds
.arm

.ifndef UNCAP_HP_OFFSETS
.definelabel UNCAP_HP_OFFSETS, 1

; arm9
.definelabel ModifyHpStatCapStub, 0x023A8C80
.definelabel ModifyHpStatCap, 0x0205530C
.definelabel CopyMonsterToStreamMaxHpBits, 0x020596A8
.definelabel CopyMonsterFromStreamMaxHpBits, 0x020597D0
.definelabel SaveActiveTeamSlotCurHpBits, 0x020599A8
.definelabel SaveActiveTeamSlotMaxHpBits, 0x020599B8
.definelabel LoadActiveTeamSlotCurHpBits, 0x02059C74
.definelabel LoadActiveTeamSlotMaxHpBits, 0x02059C84
.definelabel CreateMonsterSummaryFromTeamMemberMaxHpCap, 0x0205B304
.definelabel ReadHelperMonsterFromSaveMaxHpBits, 0x0205C178
.definelabel WriteHelperMonsterForSaveMaxHpBits, 0x0205C37C

; overlay29
.definelabel UpdateStatusIconFlagsMaxHpCap, 0x022E5440
.definelabel UpdateTopScreenTeamStatusMaxHpCap, 0x022EA4BC
.definelabel CreateMonsterSummaryFromEntityMaxHpCap, 0x022FA5B4
.definelabel TryActivateNewFloorHpRestorationMaxHpCap, 0x022FC2D4
.definelabel HasLowHealthMaxHpCap, 0x022FCB48
.definelabel SetHpRegenCap1, 0x022FCD0C
.definelabel SetHpRegenCap2, 0x022FCDF0
.definelabel SpawnMonsterMaxHpCap, 0x022FE704
.definelabel MonsterHasQuarterHpMaxHpCap, 0x02301BF8
.definelabel ShouldMonsterRunAwayMaxHpCap, 0x02302C14
.definelabel DisplayRunAwayIfTriggeredMaxHpCap, 0x02302CC8
.definelabel EnemyEvolutionMaxHpCap, 0x02303F80
.definelabel LevelUpItemEffectMaxHpCap, 0x0230414C
.definelabel LevelUpMaxHpCap, 0x023047C4
.definelabel LevelDownMaxHpCap, 0x02304A18
.definelabel TickStatusAndHealthRegenMaxHpCap, 0x02312D2C
.definelabel TryRestoreHpMaxHpCap, 0x023167B8
.definelabel TryIncreaseHpMaxHpCap, 0x02316ACC
.definelabel ApplyAquaRingHealingMaxHpCap, 0x02319924
.definelabel GetAiUseItemProbabilityMaxHpCap, 0x0231FD98
.definelabel DoMovePainSplitMaxHpCap, 0x0232788C
.definelabel DoMoveReversalMaxHpCap, 0x02328ACC
.definelabel DoMoveWaterSpoutMaxHpCap, 0x02329314
.definelabel DoMoveRecoverHpMaxHpCap, 0x023294F8
.definelabel DoMoveRecoverHpTeamMaxHpCap, 0x0232A6B8
.definelabel DoMoveEruptionMaxHpCap, 0x0232C88C
.definelabel DoMoveDamageHpDependentMaxHpCap, 0x0232F330
.definelabel DoMoveTag0x1A7MaxHpCap, 0x0232FC04
.definelabel DisplayUiMaxHpCap, 0x02337304

.definelabel DisplayUiBarX1, 0x02337118
.definelabel DisplayUiBarWidth1, 0x02337158
.definelabel DisplayUiBarX2, 0x02337170
.definelabel DisplayUiBarWidth2, 0x02337184
.definelabel DisplayUiBarWidth3, 0x02337188
.definelabel DisplayUiBarWidth4, 0x0233718C
.definelabel DisplayUiBarX3, 0x02337190
.definelabel DisplayUiBarX4, 0x02337208
.definelabel DisplayUiBarX5, 0x02337210
.endif
