.relativeinclude on
.nds
.arm

.ifndef UNCAP_HP_OFFSETS
.definelabel UNCAP_HP_OFFSETS, 1

; arm9
.definelabel ModifyHpStatCapStub, 0x023A8C80
.definelabel ModifyHpStatCap, 0x02055350
.definelabel CopyMonsterToStreamMaxHpBits, 0x02059728
.definelabel CopyMonsterFromStreamMaxHpBits, 0x02059850
.definelabel SaveActiveTeamSlotCurHpBits, 0x02059A28
.definelabel SaveActiveTeamSlotMaxHpBits, 0x02059A38
.definelabel LoadActiveTeamSlotCurHpBits, 0x02059CF4
.definelabel LoadActiveTeamSlotMaxHpBits, 0x02059D04
.definelabel CreateMonsterSummaryFromTeamMemberMaxHpCap, 0x0205B380
.definelabel ReadHelperMonsterFromSaveMaxHpBits, 0x0205C1F4
.definelabel WriteHelperMonsterForSaveMaxHpBits, 0x0205C3F8

; overlay29
.definelabel UpdateStatusIconFlagsMaxHpCap, 0x022E4780
.definelabel UpdateTopScreenTeamStatusMaxHpCap, 0x022E9804
.definelabel CreateMonsterSummaryFromEntityMaxHpCap, 0x022F99FC
.definelabel TryActivateNewFloorHpRestorationMaxHpCap, 0x022FB754
.definelabel HasLowHealthMaxHpCap, 0x022FC080
.definelabel SetHpRegenCap1, 0x022FC244
.definelabel SetHpRegenCap2, 0x022FC328
.definelabel SpawnMonsterMaxHpCap, 0x022FDD0C
.definelabel MonsterHasQuarterHpMaxHpCap, 0x02301240
.definelabel ShouldMonsterRunAwayMaxHpCap, 0x023020D0
.definelabel DisplayRunAwayIfTriggeredMaxHpCap, 0x02302184
.definelabel EnemyEvolutionMaxHpCap, 0x0230345C
.definelabel LevelUpItemEffectMaxHpCap, 0x02303628
.definelabel LevelUpMaxHpCap, 0x02303CA0
.definelabel LevelDownMaxHpCap, 0x02303EF4
.definelabel TickStatusAndHealthRegenMaxHpCap, 0x02312274
.definelabel TryRestoreHpMaxHpCap, 0x02315D40
.definelabel TryIncreaseHpMaxHpCap, 0x02316054
.definelabel ApplyAquaRingHealingMaxHpCap, 0x02318EB4
.definelabel GetAiUseItemProbabilityMaxHpCap, 0x0231F354
.definelabel DoMovePainSplitMaxHpCap, 0x02326E68
.definelabel DoMoveReversalMaxHpCap, 0x023280AC
.definelabel DoMoveWaterSpoutMaxHpCap, 0x023288F8
.definelabel DoMoveRecoverHpMaxHpCap, 0x02328ADC
.definelabel DoMoveRecoverHpTeamMaxHpCap, 0x02329CA4
.definelabel DoMoveEruptionMaxHpCap, 0x0232BE98
.definelabel DoMoveDamageHpDependentMaxHpCap, 0x0232E970
.definelabel DoMoveTag0x1A7MaxHpCap, 0x0232F248
.definelabel DisplayUiMaxHpCap, 0x02336B04

.definelabel DisplayUiBarX1, 0x02336918
.definelabel DisplayUiBarWidth1, 0x02336958
.definelabel DisplayUiBarX2, 0x02336970
.definelabel DisplayUiBarWidth2, 0x02336984
.definelabel DisplayUiBarWidth3, 0x02336988
.definelabel DisplayUiBarWidth4, 0x0233698C
.definelabel DisplayUiBarX3, 0x02336990
.definelabel DisplayUiBarX4, 0x02336A08
.definelabel DisplayUiBarX5, 0x02336A10
.endif
