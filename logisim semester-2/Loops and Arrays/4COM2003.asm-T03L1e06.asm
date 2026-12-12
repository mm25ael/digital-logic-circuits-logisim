asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

	ldi r1, content
    ldi r0, length
    ld  r0, r2
    ldi r0, 0

    ldi r3, poscount
    st  r3, r0

    ldi r3, negcount
    st  r3, r0

    ldi r3, zerocount
    st  r3, r0

loop:
    ldi r0, 0
    cmp r2, r0
    bz  finished
    ld  r1, r0
    ldi r3, 0
    cmp r0, r3
    bz  is_zero

    bmi is_negative

is_positive:
    ldi r3, poscount
    ld  r3, r0
    ldi r3, 1
    add r3, r0
    ldi r3, poscount
    st  r3, r0
    br  next_item

is_negative:
    ldi r3, negcount
    ld  r3, r0
    ldi r3, 1
    add r3, r0
    ldi r3, negcount
    st  r3, r0
    br  next_item

is_zero:
    ldi r3, zerocount
    ld  r3, r0
    ldi r3, 1
    add r3, r0
    ldi r3, zerocount
    st  r3, r0

next_item:
    ldi r0, 1
    add r0, r1

    ldi r0, -1
    add r0, r2

    br  loop

finished:

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, poscount  # Loads the start address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different arrays of numbers)
# ---------------------------------------------------------------------

INPUTS>
length:  dc 10          # the length of the array (between 1 and 10)
content: dc 2, 0, -3, 4, -9, 0, 7, 88, -92, 18
ENDINPUTS>
poscount: ds 1 # 1 byte each for the three result values
negcount: ds 1
zerocount: ds 1
end


