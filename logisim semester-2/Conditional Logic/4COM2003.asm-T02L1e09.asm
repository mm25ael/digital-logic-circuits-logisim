asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

	ldi r0, a
    ld  r0, r1          
    ldi r0, b
    ld  r0, r2          

    cmp r1, r2
    bmi check_a_c       
    bz  check_a_c       

check_b_c:
    ldi r0, c
    ld  r0, r3          # r3 = c
    cmp r2, r3
    bmi b_least         # if b < c, b is least
    bz  b_least         # if b = c, b is least
    br  c_least         # otherwise c is least

check_a_c:
    # Here a <= b, so check if a <= c
    ldi r0, c
    ld  r0, r3          # r3 = c
    cmp r1, r3
    bmi a_least         # if a < c, a is least
    bz  a_least         # if a = c, a is least
    br  c_least         # otherwise c is least

a_least:
    # sum = b + c
    ldi r0, b
    ld  r0, r1          # r1 = b
    ldi r0, c
    ld  r0, r2          # r2 = c
    add r2, r1          # r1 = b + c
    ldi r3, sum
    st  r3, r1
    br  finished

b_least:
    # sum = a + c
    ldi r0, a
    ld  r0, r1          # r1 = a
    ldi r0, c
    ld  r0, r2          # r2 = c
    add r2, r1          # r1 = a + c
    ldi r3, sum
    st  r3, r1
    br  finished

c_least:
    # sum = a + b
    ldi r0, a
    ld  r0, r1          # r1 = a
    ldi r0, b
    ld  r0, r2          # r2 = b
    add r2, r1          # r1 = a + b
    ldi r3, sum
    st  r3, r1

finished:


# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, sum  # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different integers placed at addresses a, b and c)
# ---------------------------------------------------------------------

INPUTS>
a:    dc -5    # replace these five numbers
b:    dc -2     # by your choice of integers
c:    dc -7     # for testing purposes
ENDINPUTS>

sum:  ds 1     # one byte reserved for the result
end


