code Main

  -- OS Class: Project 3
  --
  -- 402110638
  --


  enum Req, Ret, Got

  behavior ParlorMonitor
  	method Init(dc: int)
		self.lock = new Mutex
		self.lock.Init()
		self.head = new Condition
		self.head.Init()
		self.queue = new Condition
		self.queue.Init()
		self.dice = dc
		self.qusz = 0
	endMethod

	method Print (tp: int, count: int)
	print (currentThread.name)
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

	method Request(req: int)
		self.lock.Lock()
		self.Print(Req, req)
		qusz = qusz + 1
		-- if there is another group in the queue they will wake us up
		if qusz > 1
			queue.Wait(&lock)
		endIf
		-- we are now at the front of the queue
		-- if there is not enough dice the releasers will wake us up
		while dice < req
			head.Wait(&lock)
		endWhile
		dice = dice - req
		qusz = qusz - 1
		self.Print(Got, req)
		queue.Signal(&lock)
		self.lock.Unlock()
	endMethod

	method Return(req: int)
		self.lock.Lock()
		dice = dice + req
		self.Print(Ret, req)
		head.Signal(&lock)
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
