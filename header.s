	extern	call_handler

	ORG	0x4000
	DB	"AB"		    ; cartridge ID
	DW	0	    	    ; pointer to INIT
	DW	call_handler    ; pointer to STATEMENT
	DW	0		        ; pointer to DEVICE
	DW	0	        	; pointer to TEXT
	DW	0		        ; pointer to DEVICE
	DW	0	        	; pointer to TEXT
