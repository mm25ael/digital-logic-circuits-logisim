asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

    ldi r0, n
    ld  r0, r1
    ldi r0, values
push_loop:
    ld  r0, r2
    push r2
    inc r0
    dec r1
    bne push_loop
    ldi r0, n
    ld  r0, r1
    ldi r0, values
pop_loop:
    pop r2
    st  r0, r2
    inc r0
    dec r1
    bne pop_loop

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0,values  # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different integers placed at addresses x and y)
# ---------------------------------------------------------------------

INPUTS>
n:        dc 7
values:   dc 33,9,12,4,51,17,123    # replace these with your choice
ds 8   # DO NOT CHANGE THIS LINE, reserving space for the robot
ENDINPUTS>

end


