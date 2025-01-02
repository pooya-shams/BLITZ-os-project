code Diamond

function repeat(c: char, a: int)
	for(a = a; a > 0; a = a-1)
		printChar(c)
	endFor
endFunction

function drawUpTri(n: int)
	var i: int
	for(i = 0; i < n; i = i+1)
		repeat(' ', n-1-i)
		repeat('*', i*2+1)
		nl()
	endFor
endFunction

function drawDownTri(n: int)
	var i: int
	for(i = 0; i < n; i = i+1)
		repeat(' ', i+1)
		repeat('*', (n-i)*2-1)
		nl()
	endFor
endFunction

function drawTri(n: int)
	var c: int = n / 2
	drawUpTri(c+1)
	drawDownTri(c)
endFunction

function main()
	var n: int
	--
	n = InputInt()
	if n % 2 != 1 || n < 1
		print("bad input. must be odd and more than 0")
		RuntimeExit()
		return
	endIf
	drawTri(n)
	--
endFunction

endCode
