header Main

  uses System, Thread, Synch, List

  class Pair
  superclass Listable
  	fields
		trd: ptr to Thread
		req: int
  endClass

  class ParlorMonitor
  superclass Object
  	fields
		dice: int
		lock: Mutex
		waitingThreads: List[Pair]
	methods
		Init(dc: int)
		Print(name: String, tp: int, count: int)
		MakePair(req: int) returns ptr to Pair
		TestFirst() returns bool
		TestALot()
		Request(req: int)
		Return(req: int)
  endClass

  functions
    main ()

endHeader
