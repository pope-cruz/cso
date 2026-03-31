.global compareAges
compareAges:
    push %rbp
    mov 4(%rdi), %rcx # set the values from what was given by the function to rcx and rdx
    mov 4(%rsi), %rdx
    cmp %rcx, %rdx # compares the two values
    je eq # checks if they are equal
ne:
    mov $0, %rax # not equal, set the value to 0 and return
    pop %rbp
    ret
eq:
    mov $1, %rax # equal, set the value to 1 and return
    pop %rbp
    ret

.section .note.GNU-stack,"",@progbits