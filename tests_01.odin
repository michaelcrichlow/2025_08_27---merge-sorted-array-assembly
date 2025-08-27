package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    // buf := [6]u8{}
    // merge_sorted_array({1, 3, 5}, {2, 4, 6}, buf[:])
    // print(buf)

    // print(size_of(&buf))

    print(add_floats(2.5, 3.14))
    num : u8 = 255
    print(size_of(num))

    // OUTPUT:
    // [1, 2, 3, 4, 5, 6] 
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      132 ns
// Average Time in Optimized Build:   30 ns
merge_sorted_array :: proc(l, m: []u8, buffer: []u8) {
    i, j, k := 0, 0, 0

    // Merge while both arrays have elements
    for (i < len(l) && j < len(m)) {
        if l[i] < m[j] {
            buffer[k] = l[i]
            i += 1
        } else {
            buffer[k] = m[j]
            j += 1
        }
        k += 1
    }

    // Copy remaining elements from l
    for (i < len(l)) {
        buffer[k] = l[i]
        i += 1
        k += 1
    }

    // Copy remaining elements from m
    for (j < len(m)) {
        buffer[k] = m[j]
        j += 1
        k += 1
    }
}

add_floats :: proc "contextless" (a, b: f64) -> f64 {
    return a + b
}

/*
merge_sorted_array :: proc(l, m: []u8, buffer: []u8) {
    i, j, k := 0, 0, 0

test.merge_sorted_array:
    sub     rsp, 216              ; Allocate 216 bytes on the stack for local storage

    mov     QWORD PTR [rsp + 96], r9     ; Save r9 to stack at offset 96
    mov     QWORD PTR [rsp + 104], r8    ; Save r8 to stack at offset 104
    mov     QWORD PTR [rsp + 112], rcx   ; Save rcx to stack at offset 112
    mov     QWORD PTR [rsp + 120], rdx   ; Save rdx to stack at offset 120
    mov     QWORD PTR [rsp + 128], rsi   ; Save rsi to stack at offset 128
    mov     QWORD PTR [rsp + 136], rdi   ; Save rdi to stack at offset 136

    mov     rax, QWORD PTR [rsp + 104]   ; Load r8 (saved earlier) into rax
    mov     rcx, QWORD PTR [rsp + 96]    ; Load r9 (saved earlier) into rcx
    mov     rdx, QWORD PTR [rsp + 120]   ; Load rdx (saved earlier) into rdx
    mov     rsi, QWORD PTR [rsp + 112]   ; Load rcx (saved earlier) into rsi
    mov     rdi, QWORD PTR [rsp + 128]   ; Load rsi (saved earlier) into rdi
    mov     r8,  QWORD PTR [rsp + 136]   ; Load rdi (saved earlier) into r8

    mov     QWORD PTR [rsp + 200], r8    ; Store r8 (buffer pointer) at offset 200
    mov     QWORD PTR [rsp + 208], rdi   ; Store rdi (array m) at offset 208
    mov     QWORD PTR [rsp + 192], rsi   ; Store rsi (array l) at offset 192
    mov     QWORD PTR [rsp + 184], rdx   ; Store rdx (length of m) at offset 184
    mov     QWORD PTR [rsp + 176], rcx   ; Store rcx (length of l) at offset 176
    mov     QWORD PTR [rsp + 168], rax   ; Store rax (unused or extra arg) at offset 168

    mov     QWORD PTR [rsp + 160], 0     ; Initialize index i to 0
    mov     QWORD PTR [rsp + 152], 0     ; Initialize index j to 0
    mov     QWORD PTR [rsp + 144], 0     ; Initialize index k to 0

*/

/*
add_floats :: proc "contextless" (a, b: f64) -> f64 {
    return a + b
}

sub     rsp, 32                      ; Allocate 32 bytes of stack space
movsd   mmword ptr [rsp+0], xmm1     ; Store value from xmm1 at [rsp]
movsd   mmword ptr [rsp+8], xmm0     ; Store value from xmm0 at [rsp+8]

movsd   xmm1, mmword ptr [rsp+0]     ; Load value from [rsp] back into xmm1
movsd   xmm0, mmword ptr [rsp+8]     ; Load value from [rsp+8] back into xmm0
movsd   mmword ptr [rsp+24], xmm0    ; Store xmm0 at [rsp+24]
movsd   mmword ptr [rsp+16], xmm1    ; Store xmm1 at [rsp+16]
addsd   xmm0, xmm1                   ; Add xmm1 to xmm0 (scalar double-precision)
add     rsp, 32                      ; Restore stack pointer
ret                                  ; Return from function

*/
