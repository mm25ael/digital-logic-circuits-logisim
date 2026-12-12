asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

	ldi r0, a
	ld r0, r1
	
	ldi r0, b
	ld r0, r2
	
	cmp r1, r2
	
	bgt a_is_greater
	
	move r2, r1
	
a_is_greater:
	ldi r0, addr
	st r0, r1


# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, addr  # Loads the address of your result into r0 for the robot
    halt          # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different bit-strings placed at addresses a and b)
# ---------------------------------------------------------------------

INPUTS>
a:    dc 53      # replace these two numbers
b:    dc 120     # by your choice of integers
ENDINPUTS>

addr: ds 1      # one byte reserved for the result
end


