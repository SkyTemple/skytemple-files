.relativeinclude on
.nds
.arm

.ifndef UNCAP_HP_OFFSETS
.definelabel UNCAP_HP_OFFSETS, 1

; overlay36 stubs
.definelabel ModifyHpStatCapStub, 0x023A8C80
.definelabel LoadMaxHpCapR0Stub, 0x023A8C88
.definelabel ClampR5ToMaxHpCapStub, 0x023A8C90

; arm9
.definelabel HpMeterIconNegOne1, 0x02045128
.definelabel HpMeterIconNegOne2, 0x02045138
.definelabel HpMeterIconMaxHpCap, 0x020454C0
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
.definelabel AiMovementMaxHpCap, 0x020B6F6C

; overlay10
.definelabel RestHpRestoration, 0x022C4EF8
.definelabel HealingWishHpRestoration, 0x022C504C

; overlay11
.definelabel GroundTopScreenTeamStatusMaxHpCap, 0x022DCFFC

; overlay16
.definelabel EvolutionMaxHpCap1, 0x0238BC58
.definelabel EvolutionMaxHpCap2, 0x0238CC58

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

.definelabel UpdateDungeonDisplayMaxHpCap, 0x022E3DDC
.definelabel ApplyStealthRockTrapEffectMaxHpCap, 0x022EF890
.definelabel UseThrowableItemMaxHpCap, 0x022F6768
.definelabel InitTeamMemberMaxHpCap, 0x022FE3CC
.definelabel CalcTypeBasedDamageEffectsMaxHpCap1, 0x0230C22C
.definelabel CalcTypeBasedDamageEffectsMaxHpCap2, 0x0230C61C
.definelabel EndOfTurnMaxHpCap, 0x02311514
.definelabel MoveHitCheckMaxHpCap, 0x02324A88
.definelabel DoMoveDamageWithRecoilMaxHpCap, 0x02328A74
.definelabel DoMoveDoubleEdgeMaxHpCap, 0x02329460
.definelabel DoMovePresentMaxHpCap, 0x0232BDD0
.definelabel DoMoveStruggleMaxHpCap, 0x0232CCE8
.definelabel DoMoveBrineMaxHpCap, 0x0232E1A4
.definelabel DoMoveFlareBlitzMaxHpCap, 0x0232EC8C
.definelabel DoMoveHeadSmashMaxHpCap, 0x0232EF9C

.definelabel RunDungeonRestoreHpMaxHpCap, 0x022E0E3C
.definelabel InitOtherMonsterDataMaxHpCap, 0x022FC880
.definelabel ApplyDamageReviveMaxHpCap1, 0x0230A860
.definelabel ApplyDamageReviveMaxHpCap2, 0x0230AB24
.definelabel ApplyDamageReviveMaxHpCap3, 0x0230AD90
.definelabel OpenMenuRestoreHpMaxHpCap, 0x0234FA3C
.definelabel SetDungeonReturnStatusMaxHpCap, 0x022ED8F0
.definelabel TryRestoreHpClamp, 0x02315CF4

; overlay31
.definelabel DrawDungeonMenuStatusWindowMaxHpCap, 0x023836B4
.definelabel TeamMenuListMaxHpCap, 0x02388CB0
.definelabel TeamMenuDetailMaxHpCap, 0x02389040
.definelabel RestMenuUnequipMaxHpCap, 0x02389824
.endif
