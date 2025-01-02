! Name of package being compiled: Diamond
! 
! Symbols from runtime.s
	.import	_putString
	.import	_heapInitialize
	.import	_heapAlloc
	.import	_heapFree
	.import	_IsKindOf
	.import	_RestoreCatchStack
	.import	_PerformThrow
	.import	_runtimeErrorOverflow
	.import	_runtimeErrorZeroDivide
	.import	_runtimeErrorNullPointer
	.import	_runtimeErrorUninitializedObject
	.import	_runtimeErrorWrongObject
	.import	_runtimeErrorWrongObject2
	.import	_runtimeErrorWrongObject3
	.import	_runtimeErrorBadObjectSize
	.import	_runtimeErrorDifferentArraySizes
	.import	_runtimeErrorWrongArraySize
	.import	_runtimeErrorUninitializedArray
	.import	_runtimeErrorBadArrayIndex
	.import	_runtimeErrorNullPointerDuringCall
	.import	_runtimeErrorArrayCountNotPositive
	.import	_runtimeErrorRestoreCatchStackError
	.text
! ErrorDecls
	.import	_Error_P_System_UncaughtThrowError
	.align
! Functions imported from other packages
	.import	print
	.import	printInt
	.import	printHex
	.import	printChar
	.import	printBool
	.import	printDouble
	.import	_P_System_nl
	.import	RuntimeExit
	.import	getCatchStack
	.import	MemoryZero
	.import	MemoryCopy
	.import	getChar
	.import	_P_System_KPLMemoryInitialize
	.import	_P_System_KPLMemoryAlloc
	.import	_P_System_KPLMemoryFree
	.import	_P_System_KPLUncaughtThrow
	.import	_P_System_KPLIsKindOf
	.import	_P_System_KPLSystemError
	.import	_P_System_InputInt
! Externally visible functions in this package
	.export	_mainEntry
	.export	main
! The following class and its methods are from other packages
	.import	_P_System_Object
! The following interfaces are from other packages
! The following interfaces are from this package
! Globals imported from other packages
! Global variables in this package
	.data
	.align
! String constants
_StringConst_1:
	.word	38			! length
	.ascii	"bad input. must be odd and more than 0"
	.align
	.text
! 
! =====  MAIN ENTRY POINT  =====
! 
_mainEntry:
	set	_packageName,r2		! Get CheckVersion started
	set	0x513e0b29,r3		! .  hashVal = 1363020585
	call	_CheckVersion_P_Diamond_	! .
	cmp	r1,0			! .
	be	_Label_6		! .
	ret				! .
_Label_6:				! .
	call	_heapInitialize
	jmp	main
! 
! Source Filename and Package Name
! 
_sourceFileName:
	.ascii	"Diamond.c\0"
_packageName:
	.ascii	"Diamond\0"
	.align
!
! CheckVersion
!
!     This routine is passed:
!       r2 = ptr to the name of the 'using' package
!       r3 = the expected hashVal for 'used' package (myPackage)
!     It prints an error message if the expected hashVal is not correct
!     It then checks all the packages that 'myPackage' uses.
!
!     This routine returns:
!       r1:  0=No problems, 1=Problems
!
!     Registers modified: r1-r4
!
_CheckVersion_P_Diamond_:
	.export	_CheckVersion_P_Diamond_
	set	0x513e0b29,r4		! myHashVal = 1363020585
	cmp	r3,r4
	be	_Label_7
	set	_CVMess1,r1
	call	_putString
	mov	r2,r1			! print using package
	call	_putString
	set	_CVMess2,r1
	call	_putString
	set	_packageName,r1		! print myPackage
	call	_putString
	set	_CVMess3,r1
	call	_putString
	set	_packageName,r1		! print myPackage
	call	_putString
	set	_CVMess4,r1
	call	_putString
	mov	r2,r1			! print using package
	call	_putString
	set	_CVMess5,r1
	call	_putString
	set	_packageName,r1		! print myPackage
	call	_putString
	set	_CVMess6,r1
	call	_putString
	mov	1,r1
	ret	
_Label_7:
	mov	0,r1
! Make sure _P_System_ has hash value 0x2824df02 (decimal 673505026)
	set	_packageName,r2
	set	0x2824df02,r3
	call	_CheckVersion_P_System_
	.import	_CheckVersion_P_System_
	cmp	r1,0
	bne	_Label_8
_Label_8:
	ret
