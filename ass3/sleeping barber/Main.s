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
_Global_customers:
	.skip	20
_Global_barbers:
	.skip	20
_Global_seatsLock:
	.skip	20
_Global_waiting:
	.skip	4
_Global_printLock:
	.skip	20
	.align
! String constants
_StringConst_12:
	.word	8			! length
	.ascii	"        "
	.align
_StringConst_11:
	.word	2			! length
	.ascii	"L "
	.align
_StringConst_10:
	.word	2			! length
	.ascii	"F "
	.align
_StringConst_9:
	.word	2			! length
	.ascii	"B "
	.align
_StringConst_8:
	.word	2			! length
	.ascii	"S "
	.align
_StringConst_7:
	.word	2			! length
	.ascii	"E "
	.align
_StringConst_6:
	.word	2			! length
	.ascii	"  "
	.align
_StringConst_5:
	.word	8			! length
	.ascii	" end    "
	.align
_StringConst_4:
	.word	9			! length
	.ascii	" start  \n"
	.align
_StringConst_3:
	.word	9			! length
	.ascii	"Thread xx"
	.align
_StringConst_2:
	.word	6			! length
	.ascii	"barber"
	.align
_StringConst_1:
	.word	8			! length
	.ascii	"Barber  "
	.align
	.text
! 
! =====  MAIN ENTRY POINT  =====
! 
_mainEntry:
	set	_packageName,r2		! Get CheckVersion started
	set	0x87d0aa21,r3		! .  hashVal = -2016368095
	call	_CheckVersion_P_Main_	! .
	cmp	r1,0			! .
	be	_Label_21		! .
	ret				! .
_Label_21:				! .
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
	set	0x87d0aa21,r4		! myHashVal = -2016368095
	cmp	r3,r4
	be	_Label_22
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
_Label_22:
	mov	0,r1
! Make sure _P_System_ has hash value 0xfe42cccc (decimal -29176628)
	set	_packageName,r2
	set	0xfe42cccc,r3
	call	_CheckVersion_P_System_
	.import	_CheckVersion_P_System_
	cmp	r1,0
	bne	_Label_23
! Make sure _P_List_ has hash value 0xafebcabb (decimal -1343501637)
	set	_packageName,r2
	set	0xafebcabb,r3
	call	_CheckVersion_P_List_
	.import	_CheckVersion_P_List_
	cmp	r1,0
	bne	_Label_23
! Make sure _P_Thread_ has hash value 0xd98e6cc5 (decimal -644977467)
	set	_packageName,r2
	set	0xd98e6cc5,r3
	call	_CheckVersion_P_Thread_
	.import	_CheckVersion_P_Thread_
	cmp	r1,0
	bne	_Label_23
! Make sure _P_Synch_ has hash value 0x8e356f6d (decimal -1909100691)
	set	_packageName,r2
	set	0x8e356f6d,r3
	call	_CheckVersion_P_Synch_
	.import	_CheckVersion_P_Synch_
	cmp	r1,0
	bne	_Label_23
_Label_23:
	ret
_CVMess1:	.ascii	"\nVERSION CONSISTENCY ERROR: Package '\0"
_CVMess2:	.ascii	"' uses package '\0"
_CVMess3:	.ascii	"'.  Whenever a header file is modified, all packages that use that package (directly or indirectly) must be recompiled.  The header file for '\0"
_CVMess4:	.ascii	"' has been changed since '\0"
_CVMess5:	.ascii	"' was compiled last.  Please recompile all packages that depend on '\0"
_CVMess6:	.ascii	"'.\n\n\0"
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
	mov	22548,r1
_Label_211:
	push	r0
	sub	r1,1,r1
	bne	_Label_211
	mov	21,r13		! source line 21
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! CALL STATEMENT...
!   Call the function
	mov	28,r13		! source line 28
	mov	"\0\0CA",r10
	call	_P_Thread_InitializeScheduler
! ASSIGNMENT STATEMENT...
	mov	29,r13		! source line 29
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: _Global_customers = zeros  (sizeInBytes=20)
	set	_Global_customers,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
	store	r0,[r4+16]
!   _Global_customers = _P_Synch_Semaphore
	set	_P_Synch_Semaphore,r1
	set	_Global_customers,r2
	store	r1,[r2]
! SEND STATEMENT...
	mov	30,r13		! source line 30
	mov	"\0\0SE",r10
!   _temp_25 = &_Global_customers
	set	_Global_customers,r1
	set	-45160,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=12  value=0  sizeInBytes=4
	mov	0,r1
	store	r1,[r15+4]
!   Send message Init
	set	-45160,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	31,r13		! source line 31
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: _Global_barbers = zeros  (sizeInBytes=20)
	set	_Global_barbers,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
	store	r0,[r4+16]
!   _Global_barbers = _P_Synch_Semaphore
	set	_P_Synch_Semaphore,r1
	set	_Global_barbers,r2
	store	r1,[r2]
! SEND STATEMENT...
	mov	32,r13		! source line 32
	mov	"\0\0SE",r10
!   _temp_27 = &_Global_barbers
	set	_Global_barbers,r1
	set	-45152,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=12  value=0  sizeInBytes=4
	mov	0,r1
	store	r1,[r15+4]
!   Send message Init
	set	-45152,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	33,r13		! source line 33
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: _Global_seatsLock = zeros  (sizeInBytes=20)
	set	_Global_seatsLock,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
	store	r0,[r4+16]
!   _Global_seatsLock = _P_Synch_Mutex
	set	_P_Synch_Mutex,r1
	set	_Global_seatsLock,r2
	store	r1,[r2]
! SEND STATEMENT...
	mov	34,r13		! source line 34
	mov	"\0\0SE",r10
!   _temp_29 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	set	-45144,r2
	store	r1,[r14+r2]
!   Send message Init
	set	-45144,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	35,r13		! source line 35
	mov	"\0\0AS",r10
!   _Global_waiting = 0		(4 bytes)
	mov	0,r1
	set	_Global_waiting,r2
	store	r1,[r2]
! ASSIGNMENT STATEMENT...
	mov	36,r13		! source line 36
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: _Global_printLock = zeros  (sizeInBytes=20)
	set	_Global_printLock,r4
	store	r0,[r4]
	store	r0,[r4+4]
	store	r0,[r4+8]
	store	r0,[r4+12]
	store	r0,[r4+16]
!   _Global_printLock = _P_Synch_Mutex
	set	_P_Synch_Mutex,r1
	set	_Global_printLock,r2
	store	r1,[r2]
! SEND STATEMENT...
	mov	37,r13		! source line 37
	mov	"\0\0SE",r10
