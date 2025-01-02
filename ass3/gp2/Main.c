code Main

  -- OS Class: Project 3
  --
  -- 402110638
  --
  -- this is the second and IMHO better solution


  enum Req, Ret, Got

  behavior ParlorMonitor
	method Init(dc: int)
		self.lock = new Mutex
		self.lock.Init()
		waitingThreads = new List [Pair]
		self.dice = dc
	endMethod

	method Print (name: String, tp: int, count: int)
	print (name)
	switch tp
	case Req:
		print(" requested ") break
	case Ret:
		print(" returned ") break
	case Got:
		print(" got ") break
	endSwitch
	printInt (count) print(" dice") nl ()
	print ("------------------------------Number of dice now avail = ")
	printInt (dice) nl ()
	endMethod

	method MakePair(req: int) returns ptr to Pair
		var p: ptr to Pair
		p = alloc Pair
		p.trd = currentThread
		p.req = req
		return p
	endMethod

	method TestFirst() returns bool -- should be called in a locked state
		var p: ptr to Pair
		    oldIntStat: int
		    ans: bool
		ans = false
		oldIntStat = SetInterruptsTo(DISABLED)
		p = waitingThreads.first
		if p != null && p.req <= dice
			p = waitingThreads.Remove()
			dice = dice - p.req
			ans = true
			self.Print(p.trd.name, Got, p.req)
			p.trd.status = READY
			readyList.AddToEnd(p.trd)
		endIf
		oldIntStat = SetInterruptsTo(oldIntStat)
		return ans
	endMethod

	method TestALot()
		while(self.TestFirst())
			-- just checking if there is still another thread to test
		endWhile
	endMethod

	method Request(req: int)
		var
		    oldIntStat: int
		self.lock.Lock()
		oldIntStat = SetInterruptsTo(DISABLED)
		self.Print(currentThread.name, Req, req)
		waitingThreads.AddToEnd(self.MakePair(req))
		self.TestALot()
		self.lock.Unlock()
		currentThread.Sleep()
		oldIntStat = SetInterruptsTo(oldIntStat)
	endMethod

	method Return(req: int)
		self.lock.Lock()
		dice = dice + req
		self.Print(currentThread.name, Ret, req)
		self.TestALot()
		self.lock.Unlock()
	endMethod
  endBehavior

-----------------------------  Main  ---------------------------------

var
	Game: ParlorMonitor
const
	PLAYS = 5

  function groupJob(reqs: int)
	var i: int = 0
	for(i = 0; i < PLAYS; i = i+1)
		Game.Request(reqs)
		currentThread.Yield()
		Game.Return(reqs)
		currentThread.Yield()
	endFor
    endFunction

  function gamingParlor()
	var TA, TB, TC, TD, TE, TF, TG, TH: Thread
	Game = new ParlorMonitor Game.Init(8)
	TA = new Thread TA.Init("A")
	TB = new Thread TB.Init("B")
	TC = new Thread TC.Init("C")
	TD = new Thread TD.Init("D")
	TE = new Thread TE.Init("E")
	TF = new Thread TF.Init("F")
	TG = new Thread TG.Init("G")
	TH = new Thread TH.Init("H")
	----------
	TA.Fork(groupJob, 4)
	TB.Fork(groupJob, 4)
	TC.Fork(groupJob, 5)
	TD.Fork(groupJob, 5)
	TE.Fork(groupJob, 2)
	TF.Fork(groupJob, 2)
	TG.Fork(groupJob, 1)
	TH.Fork(groupJob, 1)
    endFunction

  function main ()
	InitializeScheduler()
	gamingParlor()
	ThreadFinish()
    endFunction

endCode
