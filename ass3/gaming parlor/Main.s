! Name of package being compiled: Main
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
	.import	_P_System_MemoryEqual
	.import	_P_System_StrEqual
	.import	_P_System_StrCopy
	.import	_P_System_StrCmp
	.import	_P_System_Min
	.import	_P_System_Max
	.import	_P_System_printIntVar
	.import	_P_System_printHexVar
	.import	_P_System_printBoolVar
	.import	_P_System_printCharVar
	.import	_P_System_printPtr
	.import	_P_System_nl
	.import	Cleari
	.import	Seti
	.import	Wait
	.import	RuntimeExit
	.import	getCatchStack
	.import	MemoryZero
	.import	MemoryCopy
	.import	_P_System_KPLSystemInitialize
	.import	_P_System_KPLMemoryAlloc
	.import	_P_System_KPLMemoryFree
	.import	_P_System_KPLUncaughtThrow
	.import	_P_System_KPLIsKindOf
	.import	_P_System_KPLSystemError
	.import	_P_Thread_InitializeScheduler
	.import	_P_Thread_Run
	.import	_P_Thread_PrintReadyList
	.import	_P_Thread_ThreadStartMain
	.import	_P_Thread_ThreadFinish
	.import	_P_Thread_FatalError
	.import	_P_Thread_SetInterruptsTo
	.import	_P_Thread_TimerInterruptHandler
	.import	Switch
	.import	ThreadStartUp
! Externally visible functions in this package
	.export	_mainEntry
	.export	main
! The following class and its methods are from other packages
	.import	_P_System_Object
! The following class and its methods are from other packages
	.import	_P_List_List
! The following class and its methods are from other packages
	.import	_P_List_Listable
! The following class and its methods are from other packages
	.import	_P_Thread_Thread
! The following class and its methods are from other packages
	.import	_P_Synch_Semaphore
! The following class and its methods are from other packages
	.import	_P_Synch_Mutex
! The following class and its methods are from other packages
	.import	_P_Synch_Mutex2
! The following class and its methods are from other packages
	.import	_P_Synch_Condition
! The following class and its methods are from this package
	.export	_P_Main_ParlorMonitor
	.export	_Method_P_Main_ParlorMonitor_1
	.export	_Method_P_Main_ParlorMonitor_2
	.export	_Method_P_Main_ParlorMonitor_3
	.export	_Method_P_Main_ParlorMonitor_4
! The following interfaces are from other packages
! The following interfaces are from this package
! Globals imported from other packages
	.import	_P_Thread_readyList
	.import	_P_Thread_currentThread
	.import	_P_Thread_mainThread
	.import	_P_Thread_idleThread
	.import	_P_Thread_threadsToBeDestroyed
	.import	_P_Thread_currentInterruptStatus
! Global variables in this package
	.data
_Global_Game:
	.skip	64
	.align
! String constants
_StringConst_13:
	.word	57			! length
	.ascii	"------------------------------Number of dice now avail = "
	.align
_StringConst_12:
	.word	5			! length
	.ascii	" dice"
	.align
_StringConst_11:
	.word	5			! length
	.ascii	" got "
	.align
_StringConst_10:
	.word	10			! length
	.ascii	" returned "
	.align
_StringConst_9:
	.word	11			! length
	.ascii	" requested "
	.align
_StringConst_8:
	.word	1			! length
	.ascii	"H"
	.align
_StringConst_7:
	.word	1			! length
	.ascii	"G"
	.align
_StringConst_6:
	.word	1			! length
	.ascii	"F"
	.align
_StringConst_5:
	.word	1			! length
	.ascii	"E"
	.align
_StringConst_4:
	.word	1			! length
	.ascii	"D"
	.align
_StringConst_3:
	.word	1			! length
	.ascii	"C"
	.align
_StringConst_2:
	.word	1			! length
	.ascii	"B"
	.align
_StringConst_1:
	.word	1			! length
	.ascii	"A"
	.align
	.text
! 
! =====  MAIN ENTRY POINT  =====
! 
_mainEntry:
	set	_packageName,r2		! Get CheckVersion started
	set	0x15550162,r3		! .  hashVal = 357892450
	call	_CheckVersion_P_Main_	! .
	cmp	r1,0			! .
	be	_Label_16		! .
	ret				! .
_Label_16:				! .
	call	_heapInitialize
	jmp	main
! 
! Source Filename and Package Name
! 
_sourceFileName:
	.ascii	"Main.c\0"
_packageName:
	.ascii	"Main\0"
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
_CheckVersion_P_Main_:
	.export	_CheckVersion_P_Main_
	set	0x15550162,r4		! myHashVal = 357892450
	cmp	r3,r4
	be	_Label_17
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
_Label_17:
	mov	0,r1
! Make sure _P_System_ has hash value 0xfe42cccc (decimal -29176628)
	set	_packageName,r2
	set	0xfe42cccc,r3
	call	_CheckVersion_P_System_
	.import	_CheckVersion_P_System_
	cmp	r1,0
	bne	_Label_18
! Make sure _P_List_ has hash value 0xafebcabb (decimal -1343501637)
	set	_packageName,r2
	set	0xafebcabb,r3
	call	_CheckVersion_P_List_
	.import	_CheckVersion_P_List_
	cmp	r1,0
	bne	_Label_18
! Make sure _P_Thread_ has hash value 0xd98e6cc5 (decimal -644977467)
	set	_packageName,r2
	set	0xd98e6cc5,r3
	call	_CheckVersion_P_Thread_
	.import	_CheckVersion_P_Thread_
	cmp	r1,0
	bne	_Label_18
! Make sure _P_Synch_ has hash value 0x8e356f6d (decimal -1909100691)
	set	_packageName,r2
	set	0x8e356f6d,r3
	call	_CheckVersion_P_Synch_
	.import	_CheckVersion_P_Synch_
	cmp	r1,0
	bne	_Label_18
_Label_18:
	ret
_CVMess1:	.ascii	"\nVERSION CONSISTENCY ERROR: Package '\0"
_CVMess2:	.ascii	"' uses package '\0"
_CVMess3:	.ascii	"'.  Whenever a header file is modified, all packages that use that package (directly or indirectly) must be recompiled.  The header file for '\0"
_CVMess4:	.ascii	"' has been changed since '\0"
_CVMess5:	.ascii	"' was compiled last.  Please recompile all packages that depend on '\0"
_CVMess6:	.ascii	"'.\n\n\0"
	.align
! 
! ===============  FUNCTION groupJob  ===============
! 
_function_15_groupJob:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_15_groupJob,r1
	push	r1
	mov	5,r1
_Label_244:
	push	r0
	sub	r1,1,r1
	bne	_Label_244
	mov	74,r13		! source line 74
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! i
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-20]
! ASSIGNMENT STATEMENT...
	mov	76,r13		! source line 76
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-20]
! WHILE STATEMENT...
	mov	76,r13		! source line 76
	mov	"\0\0WH",r10