!   _temp_31 = &_Global_printLock
	set	_Global_printLock,r1
	set	-45136,r2
	store	r1,[r14+r2]
!   Send message Init
	set	-45136,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! SEND STATEMENT...
	mov	39,r13		! source line 39
	mov	"\0\0SE",r10
!   _temp_32 = &_Global_printLock
	set	_Global_printLock,r1
	set	-45132,r2
	store	r1,[r14+r2]
!   Send message Lock
	set	-45132,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	40,r13		! source line 40
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	set	-90184,r2
	store	r1,[r14+r2]
! WHILE STATEMENT...
	mov	40,r13		! source line 40
	mov	"\0\0WH",r10
_Label_33:
!   if i >= 6 then goto _Label_35		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	6,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_35
!	jmp	_Label_34
_Label_34:
	mov	40,r13		! source line 40
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=32  sizeInBytes=1
	mov	32,r1
	storeb	r1,[r15+0]
!   Call the function
	mov	41,r13		! source line 41
	mov	"\0\0CE",r10
	call	printChar
! ASSIGNMENT STATEMENT...
	mov	40,r13		! source line 40
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	-90184,r2
	store	r1,[r14+r2]
! END WHILE...
	jmp	_Label_33
_Label_35:
! CALL STATEMENT...
!   _temp_36 = _StringConst_1
	set	_StringConst_1,r1
	set	-45128,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=8  value=_temp_36  sizeInBytes=4
	set	-45128,r1
	load	[r14+r1],r1
	store	r1,[r15+0]
!   Call the function
	mov	43,r13		! source line 43
	mov	"\0\0CE",r10
	call	print
! ASSIGNMENT STATEMENT...
	mov	44,r13		! source line 44
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	set	-90184,r2
	store	r1,[r14+r2]
! WHILE STATEMENT...
	mov	44,r13		! source line 44
	mov	"\0\0WH",r10
_Label_37:
!   if i >= 10 then goto _Label_39		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	10,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_39
!	jmp	_Label_38
_Label_38:
	mov	44,r13		! source line 44
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   _temp_40 = i rem 10		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	10,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	rem	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	-45124,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=8  value=_temp_40  sizeInBytes=4
	set	-45124,r1
	load	[r14+r1],r1
	store	r1,[r15+0]
!   Call the function
	mov	45,r13		! source line 45
	mov	"\0\0CE",r10
	call	printInt
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=32  sizeInBytes=1
	mov	32,r1
	storeb	r1,[r15+0]
!   Call the function
	mov	45,r13		! source line 45
	mov	"\0\0CE",r10
	call	printChar
! ASSIGNMENT STATEMENT...
	mov	44,r13		! source line 44
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	-90184,r2
	store	r1,[r14+r2]
! END WHILE...
	jmp	_Label_37
_Label_39:
! CALL STATEMENT...
!   Call the function
	mov	47,r13		! source line 47
	mov	"\0\0CA",r10
	call	_P_System_nl
! SEND STATEMENT...
	mov	48,r13		! source line 48
	mov	"\0\0SE",r10
!   _temp_41 = &_Global_printLock
	set	_Global_printLock,r1
	set	-45120,r2
	store	r1,[r14+r2]
!   Send message Unlock
	set	-45120,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	50,r13		! source line 50
	mov	"\0\0AS",r10
!   NEW CLASS Constructor...
!   ZeroMemory: barberThread = zeros  (sizeInBytes=4092)
	set	-49256,r4
	add	r14,r4,r4
	mov	1023,r3
_Label_212:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_212
!   barberThread = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	set	-49256,r2
	store	r1,[r14+r2]
! SEND STATEMENT...
	mov	51,r13		! source line 51
	mov	"\0\0SE",r10
!   _temp_43 = _StringConst_2
	set	_StringConst_2,r1
	set	-45112,r2
	store	r1,[r14+r2]
!   _temp_44 = &barberThread
	set	-49256,r1
	add	r14,r1,r1
	set	-45108,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=12  value=_temp_43  sizeInBytes=4
	set	-45112,r1
	load	[r14+r1],r1
	store	r1,[r15+4]
!   Send message Init
	set	-45108,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! SEND STATEMENT...
	mov	52,r13		! source line 52
	mov	"\0\0SE",r10
!   _temp_45 = _function_15_barber
	set	_function_15_barber,r1
	set	-45104,r2
	store	r1,[r14+r2]
!   _temp_46 = &barberThread
	set	-49256,r1
	add	r14,r1,r1
	set	-45100,r2
	store	r1,[r14+r2]
!   Prepare Argument: offset=12  value=_temp_45  sizeInBytes=4
	set	-45104,r1
	load	[r14+r1],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=0  sizeInBytes=4
	mov	0,r1
	store	r1,[r15+8]
!   Send message Fork
	set	-45100,r1
	load	[r14+r1],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	53,r13		! source line 53
	mov	"\0\0AS",r10
!   _temp_47 = &customerThreads
	set	-90180,r1
	add	r14,r1,r1
	set	-45096,r2
	store	r1,[r14+r2]
!   NEW ARRAY Constructor...
!   _temp_49 = &_temp_48
	set	-45092,r1
	add	r14,r1,r1
	store	r1,[r14+-4168]
!   _temp_49 = _temp_49 + 4
	load	[r14+-4168],r1
	add	r1,4,r1
	store	r1,[r14+-4168]
!   Next value...
!   NEW CLASS Constructor...
!   ZeroMemory: _temp_51 = zeros  (sizeInBytes=4092)
	add	r14,-4160,r4
	mov	1023,r3
_Label_213:
	store	r0,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_213
!   _temp_51 = _P_Thread_Thread
	set	_P_Thread_Thread,r1
	store	r1,[r14+-4160]
	mov	10,r1
	store	r1,[r14+-4164]
_Label_53:
!   Data Move: *_temp_49 = _temp_51  (sizeInBytes=4092)
	add	r14,-4160,r5
	load	[r14+-4168],r4
	mov	1023,r3
_Label_214:
	load	[r5],r1
	add	r5,4,r5
	store	r1,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_214
!   _temp_49 = _temp_49 + 4092
	load	[r14+-4168],r1
	add	r1,4092,r1
	store	r1,[r14+-4168]
!   _temp_50 = _temp_50 + -1
	load	[r14+-4164],r1
	add	r1,-1,r1
	store	r1,[r14+-4164]
!   if intNotZero (_temp_50) then goto _Label_53
	load	[r14+-4164],r1
	cmp	r1,r0
	bne	_Label_53
!   Initialize the array size...
	mov	10,r1
	set	-45092,r2
	store	r1,[r14+r2]
