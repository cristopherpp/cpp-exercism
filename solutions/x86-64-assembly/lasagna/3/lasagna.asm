global expected_minutes_in_oven, remaining_minutes_in_oven, preparation_time_in_minutes, elapsed_time_in_minutes
expected_minutes_in_oven: xor edi, edi
remaining_minutes_in_oven: neg rdi
    lea rax, [rdi + 40]
    ret
preparation_time_in_minutes: xor esi, esi
elapsed_time_in_minutes: lea rax, [rsi + rdi * 2]
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