_CVMess1:	.ascii	"\nVERSION CONSISTENCY ERROR: Package '\0"
_CVMess2:	.ascii	"' uses package '\0"
_CVMess3:	.ascii	"'.  Whenever a header file is modified, all packages that use that package (directly or indirectly) must be recompiled.  The header file for '\0"
_CVMess4:	.ascii	"' has been changed since '\0"
_CVMess5:	.ascii	"' was compiled last.  Please recompile all packages that depend on '\0"
_CVMess6:	.ascii	"'.\n\n\0"
	.align
! 
! ===============  FUNCTION repeat  ===============
! 
_function_5_repeat:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_5_repeat,r1
	push	r1
	mov	1,r1
_Label_57:
	push	r0
	sub	r1,1,r1
	bne	_Label_57
	mov	3,r13		! source line 3
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	4,r13		! source line 4
	mov	"\0\0AS",r10
!   a = a		(4 bytes)
	load	[r14+12],r1
	store	r1,[r14+12]
! WHILE STATEMENT...
	mov	4,r13		! source line 4
	mov	"\0\0WH",r10
_Label_9:
!   if a <= 0 then goto _Label_11		(int)
	load	[r14+12],r1
	mov	0,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	ble	_Label_11
!	jmp	_Label_10
_Label_10:
	mov	4,r13		! source line 4
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=c  sizeInBytes=1
	loadb	[r14+8],r1
	storeb	r1,[r15+0]
!   Call the function
	mov	5,r13		! source line 5
	mov	"\0\0CE",r10
	call	printChar
! ASSIGNMENT STATEMENT...
	mov	4,r13		! source line 4
	mov	"\0\0AS",r10
!   a = a - 1		(int)
	load	[r14+12],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+12]
! END WHILE...
	jmp	_Label_9
_Label_11:
! RETURN STATEMENT...
	mov	4,r13		! source line 4
	mov	"\0\0RE",r10
	add	r15,8,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_5_repeat:
	.word	_sourceFileName
	.word	_Label_12
	.word	8		! total size of parameters
	.word	4		! frame size = 4
	.word	_Label_13
	.word	8
	.word	1
	.word	_Label_14
	.word	12
	.word	4
	.word	0
_Label_12:
	.ascii	"repeat\0"
	.align
_Label_13:
	.byte	'C'
	.ascii	"c\0"
	.align
_Label_14:
	.byte	'I'
	.ascii	"a\0"
	.align
! 
! ===============  FUNCTION drawUpTri  ===============
! 
_function_4_drawUpTri:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_4_drawUpTri,r1
	push	r1
	mov	7,r1
_Label_58:
	push	r0
	sub	r1,1,r1
	bne	_Label_58
	mov	9,r13		! source line 9
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	11,r13		! source line 11
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-28]
! WHILE STATEMENT...
	mov	11,r13		! source line 11
	mov	"\0\0WH",r10
_Label_15:
!   if i >= n then goto _Label_17		(int)
	load	[r14+-28],r1
	load	[r14+8],r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_17
!	jmp	_Label_16
_Label_16:
	mov	11,r13		! source line 11
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   _temp_19 = n - 1		(int)
	load	[r14+8],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-20]
!   _temp_18 = _temp_19 - i		(int)
	load	[r14+-20],r1
	load	[r14+-28],r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-24]
!   Prepare Argument: offset=8  value=32  sizeInBytes=1
	mov	32,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=_temp_18  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Call the function
	mov	12,r13		! source line 12
	mov	"\0\0CA",r10
	call	_function_5_repeat
! CALL STATEMENT...
!   _temp_21 = i * 2		(int)
	load	[r14+-28],r1
	mov	2,r2
	mul	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-12]
!   _temp_20 = _temp_21 + 1		(int)
	load	[r14+-12],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-16]
!   Prepare Argument: offset=8  value=42  sizeInBytes=1
	mov	42,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=_temp_20  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+4]
!   Call the function
	mov	13,r13		! source line 13
	mov	"\0\0CA",r10
	call	_function_5_repeat
! CALL STATEMENT...
!   Call the function
	mov	14,r13		! source line 14
	mov	"\0\0CA",r10
	call	_P_System_nl
! ASSIGNMENT STATEMENT...
	mov	11,r13		! source line 11
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-28],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-28]
! END WHILE...
	jmp	_Label_15
