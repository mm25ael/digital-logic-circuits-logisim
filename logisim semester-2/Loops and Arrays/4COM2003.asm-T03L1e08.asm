asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

    ldi r0, x
    ld  r0, r1
    ldi r0, y
    ld  r0, r2
    ldi r3, 0
loop:
    ldi r0, 0
    cmp r1, r0
    bz  finish
    bmi negativecase
positivecase:
    add r2, r3
    bvs overflow
    ldi r0, -1
    add r0, r1
    br  loop
negativecase:
    move r2, r0
    neg  r0
    bvs overflow
    add  r0, r3
    bvs overflow
    ldi r0, 1
    add r0, r1
    br  loop

finish:
    ldi r0, ans
    st  r0, r3
    ldi r0, 0
    ldi r2, oflow
    st  r2, r0
    br  done
overflow:
    ldi r0, ans
    ldi r1, 0xFF
    st  r0, r1
    ldi r0, 1
    ldi r2, oflow
    st  r2, r0
done:

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, ans  # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different unsigned numbers placed at addresses x and y)
# ---------------------------------------------------------------------

INPUTS>
x:     dc -10        # replace these with your choice
y:     dc 25    # of integers for testing
ENDINPUTS>

ans:   ds 1    # one byte reserved for the (unsigned number) product
oflow: ds 1

end


