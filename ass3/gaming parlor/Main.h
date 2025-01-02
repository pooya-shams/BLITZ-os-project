header Main

  uses System, Thread, Synch

  class ParlorMonitor
  superclass Object
  	fields
		dice: int
		lock: Mutex
		head: Condition -- queue for waiting until we have enough dice
		queue: Condition -- queue for waiting until someone calls us
		qusz: int -- size of the same queue
	methods
		Init(dc: int)
		Print(tp: int, count: int)
		Request(req: int)
		Return(req: int)
  endClass

  functions
    main ()

endHeader
