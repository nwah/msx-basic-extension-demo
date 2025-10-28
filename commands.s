CHPUT   equ 0x00A2
PROCNM  equ 0xFD89

        extern _hi_from_c

        public call_handler
        public _puts

command_list:
       	defb "HI",0
        defw _hi
        defb "BYE",0
        defw _bye
        defb "HIC",0
        defw _hi_from_c
        defb 0

call_handler:
	    push hl
		ld  hl,command_list
_check_command:
		ld	de,PROCNM
_loop:	ld	a,(de)
		cp	(hl)
		jr	nz,_tonextcmd	; not equal
		inc	de
		inc	hl
		and	a
		jr	nz,_loop	; no end of instruction name, go checking
		ld	e,(hl)
		inc	hl
		ld	d,(hl)
		pop	hl		; routine address
		call _callde		; call routine
		and	a
		ret

_tonextcmd:
		ld	c,0ffh
		xor	a
		cpir			; skip to end of instruction name
		inc	hl
		inc	hl		; skip address
		cp	(hl)
		jr	nz, _check_command	; not end of table, go checking
		pop	hl
		scf
		ret

_callde:
		push de
		ret

_hi:
    	push hl
        ld  hl, hi_msg
        call _puts
        pop hl
        ret

hi_msg: db "Yo!",0

_bye:
		push hl
        ld  hl, bye_msg
        call _puts
        pop hl
        ret

bye_msg: db "Later!",0

_puts:
		ld  a, (hl)
        cp  0
        ret z
        call CHPUT
        inc hl
        jr  _puts
