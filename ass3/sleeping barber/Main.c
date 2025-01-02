code Main

  -- OS Class: Project 3
  --
  -- 402110638
  --

  -- barberProblem
  var
	customers: Semaphore
	barbers: Semaphore
	seatsLock: Mutex
	waiting: int
	printLock: Mutex -- so we don't get lines broken in half

  const
	CHAIRS = 5 -- number of empty chairs
	CUSTOMERS = 10
	CUTS = 20 -- number of cuts each customer gets

  function main()
	var
	  barberThread: Thread
	  customerThreads: array [CUSTOMERS] of Thread
	  i: int -- this variable embodies my hate for kpl
	  mf: ptr to array of char
	--
	InitializeScheduler()
	customers = new Semaphore
	customers.Init(0)
	barbers = new Semaphore
	barbers.Init(0)
	seatsLock = new Mutex
	seatsLock.Init()
	waiting = 0
	printLock = new Mutex
	printLock.Init()
	-- printing part (I didn't really want to create a new function)
	printLock.Lock()
		for(i = 0; i < CHAIRS+1; i = i+1) -- magic bul*shit
			printChar(' ')
		endFor
		print("Barber  ")
		for(i = 0; i < CUSTOMERS; i = i+1)
			printInt(i%10) printChar(' ')
		endFor
		nl()
	printLock.Unlock()
	--
	barberThread = new Thread
	barberThread.Init("barber")
	barberThread.Fork(barber, 0)
	customerThreads = new array of Thread {CUSTOMERS of new Thread}
	for(i = 0; i < CUSTOMERS; i = i+1)
		mf = "Thread xx"
		mf[7] = intToChar('0' + (i/10)%10)
		mf[8] = intToChar('0' + i%10)
		customerThreads[i].Init(mf)
		customerThreads[i].Fork(multCustomer, i)
	endFor
	ThreadFinish()
    endFunction

  function busyWait(i: int)
	for(; i > 0; i = i-1)
		-- none
	endFor
    endFunction

  function printChairPart() -- assuming it's called in locked section
	var i: int
	for(i = 0; i < CHAIRS; i = i+1)
		if(i < waiting)
			printChar('X')
		else
			printChar('-')
		endIf
	endFor
	printChar(' ')
    endFunction

  function printServe(start: bool, number: int)
	printLock.Lock()
	printChairPart()
	if start
		print(" start  \n")
	else
		print(" end    ")
		writeOnlyState(number, Finish)
		nl()
	endIf
	printLock.Unlock()
  endFunction 

  enum Enter, Sit, Begin, Finish, Leave

  function writeOnlyState(number: int, state: int)
	var i: int
	for(i = 0; i < number; i = i+1)
		print("  ")
	endFor
	switch state
	  case Enter:
	    print("E ") break
	  case Sit:
	    print("S ") break
	  case Begin:
	    print("B ") break
	  case Finish:
	    print("F ") break
	  case Leave:
	    print("L ") break
	endSwitch
    endFunction

  function writeState(number: int, state: int)
	printLock.Lock()
	printChairPart()
	print("        ")
	writeOnlyState(number, state)
	nl()
	printLock.Unlock()
    endFunction

  function barber(number: int)
	while(true)
		customers.Down()
		seatsLock.Lock()
		waiting  = waiting - 1
		printServe(true, -1)
		seatsLock.Unlock()
		barbers.Up()
		busyWait(40) -- simulate cutting and shit
	endWhile
    endFunction

  -- the same customer running many times instead of once
  -- the reason for this shenanigans is that it was recommended by the assignment statement
  function multCustomer(number: int)
	var i: int
	for(i = 0; i < CUTS; i = i+1)
		customer(number)
	endFor
    endFunction

  function customer(number: int)
	-- print("in customer ") printInt(number) nl()
	seatsLock.Lock()
	-- writeState(number, Enter)
	if waiting < CHAIRS
		waiting = waiting + 1
		writeState(number, Sit)
		customers.Up()
		seatsLock.Unlock()
		barbers.Down()
		-- barber is ready and probably has finished the serving
		printServe(false, number)
	else
		writeState(number, Leave)
		seatsLock.Unlock()
	endIf
    endFunction

endCode