_Label_17:
! RETURN STATEMENT...
	mov	11,r13		! source line 11
	mov	"\0\0RE",r10
	add	r15,32,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_4_drawUpTri:
	.word	_sourceFileName
	.word	_Label_22
	.word	4		! total size of parameters
	.word	28		! frame size = 28
	.word	_Label_23
	.word	8
	.word	4
	.word	_Label_24
	.word	-12
	.word	4
	.word	_Label_25
	.word	-16
	.word	4
	.word	_Label_26
	.word	-20
	.word	4
	.word	_Label_27
	.word	-24
	.word	4
	.word	_Label_28
	.word	-28
	.word	4
	.word	0
_Label_22:
	.ascii	"drawUpTri\0"
	.align
_Label_23:
	.byte	'I'
	.ascii	"n\0"
	.align
_Label_24:
	.byte	'?'
	.ascii	"_temp_21\0"
	.align
_Label_25:
	.byte	'?'
	.ascii	"_temp_20\0"
	.align
_Label_26:
	.byte	'?'
	.ascii	"_temp_19\0"
	.align
_Label_27:
	.byte	'?'
	.ascii	"_temp_18\0"
	.align
_Label_28:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION drawDownTri  ===============
! 
_function_3_drawDownTri:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_3_drawDownTri,r1
	push	r1
	mov	7,r1
_Label_59:
	push	r0
	sub	r1,1,r1
	bne	_Label_59
	mov	18,r13		! source line 18
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-28]
! WHILE STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0WH",r10
_Label_29:
!   if i >= n then goto _Label_31		(int)
	load	[r14+-28],r1
	load	[r14+8],r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_31
!	jmp	_Label_30
_Label_30:
	mov	20,r13		! source line 20
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   _temp_32 = i + 1		(int)
	load	[r14+-28],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-24]
!   Prepare Argument: offset=8  value=32  sizeInBytes=1
	mov	32,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=_temp_32  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Call the function
	mov	21,r13		! source line 21
	mov	"\0\0CA",r10
	call	_function_5_repeat
! CALL STATEMENT...
!   _temp_35 = n - i		(int)
	load	[r14+8],r1
	load	[r14+-28],r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-12]
!   _temp_34 = _temp_35 * 2		(int)
	load	[r14+-12],r1
	mov	2,r2
	mul	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-16]
!   _temp_33 = _temp_34 - 1		(int)
	load	[r14+-16],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-20]
!   Prepare Argument: offset=8  value=42  sizeInBytes=1
	mov	42,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=_temp_33  sizeInBytes=4
	load	[r14+-20],r1
	store	r1,[r15+4]
!   Call the function
	mov	22,r13		! source line 22
	mov	"\0\0CA",r10
	call	_function_5_repeat
! CALL STATEMENT...
!   Call the function
	mov	23,r13		! source line 23
	mov	"\0\0CA",r10
	call	_P_System_nl
! ASSIGNMENT STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-28],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-28]
! END WHILE...
	jmp	_Label_29
_Label_31:
! RETURN STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0RE",r10
	add	r15,32,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_3_drawDownTri:
	.word	_sourceFileName
	.word	_Label_36
	.word	4		! total size of parameters
	.word	28		! frame size = 28
	.word	_Label_37
	.word	8
	.word	4
	.word	_Label_38
	.word	-12
	.word	4
	.word	_Label_39
	.word	-16
	.word	4
	.word	_Label_40
	.word	-20
	.word	4
	.word	_Label_41
	.word	-24
	.word	4
	.word	_Label_42
	.word	-28
	.word	4
	.word	0
_Label_36:
	.ascii	"drawDownTri\0"
	.align
_Label_37:
	.byte	'I'
	.ascii	"n\0"
	.align
_Label_38:
	.byte	'?'
	.ascii	"_temp_35\0"
	.align
_Label_39:
	.byte	'?'
	.ascii	"_temp_34\0"
	.align
_Label_40:
	.byte	'?'
	.ascii	"_temp_33\0"
	.align
_Label_41:
	.byte	'?'
	.ascii	"_temp_32\0"
	.align
_Label_42:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION drawTri  ===============
! 
_function_2_drawTri:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_2_drawTri,r1
	push	r1
	mov	3,r1
_Label_60:
	push	r0
	sub	r1,1,r1
	bne	_Label_60
	mov	27,r13		! source line 27
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! c
!   c = n div 2		(int)
	load	[r14+8],r1
	mov	2,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	div	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-16]
