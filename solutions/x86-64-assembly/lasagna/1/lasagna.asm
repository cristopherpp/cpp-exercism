; Everything that comes after a semicolon (;) is a comment

; Assembler-time constants may be defined using 'equ'
EXPECTED_MINUTES_IN_OVEN equ 40
PREPARATION_MINUTES_PER_LAYER equ 2

section .text

; You should implement functions in the .text section

; the global directive makes a function visible to the test files
global expected_minutes_in_oven
expected_minutes_in_oven:
    mov rax, EXPECTED_MINUTES_IN_OVEN       ; return 40
    ret

global remaining_minutes_in_oven
remaining_minutes_in_oven:
    ; rdi = actual_minutes_in_oven
    mov rax, EXPECTED_MINUTES_IN_OVEN
    sub rax, rdi                            ; rax = 40 - actual_minutes_in_oven
    ret

global preparation_time_in_minutes
preparation_time_in_minutes:
    ; rdi = number_of_layers
    mov rax, rdi
    imul rax, PREPARATION_MINUTES_PER_LAYER ; rax = layers * 2
    ret

global elapsed_time_in_minutes
elapsed_time_in_minutes:
    ; rdi = number_of_layers, rsi = actual_minutes_in_oven
    mov rax, rdi
    imul rax, PREPARATION_MINUTES_PER_LAYER ; rax = layers * 2
    add rax, rsi                            ; rax += actual_minutes_in_oven
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