!   _temp_54 = &_temp_48
	set	-45092,r1
	add	r14,r1,r1
	store	r1,[r14+-64]
!   make sure array has size 10
	set	-45096,r1
	load	[r14+r1],r1
	load	[r1],r1
	set	10, r2
	cmp	r1,0
	be	_Label_215
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bne	_runtimeErrorWrongArraySize
_Label_215:
!   make sure array has size 10
	load	[r14+-64],r1
	load	[r1],r1
	set	10, r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bne	_runtimeErrorWrongArraySize
!   Data Move: *_temp_47 = *_temp_54  (sizeInBytes=40924)
	load	[r14+-64],r5
	set	-45096,r4
	load	[r14+r4],r4
	mov	10231,r3
_Label_216:
	load	[r5],r1
	add	r5,4,r5
	store	r1,[r4]
	add	r4,4,r4
	sub	r3,1,r3
	bne	_Label_216
! ASSIGNMENT STATEMENT...
	mov	54,r13		! source line 54
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	set	-90184,r2
	store	r1,[r14+r2]
! WHILE STATEMENT...
	mov	54,r13		! source line 54
	mov	"\0\0WH",r10
_Label_55:
!   if i >= 10 then goto _Label_57		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	10,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_57
!	jmp	_Label_56
_Label_56:
	mov	54,r13		! source line 54
	mov	"\0\0WB",r10
! ASSIGNMENT STATEMENT...
	mov	55,r13		! source line 55
	mov	"\0\0AS",r10
!   mf = _StringConst_3
	set	_StringConst_3,r1
	set	-90188,r2
	store	r1,[r14+r2]
! ASSIGNMENT STATEMENT...
	mov	56,r13		! source line 56
	mov	"\0\0AS",r10
!   if intIsZero (mf) then goto _runtimeErrorNullPointer
	set	-90188,r1
	load	[r14+r1],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Move address of mf [7 ] into _temp_58
!     make sure index expr is >= 0
	mov	7,r2
	cmp	r2,0
	bl	_runtimeErrorBadArrayIndex
!     make sure index expr is < array size
	set	-90188,r1
	load	[r14+r1],r1
	load	[r1],r3
	cmp	r3,0
	ble	_runtimeErrorUninitializedArray
	cmp	r2,r3
	bvs	_runtimeErrorOverflow
	bge	_runtimeErrorBadArrayIndex
!     compute address of array element
	set	1,r3
	mul	r2,r3,r2
	add	r2,4,r2
	add	r2,r1,r2
	store	r2,[r14+-60]
!   _temp_62 = i div 10		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	10,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	div	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-48]
!   _temp_61 = _temp_62 rem 10		(int)
	load	[r14+-48],r1
	mov	10,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	rem	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-52]
!   _temp_60 = 48 + _temp_61		(int)
	mov	48,r1
	load	[r14+-52],r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-56]
!   _temp_59 = intToChar (_temp_60)
	load	[r14+-56],r1
	storeb	r1,[r14+-10]
!   Data Move: *_temp_58 = _temp_59  (sizeInBytes=1)
	loadb	[r14+-10],r1
	load	[r14+-60],r2
	storeb	r1,[r2]
! ASSIGNMENT STATEMENT...
	mov	57,r13		! source line 57
	mov	"\0\0AS",r10
!   if intIsZero (mf) then goto _runtimeErrorNullPointer
	set	-90188,r1
	load	[r14+r1],r1
	cmp	r1,r0
	be	_runtimeErrorNullPointer
!   Move address of mf [8 ] into _temp_63
!     make sure index expr is >= 0
	mov	8,r2
	cmp	r2,0
	bl	_runtimeErrorBadArrayIndex
!     make sure index expr is < array size
	set	-90188,r1
	load	[r14+r1],r1
	load	[r1],r3
	cmp	r3,0
	ble	_runtimeErrorUninitializedArray
	cmp	r2,r3
	bvs	_runtimeErrorOverflow
	bge	_runtimeErrorBadArrayIndex
!     compute address of array element
	set	1,r3
	mul	r2,r3,r2
	add	r2,4,r2
	add	r2,r1,r2
	store	r2,[r14+-44]
!   _temp_66 = i rem 10		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	10,r2
	cmp	r2,0
	be	_runtimeErrorZeroDivide
	rem	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-36]
!   _temp_65 = 48 + _temp_66		(int)
	mov	48,r1
	load	[r14+-36],r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-40]
!   _temp_64 = intToChar (_temp_65)
	load	[r14+-40],r1
	storeb	r1,[r14+-9]
!   Data Move: *_temp_63 = _temp_64  (sizeInBytes=1)
	loadb	[r14+-9],r1
	load	[r14+-44],r2
	storeb	r1,[r2]
! SEND STATEMENT...
	mov	58,r13		! source line 58
	mov	"\0\0SE",r10
!   _temp_67 = &customerThreads
	set	-90180,r1
	add	r14,r1,r1
	store	r1,[r14+-32]
!   Move address of _temp_67 [i ] into _temp_68
!     make sure index expr is >= 0
	set	-90184,r2
	load	[r14+r2],r2
	cmp	r2,0
	bl	_runtimeErrorBadArrayIndex
!     make sure index expr is < array size
	load	[r14+-32],r1
	load	[r1],r3
	cmp	r3,0
	ble	_runtimeErrorUninitializedArray
	cmp	r2,r3
	bvs	_runtimeErrorOverflow
	bge	_runtimeErrorBadArrayIndex
!     compute address of array element
	set	4092,r3
	mul	r2,r3,r2
	add	r2,4,r2
	add	r2,r1,r2
	store	r2,[r14+-28]
!   Prepare Argument: offset=12  value=mf  sizeInBytes=4
	set	-90188,r1
	load	[r14+r1],r1
	store	r1,[r15+4]
!   Send message Init
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,4,r2
	call	r2
! SEND STATEMENT...
	mov	59,r13		! source line 59
	mov	"\0\0SE",r10
!   _temp_69 = _function_14_multCustomer
	set	_function_14_multCustomer,r1
	store	r1,[r14+-24]
!   _temp_70 = &customerThreads
	set	-90180,r1
	add	r14,r1,r1
	store	r1,[r14+-20]
!   Move address of _temp_70 [i ] into _temp_71
!     make sure index expr is >= 0
	set	-90184,r2
	load	[r14+r2],r2
	cmp	r2,0
	bl	_runtimeErrorBadArrayIndex
