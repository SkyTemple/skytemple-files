.orga 0x1C00
.area 0x30
	; 0x023A8C80: ModifyHpStatCapStub (loads MaxHpCap into r3)
	ldr r3, [pc, #0x20]
	bx lr
	; 0x023A8C88: LoadMaxHpCapR0Stub (loads MaxHpCap into r0)
	ldr r0, [pc, #0x18]
	bx lr
	; 0x023A8C90: ClampR5ToMaxHpCapStub (clamps r5 <= MaxHpCap without clobbering other regs)
	push {r0}
	ldr r0, [pc, #0xC]
	cmp r5, r0
	movgt r5, r0
	pop {r0}
	bx lr
	; 0x023A8CA8: shared MaxHpCap constant
	.word MaxHpCap
.endarea
