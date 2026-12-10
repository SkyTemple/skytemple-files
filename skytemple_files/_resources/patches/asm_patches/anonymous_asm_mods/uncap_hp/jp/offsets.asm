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
.definelabel HpMeterIconNegOne1, 0x0204516C
.definelabel HpMeterIconNegOne2, 0x0204517C
.definelabel HpMeterIconMaxHpCap, 0x02045504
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
.definelabel AiMovementMaxHpCap, 0x020B7EF4

; overlay10
.definelabel RestHpRestoration, 0x022C5C88
.definelabel HealingWishHpRestoration, 0x022C5DDC

; overlay11
.definelabel GroundTopScreenTeamStatusMaxHpCap, 0x022DDD5C

; overlay16
.definelabel EvolutionMaxHpCap1, 0x0238C688
.definelabel EvolutionMaxHpCap2, 0x0238D698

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

.definelabel UpdateDungeonDisplayMaxHpCap, 0x022E4A9C
.definelabel ApplyStealthRockTrapEffectMaxHpCap, 0x022F0534
.definelabel UseThrowableItemMaxHpCap, 0x022F7394
.definelabel InitTeamMemberMaxHpCap, 0x022FEDC0
.definelabel CalcTypeBasedDamageEffectsMaxHpCap1, 0x0230CD18
.definelabel CalcTypeBasedDamageEffectsMaxHpCap2, 0x0230D0FC
.definelabel EndOfTurnMaxHpCap, 0x02311FDC
.definelabel MoveHitCheckMaxHpCap, 0x023254B0
.definelabel DoMoveDamageWithRecoilMaxHpCap, 0x02329490
.definelabel DoMoveDoubleEdgeMaxHpCap, 0x02329E74
.definelabel DoMovePresentMaxHpCap, 0x0232C7C4
.definelabel DoMoveStruggleMaxHpCap, 0x0232D6C4
.definelabel DoMoveBrineMaxHpCap, 0x0232EB78
.definelabel DoMoveFlareBlitzMaxHpCap, 0x0232F64C
.definelabel DoMoveHeadSmashMaxHpCap, 0x0232F95C

.definelabel RunDungeonRestoreHpMaxHpCap, 0x022E1B94
.definelabel InitOtherMonsterDataMaxHpCap, 0x022FD274
.definelabel ApplyDamageReviveMaxHpCap1, 0x0230B3D8
.definelabel ApplyDamageReviveMaxHpCap2, 0x0230B6A0
.definelabel ApplyDamageReviveMaxHpCap3, 0x0230B8F0
.definelabel OpenMenuRestoreHpMaxHpCap, 0x023500B4
.definelabel SetDungeonReturnStatusMaxHpCap, 0x022EE5A4
.definelabel TryRestoreHpClamp, 0x0231676C

; overlay31
.definelabel DrawDungeonMenuStatusWindowMaxHpCap, 0x02383D34
.definelabel TeamMenuListMaxHpCap, 0x023892EC
.definelabel TeamMenuDetailMaxHpCap, 0x0238967C
.definelabel RestMenuUnequipMaxHpCap, 0x02389E74
.endif
