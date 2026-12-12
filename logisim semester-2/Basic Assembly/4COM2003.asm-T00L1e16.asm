asect  0x00

# =================================
# INSERT YOUR CODE BELOW
# Executable instructions only
# No dc or ds pseudo-instructions
# Do not include a halt instruction: that has been done already (below)
# ---------------------------------------------------------------------

ldi r0, 0x20    # Load address of 'a' into r0
    ld  r0, r1      # r1 = mem[0x20]
    ldi r0, 0x21    # Load address of 'b' into r0
    ld  r0, r2      # r2 = mem[0x21]
    or  r1, r2      # r2 = r1 OR r2 (Result stored in r2)
    ldi r0, 0x22    # Load address of 'c' (0x22) into r0
    st  r0, r2

# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the next two instructions: they must be the last two
# instructions executed by your program.
    ldi r0, c    # Loads the address of your result into r0 for the robot
    halt         # Brings execution to a halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your program by
# compiling and running it several times with different input data values
# (different bit-strings placed at addresses a and b)
# ---------------------------------------------------------------------

asect 0x20
INPUTS>
a:
  dc 0b10001011    # Input data (for testing) should be in this memory cell
b:
  dc 0b10100110    # Input data (for testing) should be in this memory cell
ENDINPUTS>

c:
  ds 1     # This memory cell is where the output will end up
end