!     make sure index expr is < array size
	load	[r14+-20],r1
	load	[r1],r3
	cmp	r3,0
	ble	_runtimeErrorUninitializedArray
	cmp	r2,r3
	bvs	_runtimeErrorOverflow
	bge	_runtimeErrorBadArrayIndex
!     compute address of array element
	set	4092,r3
	mul	r2,r3,r2
	add	r2,4,r2
	add	r2,r1,r2
	store	r2,[r14+-16]
!   Prepare Argument: offset=12  value=_temp_69  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+4]
!   Prepare Argument: offset=16  value=i  sizeInBytes=4
	set	-90184,r1
	load	[r14+r1],r1
	store	r1,[r15+8]
!   Send message Fork
	load	[r14+-16],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	54,r13		! source line 54
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	set	-90184,r1
	load	[r14+r1],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	-90184,r2
	store	r1,[r14+r2]
! END WHILE...
	jmp	_Label_55
_Label_57:
! CALL STATEMENT...
!   Call the function
	mov	61,r13		! source line 61
	mov	"\0\0CA",r10
	call	_P_Thread_ThreadFinish
! RETURN STATEMENT...
	mov	61,r13		! source line 61
	mov	"\0\0RE",r10
	set	90196,r1
	add	r15,r1,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor_main:
	.word	_sourceFileName
	.word	_Label_72
	.word	0		! total size of parameters
	.word	90192		! frame size = 90192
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
	.word	-9
	.word	1
	.word	_Label_81
	.word	-44
	.word	4
	.word	_Label_82
	.word	-48
	.word	4
	.word	_Label_83
	.word	-52
	.word	4
	.word	_Label_84
	.word	-56
	.word	4
	.word	_Label_85
	.word	-10
	.word	1
	.word	_Label_86
	.word	-60
	.word	4
	.word	_Label_87
	.word	-64
	.word	4
	.word	_Label_88
	.word	-68
	.word	4
	.word	_Label_89
	.word	-4160
	.word	4092
	.word	_Label_90
	.word	-4164
	.word	4
	.word	_Label_91
	.word	-4168
	.word	4
	.word	_Label_92
	.word	-45092
	.word	40924
	.word	_Label_93
	.word	-45096
	.word	4
	.word	_Label_94
	.word	-45100
	.word	4
	.word	_Label_95
	.word	-45104
	.word	4
	.word	_Label_96
	.word	-45108
	.word	4
	.word	_Label_97
	.word	-45112
	.word	4
	.word	_Label_98
	.word	-45116
	.word	4
	.word	_Label_99
	.word	-45120
	.word	4
	.word	_Label_100
	.word	-45124
	.word	4
	.word	_Label_101
	.word	-45128
	.word	4
	.word	_Label_102
	.word	-45132
	.word	4
	.word	_Label_103
	.word	-45136
	.word	4
	.word	_Label_104
	.word	-45140
	.word	4
	.word	_Label_105
	.word	-45144
	.word	4
	.word	_Label_106
	.word	-45148
	.word	4
	.word	_Label_107
	.word	-45152
	.word	4
	.word	_Label_108
	.word	-45156
	.word	4
	.word	_Label_109
	.word	-45160
	.word	4
	.word	_Label_110
	.word	-45164
	.word	4
	.word	_Label_111
	.word	-49256
	.word	4092
	.word	_Label_112
	.word	-90180
	.word	40924
	.word	_Label_113
	.word	-90184
	.word	4
	.word	_Label_114
	.word	-90188
	.word	4
	.word	0
_Label_72:
	.ascii	"main\0"
	.align
_Label_73:
	.byte	'?'
	.ascii	"_temp_71\0"
	.align
_Label_74:
	.byte	'?'
	.ascii	"_temp_70\0"
	.align
_Label_75:
	.byte	'?'
	.ascii	"_temp_69\0"
	.align
_Label_76:
	.byte	'?'
	.ascii	"_temp_68\0"
	.align
_Label_77:
	.byte	'?'
	.ascii	"_temp_67\0"
	.align
_Label_78:
	.byte	'?'
	.ascii	"_temp_66\0"
	.align
_Label_79:
	.byte	'?'
	.ascii	"_temp_65\0"
	.align
_Label_80:
	.byte	'C'
	.ascii	"_temp_64\0"
	.align
_Label_81:
	.byte	'?'
	.ascii	"_temp_63\0"
	.align
_Label_82:
	.byte	'?'
	.ascii	"_temp_62\0"
	.align
_Label_83:
	.byte	'?'
	.ascii	"_temp_61\0"
	.align
_Label_84:
	.byte	'?'
	.ascii	"_temp_60\0"
	.align
_Label_85:
	.byte	'C'
	.ascii	"_temp_59\0"
	.align
_Label_86:
	.byte	'?'
	.ascii	"_temp_58\0"
	.align
_Label_87:
	.byte	'?'
	.ascii	"_temp_54\0"
	.align
_Label_88:
	.byte	'?'
	.ascii	"_temp_52\0"
	.align
_Label_89:
	.byte	'?'
	.ascii	"_temp_51\0"
	.align
_Label_90:
	.byte	'?'
	.ascii	"_temp_50\0"
	.align
_Label_91:
	.byte	'?'
	.ascii	"_temp_49\0"
	.align
_Label_92:
	.byte	'?'
	.ascii	"_temp_48\0"
	.align
_Label_93:
	.byte	'?'
	.ascii	"_temp_47\0"
	.align
_Label_94:
	.byte	'?'
	.ascii	"_temp_46\0"
	.align
_Label_95:
	.byte	'?'
	.ascii	"_temp_45\0"
	.align
_Label_96:
	.byte	'?'
	.ascii	"_temp_44\0"
	.align
_Label_97:
	.byte	'?'
	.ascii	"_temp_43\0"
	.align
_Label_98:
	.byte	'?'
	.ascii	"_temp_42\0"
	.align
_Label_99:
	.byte	'?'
	.ascii	"_temp_41\0"
	.align
_Label_100:
	.byte	'?'
	.ascii	"_temp_40\0"
	.align
_Label_101:
	.byte	'?'
	.ascii	"_temp_36\0"
	.align
_Label_102:
	.byte	'?'
	.ascii	"_temp_32\0"
	.align
_Label_103:
	.byte	'?'
	.ascii	"_temp_31\0"
	.align
_Label_104:
	.byte	'?'
	.ascii	"_temp_30\0"
	.align
_Label_105:
	.byte	'?'
	.ascii	"_temp_29\0"
	.align
_Label_106:
	.byte	'?'
	.ascii	"_temp_28\0"
	.align
_Label_107:
	.byte	'?'
	.ascii	"_temp_27\0"
	.align
_Label_108:
	.byte	'?'
	.ascii	"_temp_26\0"
	.align