_Label_19:
!   if i >= 5 then goto _Label_21		(int)
	load	[r14+-20],r1
	mov	5,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_21
!	jmp	_Label_20
_Label_20:
	mov	76,r13		! source line 76
	mov	"\0\0WB",r10
! SEND STATEMENT...
	mov	77,r13		! source line 77
	mov	"\0\0SE",r10
!   _temp_22 = &_Global_Game
	set	_Global_Game,r1
	store	r1,[r14+-16]
!   Prepare Argument: offset=12  value=reqs  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+4]
!   Send message Request
	load	[r14+-16],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	78,r13		! source line 78
	mov	"\0\0SE",r10
!   if intIsZero (_P_Thread_currentThread) then goto _runtimeErrorNullPointer
	set	_P_Thread_currentThread,r1
	load	[r1],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Send message Yield
	set	_P_Thread_currentThread,r1
	load	[r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	79,r13		! source line 79
	mov	"\0\0SE",r10
!   _temp_23 = &_Global_Game
	set	_Global_Game,r1
	store	r1,[r14+-12]
!   Prepare Argument: offset=12  value=reqs  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+4]
!   Send message Return
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,16,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	76,r13		! source line 76
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-20],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-20]
! END WHILE...
	jmp	_Label_19
_Label_21:
! RETURN STATEMENT...
	mov	76,r13		! source line 76
	mov	"\0\0RE",r10
	add	r15,24,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_15_groupJob:
	.word	_sourceFileName
	.word	_Label_24
	.word	4		! total size of parameters
	.word	20		! frame size = 20
	.word	_Label_25
	.word	8
	.word	4
	.word	_Label_26
	.word	-12
	.word	4
	.word	_Label_27
	.word	-16
	.word	4
	.word	_Label_28
	.word	-20
	.word	4
	.word	0
_Label_24:
	.ascii	"groupJob\0"
	.align
_Label_25:
	.byte	'I'
	.ascii	"reqs\0"
	.align
_Label_26:
	.byte	'?'
	.ascii	"_temp_23\0"
	.align
_Label_27:
	.byte	'?'
	.ascii	"_temp_22\0"
	.align
_Label_28:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION gamingParlor  ===============
! 
_function_14_gamingParlor:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_14_gamingParlor,r1
	push	r1
	mov	8229,r1
_Label_245:
	push	r0
	sub	r1,1,r1
	bne	_Label_245
	mov	83,r13		! source line 83
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	85,r13		! source line 85
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: _Global_Game = zeros  (sizeInBytes=64)
	set	_Global_Game,r4
	mov	16,r3
_Label_246:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_246
!   _Global_Game = _P_Main_ParlorMonitor
	set	_P_Main_ParlorMonitor,r1
	set	_Global_Game,r2
	store	r1,[r2]
! SEND STATEMENT...
	mov	85,r13		! source line 85
	mov	"\0\0SE",r10
!   _temp_30 = &_Global_Game
	set	_Global_Game,r1
	store	r1,[r14+-172]
!   Prepare Argument: offset=12  value=8  sizeInBytes=4
	mov	8,r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-172],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	86,r13		! source line 86
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TA = zeros  (sizeInBytes=4092)
	add	r14,-4268,r4
	mov	1023,r3
_Label_247:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_247
!   TA = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-4268]
! SEND STATEMENT...
	mov	86,r13		! source line 86
	mov	"\0\0SE",r10
!   _temp_32 = _StringConst_1
	set	_StringConst_1,r1
	store	r1,[r14+-164]
!   _temp_33 = &TA
	add	r14,-4268,r1
	store	r1,[r14+-160]
!   Prepare Argument: offset=12  value=_temp_32  sizeInBytes=4
	load	[r14+-164],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-160],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	87,r13		! source line 87
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TB = zeros  (sizeInBytes=4092)
	add	r14,-8360,r4
	mov	1023,r3
_Label_248:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_248
!   TB = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-8360]
! SEND STATEMENT...
	mov	87,r13		! source line 87
	mov	"\0\0SE",r10
!   _temp_35 = _StringConst_2
	set	_StringConst_2,r1
	store	r1,[r14+-152]
!   _temp_36 = &TB
	add	r14,-8360,r1
	store	r1,[r14+-148]
!   Prepare Argument: offset=12  value=_temp_35  sizeInBytes=4
	load	[r14+-152],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-148],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	88,r13		! source line 88
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TC = zeros  (sizeInBytes=4092)
	add	r14,-12452,r4
	mov	1023,r3
_Label_249:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_249
!   TC = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-12452]
! SEND STATEMENT...
	mov	88,r13		! source line 88
	mov	"\0\0SE",r10
!   _temp_38 = _StringConst_3
	set	_StringConst_3,r1
	store	r1,[r14+-140]
!   _temp_39 = &TC
	add	r14,-12452,r1
	store	r1,[r14+-136]
!   Prepare Argument: offset=12  value=_temp_38  sizeInBytes=4
	load	[r14+-140],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-136],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	89,r13		! source line 89
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TD = zeros  (sizeInBytes=4092)
	add	r14,-16544,r4
	mov	1023,r3
_Label_250:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_250
!   TD = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-16544]
! SEND STATEMENT...
	mov	89,r13		! source line 89
	mov	"\0\0SE",r10
!   _temp_41 = _StringConst_4
	set	_StringConst_4,r1
	store	r1,[r14+-128]
!   _temp_42 = &TD
	add	r14,-16544,r1
	store	r1,[r14+-124]
!   Prepare Argument: offset=12  value=_temp_41  sizeInBytes=4
	load	[r14+-128],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-124],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	90,r13		! source line 90
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TE = zeros  (sizeInBytes=4092)
	add	r14,-20636,r4
	mov	1023,r3
_Label_251:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_251
!   TE = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-20636]
! SEND STATEMENT...
	mov	90,r13		! source line 90
	mov	"\0\0SE",r10
!   _temp_44 = _StringConst_5
	set	_StringConst_5,r1
	store	r1,[r14+-116]
!   _temp_45 = &TE
	add	r14,-20636,r1
	store	r1,[r14+-112]
!   Prepare Argument: offset=12  value=_temp_44  sizeInBytes=4
	load	[r14+-116],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-112],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	91,r13		! source line 91
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TF = zeros  (sizeInBytes=4092)
	add	r14,-24728,r4
	mov	1023,r3
_Label_252:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_252
!   TF = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-24728]
! SEND STATEMENT...
	mov	91,r13		! source line 91
	mov	"\0\0SE",r10
!   _temp_47 = _StringConst_6
	set	_StringConst_6,r1
	store	r1,[r14+-104]
!   _temp_48 = &TF
	add	r14,-24728,r1
	store	r1,[r14+-100]
