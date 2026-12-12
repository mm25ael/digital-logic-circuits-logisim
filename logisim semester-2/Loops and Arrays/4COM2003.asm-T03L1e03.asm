asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

	ldi r1, 0          
    ldi r2, 0          
    ldi r3, 0          

loop:
    ldi r0, n
    ld  r0, r0       

    cmp r0, r1
    blo done           
    add r1, r2

    bcs overflow_happened

continue_loop:
    ldi r0, 1
    add r0, r1
    br  loop

overflow_happened:
    ldi r3, 1          
    br  continue_loop

done:
    ldi r0, 1
    cmp r3, r0
    bz  set_max
    br  store_results

set_max:
    ldi r2, 255

store_results:
    ldi r0, res
    st  r0, r2

    ldi r0, oflow
    st  r0, r3

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, res  # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different unsigned numbers placed at address n)
# ---------------------------------------------------------------------

INPUTS>
n:     dc 3    # replace this with your choice of unsigned number for testing
ENDINPUTS>

res:   ds 1    # one byte reserved for the (unsigned number) total
oflow: ds 1    # one byte to indicate whether or not an overflow has occurred
end