_Label_109:
	.byte	'?'
	.ascii	"_temp_25\0"
	.align
_Label_110:
	.byte	'?'
	.ascii	"_temp_24\0"
	.align
_Label_111:
	.byte	'O'
	.ascii	"barberThread\0"
	.align
_Label_112:
	.byte	'A'
	.ascii	"customerThreads\0"
	.align
_Label_113:
	.byte	'I'
	.ascii	"i\0"
	.align
_Label_114:
	.byte	'P'
	.ascii	"mf\0"
	.align
! 
! ===============  FUNCTION busyWait  ===============
! 
_function_20_busyWait:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_20_busyWait,r1
	push	r1
	mov	64,r13		! source line 64
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! WHILE STATEMENT...
	mov	65,r13		! source line 65
	mov	"\0\0WH",r10
_Label_115:
!   if i <= 0 then goto _Label_117		(int)
	load	[r14+8],r1
	mov	0,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	ble	_Label_117
!	jmp	_Label_116
_Label_116:
	mov	65,r13		! source line 65
	mov	"\0\0WB",r10
! ASSIGNMENT STATEMENT...
	mov	65,r13		! source line 65
	mov	"\0\0AS",r10
!   i = i - 1		(int)
	load	[r14+8],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+8]
! END WHILE...
	jmp	_Label_115
_Label_117:
! RETURN STATEMENT...
	mov	65,r13		! source line 65
	mov	"\0\0RE",r10
	add	r15,4,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_20_busyWait:
	.word	_sourceFileName
	.word	_Label_118
	.word	4		! total size of parameters
	.word	0		! frame size = 0
	.word	_Label_119
	.word	8
	.word	4
	.word	0
_Label_118:
	.ascii	"busyWait\0"
	.align
_Label_119:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION printChairPart  ===============
! 
_function_19_printChairPart:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_19_printChairPart,r1
	push	r1
	mov	2,r1
_Label_217:
	push	r0
	sub	r1,1,r1
	bne	_Label_217
	mov	70,r13		! source line 70
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	72,r13		! source line 72
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-12]
! WHILE STATEMENT...
	mov	72,r13		! source line 72
	mov	"\0\0WH",r10
_Label_120:
!   if i >= 5 then goto _Label_122		(int)
	load	[r14+-12],r1
	mov	5,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_122
!	jmp	_Label_121
_Label_121:
	mov	72,r13		! source line 72
	mov	"\0\0WB",r10
! IF STATEMENT...
	mov	73,r13		! source line 73
	mov	"\0\0IF",r10
!   if i >= _Global_waiting then goto _Label_124		(int)
	load	[r14+-12],r1
	set	_Global_waiting,r2
	load	[r2],r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_124
!	jmp	_Label_123
_Label_123:
! THEN...
	mov	74,r13		! source line 74
	mov	"\0\0TN",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=88  sizeInBytes=1
	mov	88,r1
	storeb	r1,[r15+0]
!   Call the function
	mov	74,r13		! source line 74
	mov	"\0\0CE",r10
	call	printChar
	jmp	_Label_125
_Label_124:
! ELSE...
	mov	76,r13		! source line 76
	mov	"\0\0EL",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=45  sizeInBytes=1
	mov	45,r1
	storeb	r1,[r15+0]
!   Call the function
	mov	76,r13		! source line 76
	mov	"\0\0CE",r10
	call	printChar
! END IF...
_Label_125:
! ASSIGNMENT STATEMENT...
	mov	72,r13		! source line 72
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-12],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-12]
! END WHILE...
	jmp	_Label_120
_Label_122:
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=32  sizeInBytes=1
	mov	32,r1
	storeb	r1,[r15+0]
!   Call the function
	mov	79,r13		! source line 79
	mov	"\0\0CE",r10
	call	printChar
! RETURN STATEMENT...
	mov	79,r13		! source line 79
	mov	"\0\0RE",r10
	add	r15,12,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_19_printChairPart:
	.word	_sourceFileName
	.word	_Label_126
	.word	0		! total size of parameters
	.word	8		! frame size = 8
	.word	_Label_127
	.word	-12
	.word	4
	.word	0
_Label_126:
	.ascii	"printChairPart\0"
	.align
_Label_127:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION printServe  ===============
! 
_function_18_printServe:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_18_printServe,r1
	push	r1
	mov	6,r1
_Label_218:
	push	r0
	sub	r1,1,r1
	bne	_Label_218
	mov	82,r13		! source line 82
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! SEND STATEMENT...
	mov	83,r13		! source line 83
	mov	"\0\0SE",r10
!   _temp_128 = &_Global_printLock
	set	_Global_printLock,r1
	store	r1,[r14+-24]
!   Send message Lock
	load	[r14+-24],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! CALL STATEMENT...
!   Call the function
	mov	84,r13		! source line 84
	mov	"\0\0CA",r10
	call	_function_19_printChairPart
! IF STATEMENT...
	mov	85,r13		! source line 85
	mov	"\0\0IF",r10
!   if start then goto _Label_129 else goto _Label_130
	loadb	[r14+8],r1
	cmp	r1,0
	be	_Label_130
	jmp	_Label_129
_Label_129:
! THEN...
	mov	86,r13		! source line 86
	mov	"\0\0TN",r10
! CALL STATEMENT...
!   _temp_131 = _StringConst_4
	set	_StringConst_4,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=8  value=_temp_131  sizeInBytes=4
	load	[r14+-20],r1
	store	r1,[r15+0]
!   Call the function
	mov	86,r13		! source line 86
	mov	"\0\0CE",r10
	call	print
	jmp	_Label_132
_Label_130:
! ELSE...
	mov	88,r13		! source line 88
	mov	"\0\0EL",r10
! CALL STATEMENT...
!   _temp_133 = _StringConst_5
	set	_StringConst_5,r1
	store	r1,[r14+-16]
!   Prepare Argument: offset=8  value=_temp_133  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+0]
!   Call the function
	mov	88,r13		! source line 88
	mov	"\0\0CE",r10
	call	print
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=number  sizeInBytes=4
	load	[r14+12],r1
	store	r1,[r15+0]
!   Prepare Argument: offset=12  value=4  sizeInBytes=4
	mov	4,r1
	store	r1,[r15+4]
!   Call the function
	mov	89,r13		! source line 89
	mov	"\0\0CA",r10
	call	_function_17_writeOnlyState
! CALL STATEMENT...
!   Call the function
	mov	90,r13		! source line 90
	mov	"\0\0CA",r10
	call	_P_System_nl
