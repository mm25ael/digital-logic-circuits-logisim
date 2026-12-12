#--------------- DO NOT CHANGE THIS -------------------------
asect 0x00                                                  #|
	run caller

asect 0x02                                                  #|
inputs>
#------------------------------------------------------------
# Initial values (replace them by your choice for testing)
a:	dc 12
b:	dc 7
#--------------- DO NOT CHANGE THIS -------------------------
endinputs>

asect 0x20
res:	ds 1 # space for the result
	dc lcm
caller:
	dc  0xd2,0xef,0xd3,0x21,0xbf,0xc3,0xd0,0x02,0xb0,0xd1,0x03
	dc  0xb5,0xda,0xd0,0x20,0xa1,0x88,0xd1,0x21,0xb5,0x77,0xe1
	dc  0x42,0xd1,0xef,0x76,0xe1,0x42,0xd2,0x46,0xa2,0xd4,0xd2
	dc  0x50,0xa2,0xd4,0x73,0x75,0x62,0x20,0x63,0x6c,0x65,0x61
	dc  0x6e,0x00,0x73,0x75,0x62,0x20,0x64,0x69,0x72,0x74,0x79
	dc  0x00
	halt                                                #|

asect 0x50                                                  #|

asect 0x60                                                  #|
#------------------------------------------------------------

# `clean' subroutine: lcm(r0, r1) -> r1
lcm:
  # YOUR CODE STARTS HERE
    push r2
    push r3
    move r0, r2
    move r1, r3
loop:
    cmp  r2, r3
    bz   done
    bmi  add_x
    add  r1, r3
    br   loop
add_x:
    add  r0, r2
    br   loop
done:
    move r2, r1
    pop  r3
    pop  r2
  rts
end

