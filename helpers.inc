; only include once
%ifndef HELPERS_ASM
%define HELPERS_ASM

%macro pusha 0
    push rax
    push rcx
    push rdx
    push rbx
    push rbp
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15
%endmacro

%macro popa 0
    pop r15
    pop r14
    pop r13
    pop r12
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rbp
    pop rbx
    pop rdx
    pop rcx
    pop rax
%endmacro

%macro string 1-*
    section .data
    %1:
        %rep %0-1
            db %2
            %rotate 2
        %endrep
        db 10 ; newline
    %1.len equ $ - %1
    section .text
%endmacro

%macro print 1
    pusha
    mov rax, 1          ; syscall: write (use 1 for x86_64 Linux)
    mov rdi, 1          ; file descriptor: stdout
    mov rsi, %1         ; pointer to message
    mov rdx, %1.len     ; message length
    syscall
    popa
%endmacro

%macro fatal 1
    section .data
        %%fatalErrMsg: db "Fatal Error: ", %1, 10
        %%fatalLen equ $ - %%fatalErrMsg
    section .text
        pusha
        mov rax, 1
        mov rdi, 1
        mov rsi, %%fatalErrMsg
        mov rdx, %%fatalLen
        syscall
        mov rax, 60
        mov rdi, 1 ; exit code 1
        syscall
        popa
%endmacro

%macro exit 1
    pusha
    mov rax, 60         ; syscall: exit
    mov rdi, %1         ; exit code
    syscall
    popa
%endmacro

%endif