! END IF...
_Label_132:
! SEND STATEMENT...
	mov	92,r13		! source line 92
	mov	"\0\0SE",r10
!   _temp_134 = &_Global_printLock
	set	_Global_printLock,r1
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
	mov	92,r13		! source line 92
	mov	"\0\0RE",r10
	add	r15,28,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_18_printServe:
	.word	_sourceFileName
	.word	_Label_135
	.word	8		! total size of parameters
	.word	24		! frame size = 24
	.word	_Label_136
	.word	8
	.word	1
	.word	_Label_137
	.word	12
	.word	4
	.word	_Label_138
	.word	-12
	.word	4
	.word	_Label_139
	.word	-16
	.word	4
	.word	_Label_140
	.word	-20
	.word	4
	.word	_Label_141
	.word	-24
	.word	4
	.word	0
_Label_135:
	.ascii	"printServe\0"
	.align
_Label_136:
	.byte	'B'
	.ascii	"start\0"
	.align
_Label_137:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_138:
	.byte	'?'
	.ascii	"_temp_134\0"
	.align
_Label_139:
	.byte	'?'
	.ascii	"_temp_133\0"
	.align
_Label_140:
	.byte	'?'
	.ascii	"_temp_131\0"
	.align
_Label_141:
	.byte	'?'
	.ascii	"_temp_128\0"
	.align
! 
! ===============  FUNCTION writeOnlyState  ===============
! 
_function_17_writeOnlyState:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_17_writeOnlyState,r1
	push	r1
	mov	8,r1
_Label_219:
	push	r0
	sub	r1,1,r1
	bne	_Label_219
	mov	97,r13		! source line 97
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	99,r13		! source line 99
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-36]
! WHILE STATEMENT...
	mov	99,r13		! source line 99
	mov	"\0\0WH",r10
_Label_142:
!   if i >= number then goto _Label_144		(int)
	load	[r14+-36],r1
	load	[r14+8],r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_144
!	jmp	_Label_143
_Label_143:
	mov	99,r13		! source line 99
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   _temp_145 = _StringConst_6
	set	_StringConst_6,r1
	store	r1,[r14+-32]
!   Prepare Argument: offset=8  value=_temp_145  sizeInBytes=4
	load	[r14+-32],r1
	store	r1,[r15+0]
!   Call the function
	mov	100,r13		! source line 100
	mov	"\0\0CE",r10
	call	print
! ASSIGNMENT STATEMENT...
	mov	99,r13		! source line 99
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-36],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-36]
! END WHILE...
	jmp	_Label_142
_Label_144:
! SWITCH STATEMENT (using series of tests)...
	mov	102,r13		! source line 102
	mov	"\0\0SW",r10
!   Evaluate the switch expression...
!   Branch to the right case label
	load	[r14+12],r1
	cmp	r1,1
	be	_Label_148
	cmp	r1,2
	be	_Label_149
	cmp	r1,3
	be	_Label_150
	cmp	r1,4
	be	_Label_151
	cmp	r1,5
	be	_Label_152
	jmp	_Label_146
! CASE 1...
_Label_148:
! CALL STATEMENT...
!   _temp_153 = _StringConst_7
	set	_StringConst_7,r1
	store	r1,[r14+-28]
!   Prepare Argument: offset=8  value=_temp_153  sizeInBytes=4
	load	[r14+-28],r1
	store	r1,[r15+0]
!   Call the function
	mov	104,r13		! source line 104
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	104,r13		! source line 104
	mov	"\0\0BR",r10
	jmp	_Label_147
! CASE 2...
_Label_149:
! CALL STATEMENT...
!   _temp_154 = _StringConst_8
	set	_StringConst_8,r1
	store	r1,[r14+-24]
!   Prepare Argument: offset=8  value=_temp_154  sizeInBytes=4
	load	[r14+-24],r1
	store	r1,[r15+0]
!   Call the function
	mov	106,r13		! source line 106
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	106,r13		! source line 106
	mov	"\0\0BR",r10
	jmp	_Label_147
! CASE 3...
_Label_150:
! CALL STATEMENT...
!   _temp_155 = _StringConst_9
	set	_StringConst_9,r1
	store	r1,[r14+-20]
!   Prepare Argument: offset=8  value=_temp_155  sizeInBytes=4
	load	[r14+-20],r1
	store	r1,[r15+0]
!   Call the function
	mov	108,r13		! source line 108
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	108,r13		! source line 108
	mov	"\0\0BR",r10
	jmp	_Label_147
! CASE 4...
_Label_151:
! CALL STATEMENT...
!   _temp_156 = _StringConst_10
	set	_StringConst_10,r1
	store	r1,[r14+-16]
!   Prepare Argument: offset=8  value=_temp_156  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+0]
!   Call the function
	mov	110,r13		! source line 110
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	110,r13		! source line 110
	mov	"\0\0BR",r10
	jmp	_Label_147
! CASE 5...
_Label_152:
! CALL STATEMENT...
!   _temp_157 = _StringConst_11
	set	_StringConst_11,r1
	store	r1,[r14+-12]
!   Prepare Argument: offset=8  value=_temp_157  sizeInBytes=4
	load	[r14+-12],r1
	store	r1,[r15+0]
!   Call the function
	mov	112,r13		! source line 112
	mov	"\0\0CE",r10
	call	print
! BREAK STATEMENT...
	mov	112,r13		! source line 112
	mov	"\0\0BR",r10
	jmp	_Label_147
! DEFAULT CASE...
_Label_146:
! END SWITCH...
_Label_147:
! RETURN STATEMENT...
	mov	102,r13		! source line 102
	mov	"\0\0RE",r10
	add	r15,36,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_17_writeOnlyState:
	.word	_sourceFileName
	.word	_Label_158
	.word	8		! total size of parameters
	.word	32		! frame size = 32
	.word	_Label_159
	.word	8
	.word	4
	.word	_Label_160
	.word	12
	.word	4
	.word	_Label_161
	.word	-12
	.word	4
	.word	_Label_162
	.word	-16
	.word	4
	.word	_Label_163
	.word	-20
	.word	4
	.word	_Label_164
	.word	-24
	.word	4
	.word	_Label_165
	.word	-28
	.word	4
	.word	_Label_166
	.word	-32
	.word	4
	.word	_Label_167
	.word	-36
	.word	4
	.word	0
_Label_158:
	.ascii	"writeOnlyState\0"
	.align
_Label_159:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_160:
	.byte	'I'
	.ascii	"state\0"
	.align
_Label_161:
	.byte	'?'
	.ascii	"_temp_157\0"
	.align
_Label_162:
	.byte	'?'
	.ascii	"_temp_156\0"
	.align
