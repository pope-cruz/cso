.global findPaymentsSum
findPaymentsSum:
push %rbp
    mov %rsp, %rbp
    mov $0, %rcx
    xor %rax, %rax
lol:
    cmp %rsi, %rcx
    jge done
    mov 8(%rdi, %rcx, 4), %rdx
    add %rdx, %rax
    inc %rcx
    jmp lol
done:
    pop %rbp
    ret
.section .note.GNU-stack,"",@progbits