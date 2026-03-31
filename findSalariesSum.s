.global findSalariesSum
findSalariesSum:
    push %rbp
    mov %rsp, %rbp
    mov $0, %rcx
    xor %rax, %rax
lol:
    cmp %esi, %ecx
    jge done
    imul $12, %rcx, %rdx
    mov 8(%rdi, %rdx, 1), %edx
    add %rdx, %rax
    inc %rcx
    jmp lol
done:
    pop %rbp
    ret

.section .note.GNU-stack,"",@progbits