_Label_163:
	.byte	'?'
	.ascii	"_temp_155\0"
	.align
_Label_164:
	.byte	'?'
	.ascii	"_temp_154\0"
	.align
_Label_165:
	.byte	'?'
	.ascii	"_temp_153\0"
	.align
_Label_166:
	.byte	'?'
	.ascii	"_temp_145\0"
	.align
_Label_167:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION writeState  ===============
! 
_function_16_writeState:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_16_writeState,r1
	push	r1
	mov	5,r1
_Label_220:
	push	r0
	sub	r1,1,r1
	bne	_Label_220
	mov	116,r13		! source line 116
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! SEND STATEMENT...
	mov	117,r13		! source line 117
	mov	"\0\0SE",r10
!   _temp_168 = &_Global_printLock
	set	_Global_printLock,r1
	store	r1,[r14+-20]
!   Send message Lock
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! CALL STATEMENT...
!   Call the function
	mov	118,r13		! source line 118
	mov	"\0\0CA",r10
	call	_function_19_printChairPart
! CALL STATEMENT...
!   _temp_169 = _StringConst_12
	set	_StringConst_12,r1
	store	r1,[r14+-16]
!   Prepare Argument: offset=8  value=_temp_169  sizeInBytes=4
	load	[r14+-16],r1
	store	r1,[r15+0]
!   Call the function
	mov	119,r13		! source line 119
	mov	"\0\0CE",r10
	call	print
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=number  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+0]
!   Prepare Argument: offset=12  value=state  sizeInBytes=4
	load	[r14+12],r1
	store	r1,[r15+4]
!   Call the function
	mov	120,r13		! source line 120
	mov	"\0\0CA",r10
	call	_function_17_writeOnlyState
! CALL STATEMENT...
!   Call the function
	mov	121,r13		! source line 121
	mov	"\0\0CA",r10
	call	_P_System_nl
! SEND STATEMENT...
	mov	122,r13		! source line 122
	mov	"\0\0SE",r10
!   _temp_170 = &_Global_printLock
	set	_Global_printLock,r1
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
	mov	122,r13		! source line 122
	mov	"\0\0RE",r10
	add	r15,24,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_16_writeState:
	.word	_sourceFileName
	.word	_Label_171
	.word	8		! total size of parameters
	.word	20		! frame size = 20
	.word	_Label_172
	.word	8
	.word	4
	.word	_Label_173
	.word	12
	.word	4
	.word	_Label_174
	.word	-12
	.word	4
	.word	_Label_175
	.word	-16
	.word	4
	.word	_Label_176
	.word	-20
	.word	4
	.word	0
_Label_171:
	.ascii	"writeState\0"
	.align
_Label_172:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_173:
	.byte	'I'
	.ascii	"state\0"
	.align
_Label_174:
	.byte	'?'
	.ascii	"_temp_170\0"
	.align
_Label_175:
	.byte	'?'
	.ascii	"_temp_169\0"
	.align
_Label_176:
	.byte	'?'
	.ascii	"_temp_168\0"
	.align
! 
! ===============  FUNCTION barber  ===============
! 
_function_15_barber:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_15_barber,r1
	push	r1
	mov	6,r1
_Label_221:
	push	r0
	sub	r1,1,r1
	bne	_Label_221
	mov	125,r13		! source line 125
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! WHILE STATEMENT...
	mov	126,r13		! source line 126
	mov	"\0\0WH",r10
_Label_177:
!	jmp	_Label_178
_Label_178:
	mov	126,r13		! source line 126
	mov	"\0\0WB",r10
! SEND STATEMENT...
	mov	127,r13		! source line 127
	mov	"\0\0SE",r10
!   _temp_180 = &_Global_customers
	set	_Global_customers,r1
	store	r1,[r14+-24]
!   Send message Down
	load	[r14+-24],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! SEND STATEMENT...
	mov	128,r13		! source line 128
	mov	"\0\0SE",r10
!   _temp_181 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	store	r1,[r14+-20]
!   Send message Lock
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! ASSIGNMENT STATEMENT...
	mov	129,r13		! source line 129
	mov	"\0\0AS",r10
!   _Global_waiting = _Global_waiting - 1		(int)
	set	_Global_waiting,r1
	load	[r1],r1
	mov	1,r2
	sub	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	_Global_waiting,r2
	store	r1,[r2]
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=1  sizeInBytes=1
	mov	1,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=-1  sizeInBytes=4
	mov	-1,r1
	store	r1,[r15+4]
!   Call the function
	mov	130,r13		! source line 130
	mov	"\0\0CA",r10
	call	_function_18_printServe
! SEND STATEMENT...
	mov	131,r13		! source line 131
	mov	"\0\0SE",r10
!   _temp_182 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	store	r1,[r14+-16]
!   Send message Unlock
	load	[r14+-16],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	132,r13		! source line 132
	mov	"\0\0SE",r10
!   _temp_183 = &_Global_barbers
	set	_Global_barbers,r1
	store	r1,[r14+-12]
!   Send message Up
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=40  sizeInBytes=4
	mov	40,r1
	store	r1,[r15+0]
!   Call the function
	mov	133,r13		! source line 133
	mov	"\0\0CA",r10
	call	_function_20_busyWait
! END WHILE...
	jmp	_Label_177
_Label_179:
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_15_barber:
	.word	_sourceFileName
	.word	_Label_184
	.word	4		! total size of parameters
	.word	24		! frame size = 24
	.word	_Label_185
	.word	8
	.word	4
	.word	_Label_186
	.word	-12
	.word	4
	.word	_Label_187
	.word	-16
	.word	4
	.word	_Label_188
	.word	-20
	.word	4
	.word	_Label_189
	.word	-24
	.word	4
	.word	0
_Label_184:
	.ascii	"barber\0"
	.align
_Label_185:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_186:
	.byte	'?'
	.ascii	"_temp_183\0"
	.align
_Label_187:
	.byte	'?'
	.ascii	"_temp_182\0"
	.align
_Label_188:
	.byte	'?'
	.ascii	"_temp_181\0"
	.align
_Label_189:
	.byte	'?'
	.ascii	"_temp_180\0"
	.align
! 
! ===============  FUNCTION multCustomer  ===============
! 
_function_14_multCustomer:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_14_multCustomer,r1
	push	r1
	mov	2,r1
_Label_222:
	push	r0
	sub	r1,1,r1
	bne	_Label_222
	mov	139,r13		! source line 139
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! ASSIGNMENT STATEMENT...
	mov	141,r13		! source line 141
	mov	"\0\0AS",r10