!   Prepare Argument: offset=12  value=_temp_47  sizeInBytes=4
	load	[r14+-104],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-100],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	92,r13		! source line 92
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TG = zeros  (sizeInBytes=4092)
	add	r14,-28820,r4
	mov	1023,r3
_Label_253:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_253
!   TG = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-28820]
! SEND STATEMENT...
	mov	92,r13		! source line 92
	mov	"\0\0SE",r10
!   _temp_50 = _StringConst_7
	set	_StringConst_7,r1
	store	r1,[r14+-92]
!   _temp_51 = &TG
	add	r14,-28820,r1
	store	r1,[r14+-88]
!   Prepare Argument: offset=12  value=_temp_50  sizeInBytes=4
	load	[r14+-92],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-88],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	93,r13		! source line 93
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: TH = zeros  (sizeInBytes=4092)
	set	-32912,r4
	add	r14,r4,r4
	mov	1023,r3
_Label_254:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_254
!   TH = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	set	-32912,r2
	store	r1,[r14+r2]
! SEND STATEMENT...
	mov	93,r13		! source line 93
	mov	"\0\0SE",r10
!   _temp_53 = _StringConst_8
	set	_StringConst_8,r1
	store	r1,[r14+-80]
!   _temp_54 = &TH
	set	-32912,r1
	add	r14,r1,r1
	store	r1,[r14+-76]
!   Prepare Argument: offset=12  value=_temp_53  sizeInBytes=4
	load	[r14+-80],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-76],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! SEND STATEMENT...
	mov	95,r13		! source line 95
	mov	"\0\0SE",r10
!   _temp_55 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-72]
!   _temp_56 = &TA
	add	r14,-4268,r1
	store	r1,[r14+-68]
!   Prepare Argument: offset=12  value=_temp_55  sizeInBytes=4
	load	[r14+-72],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=4  sizeInBytes=4
	mov	4,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-68],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	96,r13		! source line 96
	mov	"\0\0SE",r10
!   _temp_57 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-64]
!   _temp_58 = &TB
	add	r14,-8360,r1
	store	r1,[r14+-60]
!   Prepare Argument: offset=12  value=_temp_57  sizeInBytes=4
	load	[r14+-64],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=4  sizeInBytes=4
	mov	4,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-60],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	97,r13		! source line 97
	mov	"\0\0SE",r10
!   _temp_59 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-56]
!   _temp_60 = &TC
	add	r14,-12452,r1
	store	r1,[r14+-52]
!   Prepare Argument: offset=12  value=_temp_59  sizeInBytes=4
	load	[r14+-56],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=5  sizeInBytes=4
	mov	5,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-52],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	98,r13		! source line 98
	mov	"\0\0SE",r10
!   _temp_61 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-48]
!   _temp_62 = &TD
	add	r14,-16544,r1
	store	r1,[r14+-44]
!   Prepare Argument: offset=12  value=_temp_61  sizeInBytes=4
	load	[r14+-48],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=5  sizeInBytes=4
	mov	5,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-44],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	99,r13		! source line 99
	mov	"\0\0SE",r10
!   _temp_63 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-40]
!   _temp_64 = &TE
	add	r14,-20636,r1
	store	r1,[r14+-36]
!   Prepare Argument: offset=12  value=_temp_63  sizeInBytes=4
	load	[r14+-40],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=2  sizeInBytes=4
	mov	2,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-36],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	100,r13		! source line 100
	mov	"\0\0SE",r10
!   _temp_65 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-32]
!   _temp_66 = &TF
	add	r14,-24728,r1
	store	r1,[r14+-28]
!   Prepare Argument: offset=12  value=_temp_65  sizeInBytes=4
	load	[r14+-32],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=2  sizeInBytes=4
	mov	2,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	101,r13		! source line 101
	mov	"\0\0SE",r10
!   _temp_67 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-24]
!   _temp_68 = &TG
	add	r14,-28820,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=12  value=_temp_67  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=1  sizeInBytes=4
	mov	1,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	102,r13		! source line 102
	mov	"\0\0SE",r10
!   _temp_69 = _function_15_groupJob
	set	_function_15_groupJob,r1
	store	r1,[r14+-16]
!   _temp_70 = &TH
	set	-32912,r1
	add	r14,r1,r1
	store	r1,[r14+-12]
!   Prepare Argument: offset=12  value=_temp_69  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=1  sizeInBytes=4
	mov	1,r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! RETURN STATEMENT...
	mov	102,r13		! source line 102
	mov	"\0\0RE",r10
	set	32920,r1
	add	r15,r1,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_14_gamingParlor:
	.word	_sourceFileName
	.word	_Label_71
	.word	0		! total size of parameters
	.word	32916		! frame size = 32916
	.word	_Label_72
	.word	-12
	.word	4
	.word	_Label_73
	.word	-16
	.word	4
	.word	_Label_74
	.word	-20
	.word	4
	.word	_Label_75
	.word	-24
	.word	4
	.word	_Label_76
	.word	-28
	.word	4
	.word	_Label_77
	.word	-32
	.word	4
	.word	_Label_78
	.word	-36
	.word	4
	.word	_Label_79
	.word	-40
	.word	4
	.word	_Label_80
	.word	-44
	.word	4
	.word	_Label_81
	.word	-48
	.word	4
	.word	_Label_82
	.word	-52
	.word	4
	.word	_Label_83
	.word	-56
	.word	4
	.word	_Label_84
	.word	-60
	.word	4
	.word	_Label_85
	.word	-64
	.word	4
	.word	_Label_86
	.word	-68
	.word	4
	.word	_Label_87
	.word	-72
	.word	4
	.word	_Label_88
	.word	-76
	.word	4
	.word	_Label_89
	.word	-80
	.word	4
	.word	_Label_90
	.word	-84
	.word	4
	.word	_Label_91
	.word	-88
	.word	4
	.word	_Label_92
	.word	-92
	.word	4
	.word	_Label_93
	.word	-96
	.word	4
	.word	_Label_94
	.word	-100
	.word	4
	.word	_Label_95
	.word	-104
	.word	4
	.word	_Label_96
	.word	-108
	.word	4
	.word	_Label_97
	.word	-112
	.word	4
	.word	_Label_98
	.word	-116
	.word	4
	.word	_Label_99
	.word	-120
	.word	4
	.word	_Label_100
	.word	-124
	.word	4
	.word	_Label_101
	.word	-128
	.word	4
	.word	_Label_102
	.word	-132
	.word	4
	.word	_Label_103
	.word	-136
	.word	4
	.word	_Label_104
	.word	-140
	.word	4
	.word	_Label_105
	.word	-144
	.word	4
	.word	_Label_106
	.word	-148
	.word	4
	.word	_Label_107
	.word	-152
	.word	4
	.word	_Label_108
	.word	-156
	.word	4
	.word	_Label_109
	.word	-160
	.word	4
	.word	_Label_110
	.word	-164
	.word	4
	.word	_Label_111
	.word	-168
	.word	4
	.word	_Label_112
	.word	-172
	.word	4
	.word	_Label_113
	.word	-176
	.word	4
	.word	_Label_114
	.word	-4268
	.word	4092
	.word	_Label_115
	.word	-8360
	.word	4092
	.word	_Label_116
	.word	-12452
	.word	4092
	.word	_Label_117
	.word	-16544
	.word	4092
	.word	_Label_118
	.word	-20636
	.word	4092
	.word	_Label_119
	.word	-24728
	.word	4092
	.word	_Label_120
	.word	-28820
	.word	4092
	.word	_Label_121
	.word	-32912
	.word	4092
	.word	0
