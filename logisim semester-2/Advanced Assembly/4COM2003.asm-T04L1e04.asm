	asect 0
	# WRITE YOUR CODE HERE

    ldi r0, a
    ld  r0, r0
    ldi r1, 3
    jsr absdiff
    add r1, r1
    push r1
    ldi r0, b
    ld  r0, r0
    ldi r1, -7
    jsr absdiff
    move r1, r2
    add  r1, r1
    add  r2, r1
    pop  r2
    add  r2, r1
    ldi r0, res
    st  r0, r1

	# at this point 'res' has the answer
	ldi   r0,res
	halt

inputs>
# Initial values (replace them by your choice for testing)
a:	dc 4
b:	dc 3
endinputs>
res:	ds 1 # space for the result


#--------------- DO NOT CHANGE THIS --------------------
asect 0x80
# `dirty' subroutine: absdiff(r0,r1) = |r0-r1| -> r1
absdiff:
	dc 0x31, 0xe5,0x84,0x85,0x8e,0x82,0x8b,0x83,0xd7
#-------------------------------------------------------
end