!   i = 0		(4 bytes)
	mov	0,r1
	store	r1,[r14+-12]
! WHILE STATEMENT...
	mov	141,r13		! source line 141
	mov	"\0\0WH",r10
_Label_190:
!   if i >= 20 then goto _Label_192		(int)
	load	[r14+-12],r1
	mov	20,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_192
!	jmp	_Label_191
_Label_191:
	mov	141,r13		! source line 141
	mov	"\0\0WB",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=number  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+0]
!   Call the function
	mov	142,r13		! source line 142
	mov	"\0\0CA",r10
	call	_function_13_customer
! ASSIGNMENT STATEMENT...
	mov	141,r13		! source line 141
	mov	"\0\0AS",r10
!   i = i + 1		(int)
	load	[r14+-12],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	store	r1,[r14+-12]
! END WHILE...
	jmp	_Label_190
_Label_192:
! RETURN STATEMENT...
	mov	141,r13		! source line 141
	mov	"\0\0RE",r10
	add	r15,12,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_14_multCustomer:
	.word	_sourceFileName
	.word	_Label_193
	.word	4		! total size of parameters
	.word	8		! frame size = 8
	.word	_Label_194
	.word	8
	.word	4
	.word	_Label_195
	.word	-12
	.word	4
	.word	0
_Label_193:
	.ascii	"multCustomer\0"
	.align
_Label_194:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_195:
	.byte	'I'
	.ascii	"i\0"
	.align
! 
! ===============  FUNCTION customer  ===============
! 
_function_13_customer:
	push	r14
	mov	r15,r14
	push	r13
	set	_RoutineDescriptor__function_13_customer,r1
	push	r1
	mov	7,r1
_Label_223:
	push	r0
	sub	r1,1,r1
	bne	_Label_223
	mov	146,r13		! source line 146
	mov	"\0\0FU",r10
! VARIABLE INITIALIZATION...
! SEND STATEMENT...
	mov	148,r13		! source line 148
	mov	"\0\0SE",r10
!   _temp_196 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	store	r1,[r14+-28]
!   Send message Lock
	load	[r14+-28],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! IF STATEMENT...
	mov	150,r13		! source line 150
	mov	"\0\0IF",r10
!   if _Global_waiting >= 5 then goto _Label_198		(int)
	set	_Global_waiting,r1
	load	[r1],r1
	mov	5,r2
	cmp	r1,r2
	bvs	_runtimeErrorOverflow
	bge	_Label_198
!	jmp	_Label_197
_Label_197:
! THEN...
	mov	151,r13		! source line 151
	mov	"\0\0TN",r10
! ASSIGNMENT STATEMENT...
	mov	151,r13		! source line 151
	mov	"\0\0AS",r10
!   _Global_waiting = _Global_waiting + 1		(int)
	set	_Global_waiting,r1
	load	[r1],r1
	mov	1,r2
	add	r1,r2,r1
	bvs	_runtimeErrorOverflow
	set	_Global_waiting,r2
	store	r1,[r2]
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=number  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+0]
!   Prepare Argument: offset=12  value=2  sizeInBytes=4
	mov	2,r1
	store	r1,[r15+4]
!   Call the function
	mov	152,r13		! source line 152
	mov	"\0\0CA",r10
	call	_function_16_writeState
! SEND STATEMENT...
	mov	153,r13		! source line 153
	mov	"\0\0SE",r10
!   _temp_199 = &_Global_customers
	set	_Global_customers,r1
	store	r1,[r14+-24]
!   Send message Up
	load	[r14+-24],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	154,r13		! source line 154
	mov	"\0\0SE",r10
!   _temp_200 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	store	r1,[r14+-20]
!   Send message Unlock
	load	[r14+-20],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! SEND STATEMENT...
	mov	155,r13		! source line 155
	mov	"\0\0SE",r10
!   _temp_201 = &_Global_barbers
	set	_Global_barbers,r1
	store	r1,[r14+-16]
!   Send message Down
	load	[r14+-16],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,8,r2
	call	r2
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=0  sizeInBytes=1
	mov	0,r1
	storeb	r1,[r15+0]
!   Prepare Argument: offset=12  value=number  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+4]
!   Call the function
	mov	157,r13		! source line 157
	mov	"\0\0CA",r10
	call	_function_18_printServe
	jmp	_Label_202
_Label_198:
! ELSE...
	mov	159,r13		! source line 159
	mov	"\0\0EL",r10
! CALL STATEMENT...
!   Prepare Argument: offset=8  value=number  sizeInBytes=4
	load	[r14+8],r1
	store	r1,[r15+0]
!   Prepare Argument: offset=12  value=5  sizeInBytes=4
	mov	5,r1
	store	r1,[r15+4]
!   Call the function
	mov	159,r13		! source line 159
	mov	"\0\0CA",r10
	call	_function_16_writeState
! SEND STATEMENT...
	mov	160,r13		! source line 160
	mov	"\0\0SE",r10
!   _temp_203 = &_Global_seatsLock
	set	_Global_seatsLock,r1
	store	r1,[r14+-12]
!   Send message Unlock
	load	[r14+-12],r1
	load	[r1],r2
	cmp	r2,0
	be	 _runtimeErrorUninitializedObject
	store	r1,[r15]
	add	r2,12,r2
	call	r2
! END IF...
_Label_202:
! RETURN STATEMENT...
	mov	150,r13		! source line 150
	mov	"\0\0RE",r10
	add	r15,32,r15
	pop	r13
	pop	r14
	ret
! 
! Routine Descriptor
! 
_RoutineDescriptor__function_13_customer:
	.word	_sourceFileName
	.word	_Label_204
	.word	4		! total size of parameters
	.word	28		! frame size = 28
	.word	_Label_205
	.word	8
	.word	4
	.word	_Label_206
	.word	-12
	.word	4
	.word	_Label_207
	.word	-16
	.word	4
	.word	_Label_208
	.word	-20
	.word	4
	.word	_Label_209
	.word	-24
	.word	4
	.word	_Label_210
	.word	-28
	.word	4
	.word	0
_Label_204:
	.ascii	"customer\0"
	.align
_Label_205:
	.byte	'I'
	.ascii	"number\0"
	.align
_Label_206:
	.byte	'?'
	.ascii	"_temp_203\0"
	.align
_Label_207:
	.byte	'?'
	.ascii	"_temp_201\0"
	.align
_Label_208:
	.byte	'?'
	.ascii	"_temp_200\0"
	.align
_Label_209:
	.byte	'?'
	.ascii	"_temp_199\0"
	.align
_Label_210:
	.byte	'?'
	.ascii	"_temp_196\0"
	.align
