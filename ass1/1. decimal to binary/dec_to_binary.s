! small note: throughout this file r13 is usually used as the return value register

        .text
_entry:

PowerOnReset:
        jmp     main
TimerInterrupt:
        reti
DiskInterrupt:
        reti
SerialInterrupt:
        reti
HardwareFault:
        jmp     HardwareFault
IllegalInstruction:
        jmp     IllegalInstruction
ArithmeticException:
        jmp     ArithmeticException
AddressException:
        jmp     AddressException
PageInvalidException:
        jmp     PageInvalidException
PageReadonlyException:
        jmp     PageReadonlyException
PrivilegedInstruction:
        jmp     PrivilegedInstruction
AlignmentException:
        jmp     AlignmentException
ExceptionDuringInterrupt:
        jmp     ExceptionDuringInterrupt
SyscallTrap:
        jmp     SyscallTrap


!
! main - Repeat the following in an infinite loop:  Wait (in a busy loop)
!        until an input character is available.  Read it in.  Then wait
!        (in a busy loop) until the output is ready and write the character
!        to the output.
!
! r2 = character
! r3 = ptr to SERIAL_STAT word in the memory-mapped area.
! r4 = ptr to SERIAL_DATA word in the memory-mapped area.
! r5 = serial status word
!
main:
	set	STACK_START,r15	! Initialize the stack reg
	set	SERIAL_STAT,r3	! Initialize ptr to SERIAL_STAT word
	set	SERIAL_DATA,r4	! Initialize ptr to SERIAL_DATA word
	!
	mainloop:
	call read_int
	mov r13, r1
	call write_bin
	mov '\n', r1
	call write_a_char
	jmp mainloop


read_a_char: ! reads one character from I/O and returns it in the r13 register (there really isn't any calling convention for blitz)
	load	[r3], r5	! load the value of serial status into r5
	btst	1, r5		! check if it can be read
	be	read_a_char	! reuse the procedure label as start of a loop (loop if first bit of r5 was 1)
	load	[r4], r13
	ret


write_a_char: ! gets a character as input in r1 and writes it to I/O
	load	[r3], r5	! same as above
	btst	2, r5
	be	write_a_char	
	store	r1, [r4]
	ret

read_int: ! reads an int from I/O and returns it in r13
	mov	0, r1
	readint_loop_start:
	call	read_a_char
	cmp	r13, '\n'
	be readint_ret
	sub	r13, 48, r13 ! 48 is ascii of '0'
	mul	r1, 10, r1
	add	r1, r13, r1
	jmp	readint_loop_start
	readint_ret:
	mov	r1, r13
	ret

write_bin: ! takes an int input in r1 and writes it in binary to I/O
	mov r1, r6
	mov r1, r8
	mov 1, r7
	srl r8, 1, r8
	write_bin_find_len_loop:
	cmp r8, 0
	be write_bin_start_write_loop
	srl r8, 1, r8
	add r7, 1, r7
	jmp write_bin_find_len_loop
	write_bin_start_write_loop:
	sub r7, 1, r7
	srl r6, r7, r8
	and r8, 1, r8
	add r8, 48, r1 ! 48 is '0'
	call write_a_char
	cmp r7, 0
	bne write_bin_start_write_loop 
	ret


STACK_START	=	0x00ffff00
SERIAL_STAT	=	0x00ffff00
SERIAL_DATA	=	0x00ffff04