! CALL STATEMENT...
!   _temp_43 = c + 1		(int)
	load	[r14+-16],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-12]
!   Prepare Argument: offset=8  value=_temp_43  sizeInBytes=4
	load	[r14+-12],r1
	store	r1,[r15+0]
!   Call the function
	mov	29,r13		! source line 29
	mov	"\0\0CA",r10
	call	_function_4_drawUpTri
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=c  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+0]
!   Call the function
	mov	30,r13		! source line 30
	mov	"\0\0CA",r10
	call	_function_3_drawDownTri
! RETURN STATEMENT...
	mov	30,r13		! source line 30
	mov	"\0\0RE",r10
	add	r15,16,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_2_drawTri:
	.word	_sourceFileName
	.word	_Label_44
	.word	4		! total size of parameters
	.word	12		! frame size = 12
	.word	_Label_45
	.word	8
	.word	4
	.word	_Label_46
	.word	-12
	.word	4
	.word	_Label_47
	.word	-16
	.word	4
	.word	0
_Label_44:
	.ascii	"drawTri\0"
	.align
_Label_45:
	.byte	'I'
	.ascii	"n\0"
	.align
_Label_46:
	.byte	'?'
	.ascii	"_temp_43\0"
	.align
_Label_47:
	.byte	'I'
	.ascii	"c\0"
	.align
! 
! ===============  FUNCTION main  ===============
! 
main:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor_main,r1
	push	r1
	mov	4,r1
_Label_61:
	push	r0
	sub	r1,1,r1
	bne	_Label_61
	mov	33,r13		! source line 33
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	36,r13		! source line 36
	mov	"\0\0AS",r10
!   Call the function
	mov	36,r13		! source line 36
	mov	"\0\0CA",r10
	call	_P_System_InputInt
!   Retrieve Result: targetName=n  sizeInBytes=4
	load	[r15],r1
	store	r1,[r14+-20]
! IF STATEMENT...
	mov	37,r13		! source line 37
	mov	"\0\0IF",r10
!   _temp_51 = n rem 2		(int)
	load	[r14+-20],r1
	mov	2,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	rem	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-16]
!   if _temp_51 == 1 then goto _Label_50		(int)
	load	[r14+-16],r1
	mov	1,r2
	cmp	r1,r2
	be	_Label_50
	jmp	_Label_48
_Label_50:
!   if n >= 1 then goto _Label_49		(int)
	load	[r14+-20],r1
	mov	1,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_49
!	jmp	_Label_48
_Label_48:
! THEN...
	mov	38,r13		! source line 38
	mov	"\0\0TN",r10
! CALL STATEMENT...
!   _temp_52 = _StringConst_1
	set	_StringConst_1,r1
	store	r1,[r14+-12]
!   Prepare Argument: offset=8  value=_temp_52  sizeInBytes=4
	load	[r14+-12],r1
	store	r1,[r15+0]
!   Call the function
	mov	38,r13		! source line 38
	mov	"\0\0CE",r10
	call	print
! CALL STATEMENT...
!   Call the function
	mov	39,r13		! source line 39
	mov	"\0\0CE",r10
	call	RuntimeExit
! RETURN STATEMENT...
	mov	40,r13		! source line 40
	mov	"\0\0RE",r10
	add	r15,20,r15
	pop	r13
	pop	r14
	ret
! END IF...
_Label_49:
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=n  sizeInBytes=4
	load	[r14+-20],r1
	store	r1,[r15+0]
!   Call the function
	mov	42,r13		! source line 42
	mov	"\0\0CA",r10
	call	_function_2_drawTri
! RETURN STATEMENT...
	mov	42,r13		! source line 42
	mov	"\0\0RE",r10
	add	r15,20,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor_main:
	.word	_sourceFileName
	.word	_Label_53
	.word	0		! total size of parameters
	.word	16		! frame size = 16
	.word	_Label_54
	.word	-12
	.word	4
	.word	_Label_55
	.word	-16
	.word	4
	.word	_Label_56
	.word	-20
	.word	4
	.word	0
_Label_53:
	.ascii	"main\0"
	.align
_Label_54:
	.byte	'?'
	.ascii	"_temp_52\0"
	.align
_Label_55:
	.byte	'?'
	.ascii	"_temp_51\0"
	.align
_Label_56:
	.byte	'I'
	.ascii	"n\0"
	.align
