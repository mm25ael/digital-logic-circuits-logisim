asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------
	ldi r3, length
    ld  r3, r1
    ldi r0, content
findlast:
    dec r1
    beq setup
    inc r0
    br  findlast
setup:
    ldi r3, length
    ld  r3, r1
    ldi r2, reversed
c_loop:
    ld  r0, r3
    st  r2, r3
    dec r0
    inc r2
    dec r1
    beq finished
    br  c_loop
finished:

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, reversed  # Loads the start address of your result into r0 for the robot
    halt          # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different arrays of numbers)
# ---------------------------------------------------------------------

INPUTS>
length:  dc 10  # the length of the array (between 1 and 10)
content: dc 2, 0, -3, 4, -9, 0, 7, 88, -92, 18
ENDINPUTS>
reversed: ds 10      # the reersed array
end


