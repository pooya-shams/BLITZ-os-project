code Triangle

function max(a, b, c: int) returns int
	if b > a
		a = b
	endIf
	if c > a
		a = c
	endIf
	return a
endFunction

function main()
	var a, b, c: int
		m, s: int
	a = InputInt()
	b = InputInt()
	c = InputInt()
	m = max(a, b, c)
	s = a+b+c - m
	if m < s
		print("Yes\n")
	else
		print("No\n")
	endIf
endFunction


endCode