_Label_71:
	.ascii	"gamingParlor\0"
	.align
_Label_72:
	.byte	'?'
	.ascii	"_temp_70\0"
	.align
_Label_73:
	.byte	'?'
	.ascii	"_temp_69\0"
	.align
_Label_74:
	.byte	'?'
	.ascii	"_temp_68\0"
	.align
_Label_75:
	.byte	'?'
	.ascii	"_temp_67\0"
	.align
_Label_76:
	.byte	'?'
	.ascii	"_temp_66\0"
	.align
_Label_77:
	.byte	'?'
	.ascii	"_temp_65\0"
	.align
_Label_78:
	.byte	'?'
	.ascii	"_temp_64\0"
	.align
_Label_79:
	.byte	'?'
	.ascii	"_temp_63\0"
	.align
_Label_80:
	.byte	'?'
	.ascii	"_temp_62\0"
	.align
_Label_81:
	.byte	'?'
	.ascii	"_temp_61\0"
	.align
_Label_82:
	.byte	'?'
	.ascii	"_temp_60\0"
	.align
_Label_83:
	.byte	'?'
	.ascii	"_temp_59\0"
	.align
_Label_84:
	.byte	'?'
	.ascii	"_temp_58\0"
	.align
_Label_85:
	.byte	'?'
	.ascii	"_temp_57\0"
	.align
_Label_86:
	.byte	'?'
	.ascii	"_temp_56\0"
	.align
_Label_87:
	.byte	'?'
	.ascii	"_temp_55\0"
	.align
_Label_88:
	.byte	'?'
	.ascii	"_temp_54\0"
	.align
_Label_89:
	.byte	'?'
	.ascii	"_temp_53\0"
	.align
_Label_90:
	.byte	'?'
	.ascii	"_temp_52\0"
	.align
_Label_91:
	.byte	'?'
	.ascii	"_temp_51\0"
	.align
_Label_92:
	.byte	'?'
	.ascii	"_temp_50\0"
	.align
_Label_93:
	.byte	'?'
	.ascii	"_temp_49\0"
	.align
_Label_94:
	.byte	'?'
	.ascii	"_temp_48\0"
	.align
_Label_95:
	.byte	'?'
	.ascii	"_temp_47\0"
	.align
_Label_96:
	.byte	'?'
	.ascii	"_temp_46\0"
	.align
_Label_97:
	.byte	'?'
	.ascii	"_temp_45\0"
	.align
_Label_98:
	.byte	'?'
	.ascii	"_temp_44\0"
	.align
_Label_99:
	.byte	'?'
	.ascii	"_temp_43\0"
	.align
_Label_100:
	.byte	'?'
	.ascii	"_temp_42\0"
	.align
_Label_101:
	.byte	'?'
	.ascii	"_temp_41\0"
	.align
_Label_102:
	.byte	'?'
	.ascii	"_temp_40\0"
	.align
_Label_103:
	.byte	'?'
	.ascii	"_temp_39\0"
	.align
_Label_104:
	.byte	'?'
	.ascii	"_temp_38\0"
	.align
_Label_105:
	.byte	'?'
	.ascii	"_temp_37\0"
	.align
_Label_106:
	.byte	'?'
	.ascii	"_temp_36\0"
	.align
_Label_107:
	.byte	'?'
	.ascii	"_temp_35\0"
	.align
_Label_108:
	.byte	'?'
	.ascii	"_temp_34\0"
	.align
_Label_109:
	.byte	'?'
	.ascii	"_temp_33\0"
	.align
_Label_110:
	.byte	'?'
	.ascii	"_temp_32\0"
	.align
_Label_111:
	.byte	'?'
	.ascii	"_temp_31\0"
	.align
_Label_112:
	.byte	'?'
	.ascii	"_temp_30\0"
	.align
_Label_113:
	.byte	'?'
	.ascii	"_temp_29\0"
	.align
_Label_114:
	.byte	'O'
	.ascii	"TA\0"
	.align
_Label_115:
	.byte	'O'
	.ascii	"TB\0"
	.align
_Label_116:
	.byte	'O'
	.ascii	"TC\0"
	.align
_Label_117:
	.byte	'O'
	.ascii	"TD\0"
	.align
_Label_118:
	.byte	'O'
	.ascii	"TE\0"
	.align
_Label_119:
	.byte	'O'
	.ascii	"TF\0"
	.align
_Label_120:
	.byte	'O'
	.ascii	"TG\0"
	.align
_Label_121:
	.byte	'O'
	.ascii	"TH\0"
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
	mov	105,r13		! source line 105
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! CALL STATEMENT...
!   Call the function
	mov	106,r13		! source line 106
	mov	"\0\0CA",r10
	call	_P_Thread_InitializeScheduler
! CALL STATEMENT...
!   Call the function
	mov	107,r13		! source line 107
	mov	"\0\0CA",r10
	call	_function_14_gamingParlor
! CALL STATEMENT...
!   Call the function
	mov	108,r13		! source line 108
	mov	"\0\0CA",r10
	call	_P_Thread_ThreadFinish
! RETURN STATEMENT...
	mov	108,r13		! source line 108
	mov	"\0\0RE",r10
	add	r15,4,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor_main:
	.word	_sourceFileName
	.word	_Label_122
	.word	0		! total size of parameters
	.word	0		! frame size = 0
	.word	0
_Label_122:
	.ascii	"main\0"
	.align
! 
! ===============  CLASS ParlorMonitor  ===============
! 
! Dispatch Table:
! 
_P_Main_ParlorMonitor:
	.word	_Label_123
	jmp	_Method_P_Main_ParlorMonitor_1	! 4:	Init
	jmp	_Method_P_Main_ParlorMonitor_2	! 8:	Print
	jmp	_Method_P_Main_ParlorMonitor_3	! 12:	Request
	jmp	_Method_P_Main_ParlorMonitor_4	! 16:	Return
	.word	0
! 
! Class descriptor:
! 
_Label_123:
	.word	1129070931		! Magic number 0x434c4153 == 'CLAS'
	.word	_Label_124
	.word	_sourceFileName
	.word	5		! line number
	.word	64		! size of instances, in bytes
	.word	_P_Main_ParlorMonitor
	.word	_P_System_Object
	.word	0
