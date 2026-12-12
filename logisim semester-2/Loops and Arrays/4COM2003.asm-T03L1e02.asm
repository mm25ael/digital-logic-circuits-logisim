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
    cmp r1, r2
    blo finished

    move r2, r0         
    sub  r1, r0         
    move r0, r1         

    ldi r0, 1
    add r0, r3

    br  loop

finished:
    ldi r0, quot
    st  r0, r3

    ldi r0, remain
    st  r0, r1


# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, quot 
    halt          

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different unsigned numbers placed at addresses x and y)
# ---------------------------------------------------------------------

INPUTS>
x:      dc 10   # replace these with your choice
y:      dc 5    # of unsigned numbers for testing
ENDINPUTS>

quot:   ds 1    # one byte reserved for the quotient
remain: ds 1    # one byte reserved for the remainder
end


