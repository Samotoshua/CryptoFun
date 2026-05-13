section .text
global _calculate_sum
global calculate_sum

_calculate_sum:
calculate_sum:
    push ebp
    mov ebp, esp
    
    push ebx            
    push esi
    push edi

    mov esi, [ebp+8]    
    mov edx, [ebp+12]   

    mov ebx, 0          
    mov edi, -1         
    mov ecx, 1          

.loop_start:
    cmp edx, 0          
    jle .loop_end       

    mov eax, [esi]      

    test ecx, 1         
    jz .is_even

.is_odd:
    cmp eax, ebx        
    jle .next_iter
    mov ebx, eax        
    jmp .next_iter

.is_even:
    cmp edi, -1         
    je .set_first_even
    cmp eax, edi        
    jge .next_iter
.set_first_even:
    mov edi, eax        

.next_iter:
    add esi, 4          
    inc ecx             
    dec edx             
    jmp .loop_start

.loop_end:
    cmp edi, -1         
    jne .calc_sum
    mov edi, 0          

.calc_sum:
    mov eax, ebx        
    add eax, edi        

    pop edi
    pop esi
    pop ebx
    pop ebp
    ret