_Label_124:
	.ascii	"ParlorMonitor\0"
	.align
! 
! ===============  METHOD Init  ===============
! 
_Method_P_Main_ParlorMonitor_1:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__Method_P_Main_ParlorMonitor_1,r1
	push	r1
	mov	33,r1
_Label_255:
	push	r0
	sub	r1,1,r1
	bne	_Label_255
	mov	12,r13		! source line 12
	mov	"\0\0ME",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	13,r13		! source line 13
	mov	"\0\0AS",r10
	load	[r14+8],r1
	store	r1,[r14+-136]
!   if intIsZero (_temp_125) then goto _runtimeErrorNullPointer
	load	[r14+-136],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_126 = _temp_125 + 8
	load	[r14+-136],r1
	add	r1,8,r1
	store	r1,[r14+-132]
!   NEW CLASS Constructor...
!   ZeroMemory: _temp_127 = zeros  (sizeInBytes=20)
	add	r14,-128,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
	store	r0,[r4+16]
!   _temp_127 = _P_Synch_Mutex
	set	_P_Synch_Mutex,r1
	store	r1,[r14+-128]
!   Data Move: *_temp_126 = _temp_127  (sizeInBytes=20)
	add	r14,-128,r5
	load	[r14+-132],r4
	load	[r5],r1
	store	r1,[r4]
	load	[r5+4],r1
	store	r1,[r4+4]
	load	[r5+8],r1
	store	r1,[r4+8]
	load	[r5+12],r1
	store	r1,[r4+12]
	load	[r5+16],r1
	store	r1,[r4+16]
! SEND STATEMENT...
	mov	14,r13		! source line 14
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-104]
!   if intIsZero (_temp_129) then goto _runtimeErrorNullPointer
	load	[r14+-104],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_130 = _temp_129 + 8
	load	[r14+-104],r1
	add	r1,8,r1
	store	r1,[r14+-100]
!   Send message Init
	load	[r14+-100],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	15,r13		! source line 15
	mov	"\0\0AS",r10
	load	[r14+8],r1
	store	r1,[r14+-96]
!   if intIsZero (_temp_131) then goto _runtimeErrorNullPointer
	load	[r14+-96],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_132 = _temp_131 + 28
	load	[r14+-96],r1
	add	r1,28,r1
	store	r1,[r14+-92]
!   NEW CLASS Constructor...
!   ZeroMemory: _temp_133 = zeros  (sizeInBytes=16)
	add	r14,-88,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
!   _temp_133 = _P_Synch_Condition
	set	_P_Synch_Condition,r1
	store	r1,[r14+-88]
!   Data Move: *_temp_132 = _temp_133  (sizeInBytes=16)
	add	r14,-88,r5
	load	[r14+-92],r4
	load	[r5],r1
	store	r1,[r4]
	load	[r5+4],r1
	store	r1,[r4+4]
	load	[r5+8],r1
	store	r1,[r4+8]
	load	[r5+12],r1
	store	r1,[r4+12]
! SEND STATEMENT...
	mov	16,r13		! source line 16
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-68]
!   if intIsZero (_temp_135) then goto _runtimeErrorNullPointer
	load	[r14+-68],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_136 = _temp_135 + 28
	load	[r14+-68],r1
	add	r1,28,r1
	store	r1,[r14+-64]
!   Send message Init
	load	[r14+-64],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	17,r13		! source line 17
	mov	"\0\0AS",r10
	load	[r14+8],r1
	store	r1,[r14+-60]
!   if intIsZero (_temp_137) then goto _runtimeErrorNullPointer
	load	[r14+-60],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_138 = _temp_137 + 44
	load	[r14+-60],r1
	add	r1,44,r1
	store	r1,[r14+-56]
!   NEW CLASS Constructor...
!   ZeroMemory: _temp_139 = zeros  (sizeInBytes=16)
	add	r14,-52,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
!   _temp_139 = _P_Synch_Condition
	set	_P_Synch_Condition,r1
	store	r1,[r14+-52]
!   Data Move: *_temp_138 = _temp_139  (sizeInBytes=16)
	add	r14,-52,r5
	load	[r14+-56],r4
	load	[r5],r1
	store	r1,[r4]
	load	[r5+4],r1
	store	r1,[r4+4]
	load	[r5+8],r1
	store	r1,[r4+8]
	load	[r5+12],r1
	store	r1,[r4+12]
! SEND STATEMENT...
	mov	18,r13		! source line 18
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-32]
!   if intIsZero (_temp_141) then goto _runtimeErrorNullPointer
	load	[r14+-32],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_142 = _temp_141 + 44
	load	[r14+-32],r1
	add	r1,44,r1
	store	r1,[r14+-28]
!   Send message Init
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	19,r13		! source line 19
	mov	"\0\0AS",r10
	load	[r14+8],r1
	store	r1,[r14+-24]
!   if intIsZero (_temp_143) then goto _runtimeErrorNullPointer
	load	[r14+-24],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_144 = _temp_143 + 4
	load	[r14+-24],r1
	add	r1,4,r1
	store	r1,[r14+-20]
!   Data Move: *_temp_144 = dc  (sizeInBytes=4)
	load	[r14+12],r1
	load	[r14+-20],r2
	store	r1,[r2]
! ASSIGNMENT STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0AS",r10
	load	[r14+8],r1
	store	r1,[r14+-16]
!   if intIsZero (_temp_145) then goto _runtimeErrorNullPointer
	load	[r14+-16],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_146 = _temp_145 + 60
	load	[r14+-16],r1
	add	r1,60,r1
	store	r1,[r14+-12]
!   Data Move: *_temp_146 = 0  (sizeInBytes=4)
	mov	0,r1
	load	[r14+-12],r2
	store	r1,[r2]
! RETURN STATEMENT...
	mov	20,r13		! source line 20
	mov	"\0\0RE",r10
	add	r15,136,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__Method_P_Main_ParlorMonitor_1:
	.word	_sourceFileName
	.word	_Label_147
	.word	8		! total size of parameters
	.word	132		! frame size = 132
	.word	_Label_148
	.word	4		! size of self
	.word	8		! offset of self
	.word	_Label_149
	.word	12
	.word	4
	.word	_Label_150
	.word	-12
	.word	4
	.word	_Label_151
	.word	-16
	.word	4
	.word	_Label_152
	.word	-20
	.word	4
	.word	_Label_153
	.word	-24
	.word	4
	.word	_Label_154
	.word	-28
	.word	4
	.word	_Label_155
	.word	-32
	.word	4
	.word	_Label_156
	.word	-36
	.word	4
	.word	_Label_157
	.word	-52
	.word	16
	.word	_Label_158
	.word	-56
	.word	4
	.word	_Label_159
	.word	-60
	.word	4
	.word	_Label_160
	.word	-64
	.word	4
	.word	_Label_161
	.word	-68
	.word	4
	.word	_Label_162
	.word	-72
	.word	4
	.word	_Label_163
	.word	-88
	.word	16
	.word	_Label_164
	.word	-92
	.word	4
	.word	_Label_165
	.word	-96
	.word	4
	.word	_Label_166
	.word	-100
	.word	4
	.word	_Label_167
	.word	-104
	.word	4
	.word	_Label_168
	.word	-108
	.word	4
	.word	_Label_169
	.word	-128
	.word	20
	.word	_Label_170
	.word	-132
	.word	4
	.word	_Label_171
	.word	-136
	.word	4
	.word	0
