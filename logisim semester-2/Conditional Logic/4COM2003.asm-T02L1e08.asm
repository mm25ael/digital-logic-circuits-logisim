asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

	ldi r0, y
    ld  r0, r1
    add r1, r1          

    ldi r0, x
    ld  r0, r2          
    move r2, r3         
    add  r2, r2         
    add  r3, r2         
    neg  r2             

    cmp r1, r2
    bmi ifpart

    ldi r0, y
    ld  r0, r1       
    ldi r0, z
    ld  r0, r2         

    sub r1, r2          

    ldi r3, ans
    st  r3, r2
    br  finished

ifpart:
    ldi r0, x
    ld  r0, r1          
    ldi r0, y
    ld  r0, r2          
    add r2, r1          

    ldi r3, ans
    st  r3, r1

finished:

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
# (different bit-strings placed at addresses x and y)
# ---------------------------------------------------------------------

INPUTS>
x:    dc -1    # replace these numbers by your choice
y:    dc -2     # of integers for testing purposes
z:    dc 6
ENDINPUTS>

ans:  ds 1     # one byte reserved for the result
end


