# =========================================================
# DO NOT CHANGE ANYTHING BETWEEN HERE AND THE INPUTS SECTION

asect 0x00

ldi r0, a
ld  r0, r0
ldi r1, b
ld  r1, r1

jsr divide

pushall
ldsa r0,0
halt

# =========================================================

INPUTS>
a: dc 26
b: dc 4
ENDINPUTS>

asect 0x20  # Do not change this

divide:

# put your subroutine code here
    push r2
    push r3
    ldi  r2, 0
loop:
    cmp  r0, r1
    blo  done
    move r1, r3
    sub  r0, r3
    move r3, r0
    ldi  r3, 1
    add  r3, r2
    br   loop
done:
    move r2, r1
    pop  r3
    pop  r2
    rts
end