_Label_147:
	.ascii	"ParlorMonitor"
	.ascii	"::"
	.ascii	"Init\0"
	.align
_Label_148:
	.ascii	"Pself\0"
	.align
_Label_149:
	.byte	'I'
	.ascii	"dc\0"
	.align
_Label_150:
	.byte	'?'
	.ascii	"_temp_146\0"
	.align
_Label_151:
	.byte	'?'
	.ascii	"_temp_145\0"
	.align
_Label_152:
	.byte	'?'
	.ascii	"_temp_144\0"
	.align
_Label_153:
	.byte	'?'
	.ascii	"_temp_143\0"
	.align
_Label_154:
	.byte	'?'
	.ascii	"_temp_142\0"
	.align
_Label_155:
	.byte	'?'
	.ascii	"_temp_141\0"
	.align
_Label_156:
	.byte	'?'
	.ascii	"_temp_140\0"
	.align
_Label_157:
	.byte	'?'
	.ascii	"_temp_139\0"
	.align
_Label_158:
	.byte	'?'
	.ascii	"_temp_138\0"
	.align
_Label_159:
	.byte	'?'
	.ascii	"_temp_137\0"
	.align
_Label_160:
	.byte	'?'
	.ascii	"_temp_136\0"
	.align
_Label_161:
	.byte	'?'
	.ascii	"_temp_135\0"
	.align
_Label_162:
	.byte	'?'
	.ascii	"_temp_134\0"
	.align
_Label_163:
	.byte	'?'
	.ascii	"_temp_133\0"
	.align
_Label_164:
	.byte	'?'
	.ascii	"_temp_132\0"
	.align
_Label_165:
	.byte	'?'
	.ascii	"_temp_131\0"
	.align
_Label_166:
	.byte	'?'
	.ascii	"_temp_130\0"
	.align
_Label_167:
	.byte	'?'
	.ascii	"_temp_129\0"
	.align
_Label_168:
	.byte	'?'
	.ascii	"_temp_128\0"
	.align
_Label_169:
	.byte	'?'
	.ascii	"_temp_127\0"
	.align
_Label_170:
	.byte	'?'
	.ascii	"_temp_126\0"
	.align
_Label_171:
	.byte	'?'
	.ascii	"_temp_125\0"
	.align
! 
! ===============  METHOD Print  ===============
! 
_Method_P_Main_ParlorMonitor_2:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__Method_P_Main_ParlorMonitor_2,r1
	push	r1
	mov	8,r1
_Label_256:
	push	r0
	sub	r1,1,r1
	bne	_Label_256
	mov	23,r13		! source line 23
	mov	"\0\0ME",r10
! VARIABLE INITIALIZATION...
! CALL STATEMENT...
!   if intIsZero (_P_Thread_currentThread) then goto _runtimeErrorNullPointer
	set	_P_Thread_currentThread,r1
	load	[r1],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_173 = _P_Thread_currentThread + 72
	set	_P_Thread_currentThread,r1
	load	[r1],r1
	add	r1,72,r1
	store	r1,[r14+-32]
!   Data Move: _temp_172 = *_temp_173  (sizeInBytes=4)
	load	[r14+-32],r1
	load	[r1],r1
	store	r1,[r14+-36]
!   Prepare Argument: offset=8  value=_temp_172  sizeInBytes=4
	load	[r14+-36],r1
	store	r1,[r15+0]
!   Call the function
	mov	24,r13		! source line 24
	mov	"\0\0CE",r10
	call	print
! SWITCH STATEMENT (using series of tests)...
	mov	25,r13		! source line 25
	mov	"\0\0SW",r10
!   Evaluate the switch expression...
!   Branch to the right case label
	load	[r14+12],r1
	cmp	r1,1
	be	_Label_176
	cmp	r1,2
	be	_Label_177
	cmp	r1,3
	be	_Label_178
	jmp	_Label_174
! CASE 1...
_Label_176:
! CALL STATEMENT...
!   _temp_179 = _StringConst_9
	set	_StringConst_9,r1
	store	r1,[r14+-28]
!   Prepare Argument: offset=8  value=_temp_179  sizeInBytes=4
	load	[r14+-28],r1
	store	r1,[r15+0]
!   Call the function
	mov	27,r13		! source line 27
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	27,r13		! source line 27
	mov	"\0\0BR",r10
	jmp	_Label_175
! CASE 2...
_Label_177:
! CALL STATEMENT...
!   _temp_180 = _StringConst_10
	set	_StringConst_10,r1
	store	r1,[r14+-24]
!   Prepare Argument: offset=8  value=_temp_180  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+0]
!   Call the function
	mov	29,r13		! source line 29
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	29,r13		! source line 29
	mov	"\0\0BR",r10
	jmp	_Label_175
! CASE 3...
_Label_178:
! CALL STATEMENT...
!   _temp_181 = _StringConst_11
	set	_StringConst_11,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=8  value=_temp_181  sizeInBytes=4
	load	[r14+-20],r1
	store	r1,[r15+0]
!   Call the function
	mov	31,r13		! source line 31
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	31,r13		! source line 31
	mov	"\0\0BR",r10
	jmp	_Label_175
! DEFAULT CASE...
_Label_174:
! END SWITCH...
_Label_175:
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=count  sizeInBytes=4
	load	[r14+16],r1
	store	r1,[r15+0]
!   Call the function
	mov	33,r13		! source line 33
	mov	"\0\0CE",r10
	call	printInt
! CALL STATEMENT...
!   _temp_182 = _StringConst_12
	set	_StringConst_12,r1
	store	r1,[r14+-16]
!   Prepare Argument: offset=8  value=_temp_182  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+0]
!   Call the function
	mov	33,r13		! source line 33
	mov	"\0\0CE",r10
	call	print
! CALL STATEMENT...
!   Call the function
	mov	33,r13		! source line 33
	mov	"\0\0CA",r10
	call	_P_System_nl
! CALL STATEMENT...
!   _temp_183 = _StringConst_13
	set	_StringConst_13,r1
	store	r1,[r14+-12]
!   Prepare Argument: offset=8  value=_temp_183  sizeInBytes=4
	load	[r14+-12],r1
	store	r1,[r15+0]
