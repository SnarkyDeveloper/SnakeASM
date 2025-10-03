; macros for glfw so snake isnt crowded
%include "helpers.inc"

%macro GLFW_INIT 2 ; success_label, fail_label
    extern glfwInit
    call glfwInit
    cmp eax, 0
    je %2
    jmp %1
    
%endmacro

%macro GLFW_TERMINATE 0
    extern glfwTerminate
    call glfwTerminate
%endmacro

%macro KEY_CALLBACK 2 ; window, function pointer (callback)
    ; rsi = key
    ; rcx = action
    extern glfwSetKeyCallback
    push rdx
    push rsi
    push rdi
    mov rdi, %1        ; window
    mov rsi, %2        ; function pointer
    call glfwSetKeyCallback
    pop rdi
    pop rsi
    pop rdx
%endmacro

%macro align 0
    sub rsp, 8          ; align stack to 16 bytes
%endmacro
%macro restore 0
    add rsp, 8          ; restore stack
%endmacro

%macro CREATE_WINDOW 3 ; width, height, title
    extern glfwCreateWindow
    push rdx
    push rsi
    push rdi
    align
    mov rdi, %1         ; width
    mov rsi, %2         ; height
    mov rdx, %3         ; title
    mov rcx, 0          ; monitor = NULL
    mov r8, 0           ; share = NULL
    call glfwCreateWindow
    restore
    pop rdi
    pop rsi
    pop rdx
%endmacro

%macro shouldclose 1 ; label to jmp to
    mov rdi, [window.ptr] ; load win ptr
    extern glfwWindowShouldClose
    call glfwWindowShouldClose
    cmp eax, 0
    jne %1
%endmacro

%macro SWAP_BUFFERS 0 
    mov rdi, [window.ptr] ; load win ptr
    extern glfwSwapBuffers
    call glfwSwapBuffers
%endmacro

%macro POLL_EVENTS 0
    extern glfwPollEvents
    call glfwPollEvents
%endmacro

%macro DRAW_PIXEL 5 ; up, right, red, green, blue
    ; TODO
%endmacro