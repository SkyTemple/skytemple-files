.relativeinclude on
.nds
.arm

.ifndef UNCAP_HP_OFFSETS
.definelabel UNCAP_HP_OFFSETS, 1

; arm9
.definelabel ModifyHpStatCapStub, 0x023A8C80
.definelabel ModifyHpStatCap, 0x02054FD4
.definelabel CopyMonsterToStreamMaxHpBits, 0x020593AC
.definelabel CopyMonsterFromStreamMaxHpBits, 0x020594D4
.definelabel SaveActiveTeamSlotCurHpBits, 0x020596AC
.definelabel SaveActiveTeamSlotMaxHpBits, 0x020596BC
.definelabel LoadActiveTeamSlotCurHpBits, 0x02059978
.definelabel LoadActiveTeamSlotMaxHpBits, 0x02059988
.definelabel CreateMonsterSummaryFromTeamMemberMaxHpCap, 0x0205B004
.definelabel ReadHelperMonsterFromSaveMaxHpBits, 0x0205BE78
.definelabel WriteHelperMonsterForSaveMaxHpBits, 0x0205C07C

; overlay29
.definelabel UpdateStatusIconFlagsMaxHpCap, 0x022E3DD0
.definelabel UpdateTopScreenTeamStatusMaxHpCap, 0x022E8E54
.definelabel CreateMonsterSummaryFromEntityMaxHpCap, 0x022F8FF0
.definelabel TryActivateNewFloorHpRestorationMaxHpCap, 0x022FAD48
.definelabel HasLowHealthMaxHpCap, 0x022FB674
.definelabel SetHpRegenCap1, 0x022FB838
.definelabel SetHpRegenCap2, 0x022FB91C
.definelabel SpawnMonsterMaxHpCap, 0x022FD310
.definelabel MonsterHasQuarterHpMaxHpCap, 0x02300814
.definelabel ShouldMonsterRunAwayMaxHpCap, 0x023016A4
.definelabel DisplayRunAwayIfTriggeredMaxHpCap, 0x02301758
.definelabel EnemyEvolutionMaxHpCap, 0x02302A30
.definelabel LevelUpItemEffectMaxHpCap, 0x02302BFC
.definelabel LevelUpMaxHpCap, 0x02303274
.definelabel LevelDownMaxHpCap, 0x023034C8
.definelabel TickStatusAndHealthRegenMaxHpCap, 0x02311814
.definelabel TryRestoreHpMaxHpCap, 0x023152E0
.definelabel TryIncreaseHpMaxHpCap, 0x023155F4
.definelabel ApplyAquaRingHealingMaxHpCap, 0x02318454
.definelabel GetAiUseItemProbabilityMaxHpCap, 0x0231E8EC
.definelabel DoMovePainSplitMaxHpCap, 0x02326400
.definelabel DoMoveReversalMaxHpCap, 0x02327644
.definelabel DoMoveWaterSpoutMaxHpCap, 0x02327E8C
.definelabel DoMoveRecoverHpMaxHpCap, 0x02328070
.definelabel DoMoveRecoverHpTeamMaxHpCap, 0x02329238
.definelabel DoMoveEruptionMaxHpCap, 0x0232B42C
.definelabel DoMoveDamageHpDependentMaxHpCap, 0x0232DF30
.definelabel DoMoveTag0x1A7MaxHpCap, 0x0232E808
.definelabel DisplayUiMaxHpCap, 0x02335F34

.definelabel DisplayUiBarX1, 0x02335D48
.definelabel DisplayUiBarWidth1, 0x02335D88
.definelabel DisplayUiBarX2, 0x02335DA0
.definelabel DisplayUiBarWidth2, 0x02335DB4
.definelabel DisplayUiBarWidth3, 0x02335DB8
.definelabel DisplayUiBarWidth4, 0x02335DBC
.definelabel DisplayUiBarX3, 0x02335DC0
.definelabel DisplayUiBarX4, 0x02335E38
.definelabel DisplayUiBarX5, 0x02335E40
.endif
