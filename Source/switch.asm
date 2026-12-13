; Quick Swap v1.0: bank $09 at $AA00.
; 72 latch: 0 idle, 1 pending vanilla SELECT, 2 locked, 3/4 release samples, 5 ready.
; Require three consecutive action-free gameplay polls before accepting another press.
; 73 init marker; 038B..0399 preference bytes (item+1, zero empty), 039A..039E seen flags.
; No persistent ROM/password changes except unused metatile pages and frame hook.
.org $AA00
entry:
 jsr $CC43
 lda $73
 cmp #$A7
 beq initialized
 lda #$00
 sta $72
 ldx #$13
clear:
 sta $038B,x
 dex
 bpl clear
 lda #$A7
 sta $73
initialized:
 lda $20
 and #$20
 bne select_held
 lda $72
 cmp #$01
 beq vanilla_select
 cmp #$02
 bcc idle
 lda $20
 and #$C0
 bne lock_action
 ; No SELECT: wait for a stable A/B release before returning to idle.
 jsr release_sample
 lda $72
 cmp #$05
 bcs idle
 jmp suppress
idle:
 lda #$00
 sta $72
 rts
vanilla_select:
 lda #$00
 sta $72
 lda #$20
 sta $20
 rts
select_held:
 lda $20
 and #$C0
 bne with_action
 lda $72
 cmp #$02
 bcs rearm
 lda #$01
 sta $72
 jmp suppress
rearm:
 jsr release_sample
 jmp suppress
with_action:
 lda $72
 cmp #$02
 bcc accept_action
 cmp #$05
 bcs accept_action
lock_action:
 lda #$02
 sta $72
 jmp suppress
accept_action:
 lda #$02
 sta $72
 lda $20
 and #$C0
 cmp #$C0
 beq suppress
 pha
 jsr can_switch
 pla
 bcc suppress
 cmp #$80
 beq forward
 lda $40
 bne previous
 lda #$05
previous:
 sec
 sbc #$01
 jmp change
forward:
 lda $40
 clc
 adc #$01
 cmp #$05
 bcc change
 lda #$00
change:
 pha
 jsr save_outgoing
 pla
 sta $40
 jsr restore_incoming
 lda $40
 asl a
 asl a
 tay
 ldx #$00
stats:
 lda $FFA7,y
 sta $5C,x
 iny
 inx
 cpx #$04
 bne stats
 lda $40
 clc
 adc #$38
 sta $2C
 ; Native palette loader from PLAYER_ID only, no map bank access.
 jsr $CA05
 ; Deselect equipment so a switch never activates a consumable.
 lda #$03
 sta $55
 jsr $C234
suppress:
 lda #$00
 sta $20
 rts
release_sample:
 lda $72
 cmp #$05
 bcs release_done
 inc $72
release_done:
 rts
can_switch:
 lda $40
 cmp #$05
 bcs unsafe
 lda $48
 cmp #$11
 bcs unsafe
 lda $EC
 ora $EB
 ora $46
 ora $0491
 bne unsafe
 ; Five potential projectile slots including Pochi's fourth/fifth shots.
 lda $04B1
 ora $04C1
 ora $04D1
 ora $04E1
 ora $04F1
 bne unsafe
 ; Grounded-only, no ladder or mid-air switch.
 lda $22
 ora $50
 bne unsafe
 sec
 rts
unsafe:
 clc
 rts
; X = character*3.
index:
 lda $40
 asl a
 clc
 adc $40
 tax
 rts
save_outgoing:
 ldy $40
 lda #$01
 sta $039A,y
 jsr index
 stx $09
 lda #$00
 sta $08
save_loop:
 ldy $08
 lda $0051,y
 cmp #$10
 bcs save_empty
 tax
 inc $60,x
 clc
 adc #$01
 jmp save_pref
save_empty:
 lda #$00
save_pref:
 ldx $09
 sta $038B,x
 lda #$FF
 ldy $08
 sta $0051,y
 inc $09
 inc $08
 lda $08
 cmp #$03
 bcc save_loop
 rts
restore_incoming:
 ldx $40
 lda $039A,x
 beq first_load
 jsr index
 stx $09
 lda #$00
 sta $08
restore_loop:
 ldx $09
 lda $038B,x
 beq restore_next
 sec
 sbc #$01
 jsr equip_if_legal
restore_next:
 inc $09
 inc $08
 lda $08
 cmp #$03
 bcc restore_loop
 rts
first_load:
 ; First use: choose at most three distinct owned items, original permission table enforced.
 ; Deterministic priority: progression tools, then mobility/defense, then consumables.
 lda #$00
 sta $08
 sta $09
priority_loop:
 ldx $09
 lda priority,x
 jsr equip_if_legal
 bcc priority_next
 inc $08
 lda $08
 cmp #$03
 beq first_done
priority_next:
 inc $09
 lda $09
 cmp #$10
 bcc priority_loop
first_done:
 rts
equip_if_legal:
 cmp #$10
 bcs equip_fail
 tax
 lda $60,x
 beq equip_fail
 txa
 pha
 jsr $D017
 pla
 bcc equip_fail
 tax
 dec $60,x
 ldy $08
 sta $0051,y
 sec
 rts
equip_fail:
 clc
 rts
priority:
 .byte $0F,$0E,$03,$02,$00,$04,$06,$07,$01,$05,$08,$09,$0A,$0B,$0C,$0D

; Preserve guardian order when a crown is equipped (native portrait logic also counts both).
; Replace LDX $6E / DEX at D627 with JSR here. Return X = total crowns - 1.
crown_boss_index:
 ldx $6e
 ldy #$02
 lda #$0e
crown_loop:
 cmp $0051,y
 bne crown_next
 inx
crown_next:
 dey
 bpl crown_loop
 dex
 rts
