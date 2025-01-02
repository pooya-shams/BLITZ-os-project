code decimal


function readInDecimal() returns int
	var c:char
		ret:int = 0
	c = getChar()
	while c != 32 && c != 10 && c != 0
		ret = (ret*10) + (c-'0')
		c = getChar()
	endWhile

	return ret
endFunction

function printInBinary(n: int)
endFunction

function main()
	var n:int = InputInt()
	printInt(n)
endFunction

endCode