!   Call the function
	mov	34,r13		! source line 34
	mov	"\0\0CE",r10
	call	print
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=dice  sizeInBytes=4
	load	[r14+8],r1
	load	[r1+4],r1
	store	r1,[r15+0]
!   Call the function
	mov	35,r13		! source line 35
	mov	"\0\0CE",r10
	call	printInt
! CALL STATEMENT...
!   Call the function
	mov	35,r13		! source line 35
	mov	"\0\0CA",r10
	call	_P_System_nl
! RETURN STATEMENT...
	mov	35,r13		! source line 35
	mov	"\0\0RE",r10
	add	r15,36,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__Method_P_Main_ParlorMonitor_2:
	.word	_sourceFileName
	.word	_Label_184
	.word	12		! total size of parameters
	.word	32		! frame size = 32
	.word	_Label_185
	.word	4		! size of self
	.word	8		! offset of self
	.word	_Label_186
	.word	12
	.word	4
	.word	_Label_187
	.word	16
	.word	4
	.word	_Label_188
	.word	-12
	.word	4
	.word	_Label_189
	.word	-16
	.word	4
	.word	_Label_190
	.word	-20
	.word	4
	.word	_Label_191
	.word	-24
	.word	4
	.word	_Label_192
	.word	-28
	.word	4
	.word	_Label_193
	.word	-32
	.word	4
	.word	_Label_194
	.word	-36
	.word	4
	.word	0
_Label_184:
	.ascii	"ParlorMonitor"
	.ascii	"::"
	.ascii	"Print\0"
	.align
_Label_185:
	.ascii	"Pself\0"
	.align
_Label_186:
	.byte	'I'
	.ascii	"tp\0"
	.align
_Label_187:
	.byte	'I'
	.ascii	"count\0"
	.align
_Label_188:
	.byte	'?'
	.ascii	"_temp_183\0"
	.align
_Label_189:
	.byte	'?'
	.ascii	"_temp_182\0"
	.align
_Label_190:
	.byte	'?'
	.ascii	"_temp_181\0"
	.align
_Label_191:
	.byte	'?'
	.ascii	"_temp_180\0"
	.align
_Label_192:
	.byte	'?'
	.ascii	"_temp_179\0"
	.align
_Label_193:
	.byte	'?'
	.ascii	"_temp_173\0"
	.align
_Label_194:
	.byte	'?'
	.ascii	"_temp_172\0"
	.align
! 
! ===============  METHOD Request  ===============
! 
_Method_P_Main_ParlorMonitor_3:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__Method_P_Main_ParlorMonitor_3,r1
	push	r1
	mov	15,r1
_Label_257:
	push	r0
	sub	r1,1,r1
	bne	_Label_257
	mov	38,r13		! source line 38
	mov	"\0\0ME",r10
! VARIABLE INITIALIZATION...
! SEND STATEMENT...
	mov	39,r13		! source line 39
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-56]
!   if intIsZero (_temp_195) then goto _runtimeErrorNullPointer
	load	[r14+-56],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_196 = _temp_195 + 8
	load	[r14+-56],r1
	add	r1,8,r1
	store	r1,[r14+-52]
!   Send message Lock
	load	[r14+-52],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	40,r13		! source line 40
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-48]
!   if intIsZero (_temp_197) then goto _runtimeErrorNullPointer
	load	[r14+-48],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Prepare Argument: offset=12  value=1  sizeInBytes=4
	mov	1,r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=req  sizeInBytes=4
	load	[r14+12],r1
	store	r1,[r15+8]
!   Send message Print
	load	[r14+-48],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	41,r13		! source line 41
	mov	"\0\0AS",r10
!   qusz = qusz + 1		(int)
	load	[r14+8],r1
	load	[r1+60],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	load	[r14+8],r2
	store	r1,[r2+60]
! IF STATEMENT...
	mov	43,r13		! source line 43
	mov	"\0\0IF",r10
!   if qusz <= 1 then goto _Label_199		(int)
	load	[r14+8],r1
	load	[r1+60],r1
	mov	1,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	ble	_Label_199
!	jmp	_Label_198
_Label_198:
! THEN...
	mov	44,r13		! source line 44
	mov	"\0\0TN",r10
! SEND STATEMENT...
	mov	44,r13		! source line 44
	mov	"\0\0SE",r10
!   _temp_200 = &lock
	load	[r14+8],r1
	add	r1,8,r1
	store	r1,[r14+-44]
!   _temp_201 = &queue
	load	[r14+8],r1
	add	r1,44,r1
	store	r1,[r14+-40]
!   Prepare Argument: offset=12  value=_temp_200  sizeInBytes=4
	load	[r14+-44],r1
	store	r1,[r15+4]
!   Send message Wait
	load	[r14+-40],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! END IF...
_Label_199:
! WHILE STATEMENT...
	mov	48,r13		! source line 48
	mov	"\0\0WH",r10
_Label_202:
!   if dice >= req then goto _Label_204		(int)
	load	[r14+8],r1
	load	[r1+4],r1
	load	[r14+12],r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_204
!	jmp	_Label_203
_Label_203:
	mov	48,r13		! source line 48
	mov	"\0\0WB",r10
! SEND STATEMENT...
	mov	49,r13		! source line 49
	mov	"\0\0SE",r10
!   _temp_205 = &lock
	load	[r14+8],r1
	add	r1,8,r1
	store	r1,[r14+-36]
!   _temp_206 = &head
	load	[r14+8],r1
	add	r1,28,r1
	store	r1,[r14+-32]
!   Prepare Argument: offset=12  value=_temp_205  sizeInBytes=4
	load	[r14+-36],r1
	store	r1,[r15+4]
!   Send message Wait
	load	[r14+-32],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! END WHILE...
	jmp	_Label_202
_Label_204:
! ASSIGNMENT STATEMENT...
	mov	51,r13		! source line 51
	mov	"\0\0AS",r10
!   dice = dice - req		(int)
	load	[r14+8],r1
	load	[r1+4],r1
	load	[r14+12],r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	load	[r14+8],r2
	store	r1,[r2+4]
! ASSIGNMENT STATEMENT...
	mov	52,r13		! source line 52
	mov	"\0\0AS",r10
!   qusz = qusz - 1		(int)
	load	[r14+8],r1
	load	[r1+60],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	load	[r14+8],r2
	store	r1,[r2+60]
! SEND STATEMENT...
	mov	53,r13		! source line 53
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-28]
!   if intIsZero (_temp_207) then goto _runtimeErrorNullPointer
	load	[r14+-28],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Prepare Argument: offset=12  value=3  sizeInBytes=4
	mov	3,r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=req  sizeInBytes=4
	load	[r14+12],r1
	store	r1,[r15+8]
!   Send message Print
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	54,r13		! source line 54
	mov	"\0\0SE",r10
!   _temp_208 = &lock
	load	[r14+8],r1
	add	r1,8,r1
	store	r1,[r14+-24]
