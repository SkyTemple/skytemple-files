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
.definelabel HpMeterIconNegOne1, 0x02044E0C
.definelabel HpMeterIconNegOne2, 0x02044E1C
.definelabel HpMeterIconMaxHpCap, 0x020451A4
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
.definelabel AiMovementMaxHpCap, 0x020B662C

; overlay10
.definelabel RestHpRestoration, 0x022C45A0
.definelabel HealingWishHpRestoration, 0x022C46F4

; overlay11
.definelabel GroundTopScreenTeamStatusMaxHpCap, 0x022DC6BC

; overlay16
.definelabel EvolutionMaxHpCap1, 0x0238B118
.definelabel EvolutionMaxHpCap2, 0x0238C118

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

.definelabel UpdateDungeonDisplayMaxHpCap, 0x022E342C
.definelabel ApplyStealthRockTrapEffectMaxHpCap, 0x022EEEDC
.definelabel UseThrowableItemMaxHpCap, 0x022F5DAC
.definelabel InitTeamMemberMaxHpCap, 0x022FD9D0
.definelabel CalcTypeBasedDamageEffectsMaxHpCap1, 0x0230B7B8
.definelabel CalcTypeBasedDamageEffectsMaxHpCap2, 0x0230BBA8
.definelabel EndOfTurnMaxHpCap, 0x02310AB4
.definelabel MoveHitCheckMaxHpCap, 0x02324020
.definelabel DoMoveDamageWithRecoilMaxHpCap, 0x02328008
.definelabel DoMoveDoubleEdgeMaxHpCap, 0x023289F4
.definelabel DoMovePresentMaxHpCap, 0x0232B364
.definelabel DoMoveStruggleMaxHpCap, 0x0232C278
.definelabel DoMoveBrineMaxHpCap, 0x0232D734
.definelabel DoMoveFlareBlitzMaxHpCap, 0x0232E24C
.definelabel DoMoveHeadSmashMaxHpCap, 0x0232E55C

.definelabel RunDungeonRestoreHpMaxHpCap, 0x022E04FC
.definelabel InitOtherMonsterDataMaxHpCap, 0x022FBE84
.definelabel ApplyDamageReviveMaxHpCap1, 0x02309E40
.definelabel ApplyDamageReviveMaxHpCap2, 0x0230A108
.definelabel ApplyDamageReviveMaxHpCap3, 0x0230A360
.definelabel OpenMenuRestoreHpMaxHpCap, 0x0234EE30
.definelabel SetDungeonReturnStatusMaxHpCap, 0x022ECF40
.definelabel TryRestoreHpClamp, 0x02315294

; overlay31
.definelabel DrawDungeonMenuStatusWindowMaxHpCap, 0x02382AB4
.definelabel TeamMenuListMaxHpCap, 0x0238808C
.definelabel TeamMenuDetailMaxHpCap, 0x0238841C
.definelabel RestMenuUnequipMaxHpCap, 0x02388C00
.endif
