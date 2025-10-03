%include "helpers.inc"
%include "glfw.asm"

section .data
    window.title db "Snake Game", 0
    grid.size equ 20 ; 20x20 rect
    window.ptr dq 0      ; pointer to GLFW window
    window.width equ grid.size * grid.size
    window.height equ grid.size * grid.size

section .text
    global _start:
_start:
    ; Initialize GLFW
    GLFW_INIT .glfw_init_success, glfw_init_fail   ; in loop .glfw_init_success now
    ; Create window
    .glfw_init_success:
        CREATE_WINDOW window.width, window.height, window.title
        mov [window.ptr], rax
        cmp rax, 0
        je window_create_fail

        extern glfwMakeContextCurrent
        mov rdi, rax
        call glfwMakeContextCurrent

        jmp window_create_success

; Probably main loop here
window_create_success:
    string w_sucess, "Snake window created successfully!"
    print w_sucess

main_loop:
    shouldclose exit_success
    SWAP_BUFFERS
    POLL_EVENTS
    jmp main_loop

exit_success:
    mov rax, 60
    xor rdi, rdi
    syscall

; errors
glfw_init_fail:
    fatal "Failed to initialize GLFW"

window_create_fail:
    fatal "Failed to create window"