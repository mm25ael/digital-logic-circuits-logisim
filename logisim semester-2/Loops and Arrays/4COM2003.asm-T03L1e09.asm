asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------
	
    ldi r0, n
    ld  r0, r1

    ldi r0, content
    ld  r0, r2

max_loop:
    dec r1
    beq max_done

    inc r0
    ld  r0, r3

    cmp r3, r2
    ble max_skip
    move r3, r2

max_skip:
    br  max_loop

max_done:
    ldi r0, max
    st  r0, r2

    ldi r0, n
    ld  r0, r1

    ldi r0, content
    ld  r0, r2

min_loop:
    dec r1
    beq min_done

    inc r0
    ld  r0, r3

    cmp r3, r2
    bge min_skip
    move r3, r2

min_skip:
    br  min_loop

min_done:
    ldi r0, min
    st  r0, r2
# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, min  # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different arrays of numbers)
# ---------------------------------------------------------------------

INPUTS>
n:           dc 10       # replace these with your choice
content: dc 2, 0, -3, 4, -9, 0, 7, 88, -92, 18    # of integers for testing
ENDINPUTS>

min:   ds 1
max: ds 1

end


