.global sumOfPowers
sumOfPowers:
    push %rbp
    xor %rax, %rax # set the values of rax (final)
    mov $1, %rcx # set the initial pointer i

lol: # loop
    cmp %rcx, %rdi # check if rcx (pointer) hit rdi (highest int)
    jl done # end if done
    mov %rcx, %rdx # make the value of the pointer with another (power of 2)
    imul %rcx, %rdx # multiply
    add %rdx, %rax # add to total value
    inc %rcx # i++
    jmp lol #reiterate loop
done:
    pop %rbp
    ret
.section .note.GNU-stack,"",@progbits