!   _temp_209 = &queue
	load	[r14+8],r1
	add	r1,44,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=12  value=_temp_208  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Send message Signal
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	55,r13		! source line 55
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-16]
!   if intIsZero (_temp_210) then goto _runtimeErrorNullPointer
	load	[r14+-16],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_211 = _temp_210 + 8
	load	[r14+-16],r1
	add	r1,8,r1
	store	r1,[r14+-12]
!   Send message Unlock
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! RETURN STATEMENT...
	mov	55,r13		! source line 55
	mov	"\0\0RE",r10
	add	r15,64,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__Method_P_Main_ParlorMonitor_3:
	.word	_sourceFileName
	.word	_Label_212
	.word	8		! total size of parameters
	.word	60		! frame size = 60
	.word	_Label_213
	.word	4		! size of self
	.word	8		! offset of self
	.word	_Label_214
	.word	12
	.word	4
	.word	_Label_215
	.word	-12
	.word	4
	.word	_Label_216
	.word	-16
	.word	4
	.word	_Label_217
	.word	-20
	.word	4
	.word	_Label_218
	.word	-24
	.word	4
	.word	_Label_219
	.word	-28
	.word	4
	.word	_Label_220
	.word	-32
	.word	4
	.word	_Label_221
	.word	-36
	.word	4
	.word	_Label_222
	.word	-40
	.word	4
	.word	_Label_223
	.word	-44
	.word	4
	.word	_Label_224
	.word	-48
	.word	4
	.word	_Label_225
	.word	-52
	.word	4
	.word	_Label_226
	.word	-56
	.word	4
	.word	0
_Label_212:
	.ascii	"ParlorMonitor"
	.ascii	"::"
	.ascii	"Request\0"
	.align
_Label_213:
	.ascii	"Pself\0"
	.align
_Label_214:
	.byte	'I'
	.ascii	"req\0"
	.align
_Label_215:
	.byte	'?'
	.ascii	"_temp_211\0"
	.align
_Label_216:
	.byte	'?'
	.ascii	"_temp_210\0"
	.align
_Label_217:
	.byte	'?'
	.ascii	"_temp_209\0"
	.align
_Label_218:
	.byte	'?'
	.ascii	"_temp_208\0"
	.align
_Label_219:
	.byte	'?'
	.ascii	"_temp_207\0"
	.align
_Label_220:
	.byte	'?'
	.ascii	"_temp_206\0"
	.align
_Label_221:
	.byte	'?'
	.ascii	"_temp_205\0"
	.align
_Label_222:
	.byte	'?'
	.ascii	"_temp_201\0"
	.align
_Label_223:
	.byte	'?'
	.ascii	"_temp_200\0"
	.align
_Label_224:
	.byte	'?'
	.ascii	"_temp_197\0"
	.align
_Label_225:
	.byte	'?'
	.ascii	"_temp_196\0"
	.align
_Label_226:
	.byte	'?'
	.ascii	"_temp_195\0"
	.align
! 
! ===============  METHOD Return  ===============
! 
_Method_P_Main_ParlorMonitor_4:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__Method_P_Main_ParlorMonitor_4,r1
	push	r1
	mov	10,r1
_Label_258:
	push	r0
	sub	r1,1,r1
	bne	_Label_258
	mov	58,r13		! source line 58
	mov	"\0\0ME",r10
! VARIABLE INITIALIZATION...
! SEND STATEMENT...
	mov	59,r13		! source line 59
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-36]
!   if intIsZero (_temp_227) then goto _runtimeErrorNullPointer
	load	[r14+-36],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_228 = _temp_227 + 8
	load	[r14+-36],r1
	add	r1,8,r1
	store	r1,[r14+-32]
!   Send message Lock
	load	[r14+-32],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	60,r13		! source line 60
	mov	"\0\0AS",r10
!   dice = dice + req		(int)
	load	[r14+8],r1
	load	[r1+4],r1
	load	[r14+12],r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	load	[r14+8],r2
	store	r1,[r2+4]
! SEND STATEMENT...
	mov	61,r13		! source line 61
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-28]
!   if intIsZero (_temp_229) then goto _runtimeErrorNullPointer
	load	[r14+-28],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Prepare Argument: offset=12  value=2  sizeInBytes=4
	mov	2,r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=req  sizeInBytes=4
	load	[r14+12],r1
	store	r1,[r15+8]
!   Send message Print
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	62,r13		! source line 62
	mov	"\0\0SE",r10
!   _temp_230 = &lock
	load	[r14+8],r1
	add	r1,8,r1
	store	r1,[r14+-24]
!   _temp_231 = &head
	load	[r14+8],r1
	add	r1,28,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=12  value=_temp_230  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Send message Signal
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	63,r13		! source line 63
	mov	"\0\0SE",r10
	load	[r14+8],r1
	store	r1,[r14+-16]
!   if intIsZero (_temp_232) then goto _runtimeErrorNullPointer
	load	[r14+-16],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   _temp_233 = _temp_232 + 8
	load	[r14+-16],r1
	add	r1,8,r1
	store	r1,[r14+-12]
!   Send message Unlock
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! RETURN STATEMENT...
	mov	63,r13		! source line 63
	mov	"\0\0RE",r10
	add	r15,44,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__Method_P_Main_ParlorMonitor_4:
	.word	_sourceFileName
	.word	_Label_234
	.word	8		! total size of parameters
	.word	40		! frame size = 40
	.word	_Label_235
	.word	4		! size of self
	.word	8		! offset of self
	.word	_Label_236
	.word	12
	.word	4
	.word	_Label_237
	.word	-12
	.word	4
	.word	_Label_238
	.word	-16
	.word	4
	.word	_Label_239
	.word	-20
	.word	4
	.word	_Label_240
	.word	-24
	.word	4
	.word	_Label_241
	.word	-28
	.word	4
	.word	_Label_242
	.word	-32
	.word	4
	.word	_Label_243
	.word	-36
	.word	4
	.word	0
_Label_234:
	.ascii	"ParlorMonitor"
	.ascii	"::"
	.ascii	"Return\0"
	.align
_Label_235:
	.ascii	"Pself\0"
	.align
_Label_236:
	.byte	'I'
	.ascii	"req\0"
	.align
_Label_237:
	.byte	'?'
	.ascii	"_temp_233\0"
	.align
_Label_238:
	.byte	'?'
	.ascii	"_temp_232\0"
	.align
_Label_239:
	.byte	'?'
	.ascii	"_temp_231\0"
	.align
_Label_240:
	.byte	'?'
	.ascii	"_temp_230\0"
	.align
_Label_241:
	.byte	'?'
	.ascii	"_temp_229\0"
	.align
_Label_242:
	.byte	'?'
	.ascii	"_temp_228\0"
	.align
_Label_243:
	.byte	'?'
	.ascii	"_temp_227\0"
	.align
