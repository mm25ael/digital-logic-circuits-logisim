asect  0x00
# =================================
# LEAVE THIS PART OF THE FILE ALONE
# Do not change the main program. It will be used to test
# your subroutine.

 ldi r0, a
 ld  r0, r0
 ldi r1, b
 ld  r1, r1

 jsr add8giving16

 pushall
 ldsa r0,0
 halt

# =================================
# DATA GOES BELOW
# We have set this up for you, but you will need to test your subroutine by
# compiling and running it several times with different input data values
# (different integers placed at address a)
# ---------------------------------------------------------------------

INPUTS>
a:     dc 200
b:     dc 100
ENDINPUTS>

# =================================
# INSERT YOUR CODE BELOW
# Do not include a halt instruction: that has been done already
# ---------------------------------------------------------------------

add8giving16:
    push r2
    push r3
    ldi  r2, 0
    add  r1, r0
    bcc  nocarry
    ldi  r2, 1
nocarry:
    move r2, r1
    pop  r3
    pop  r2
    rts

end


