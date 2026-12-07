# Contoh R Type: operasi data paket dan perbandingan
.text
.globl main
main:
    addi $t0, $zero, 9       # masukan A = 9
    addi $t1, $zero, 4       # masukan B = 4
    addu $t2, $t0, $t1      # jumlah = 13
    subu $t3, $t0, $t1      # selisih = 5
    sll  $t4, $t1, 1        # B dikali 2 = 8
    xor  $t5, $t0, $t1      # XOR bit = 13
    slt  $t6, $t1, $t0      # 1 bila B lebih kecil dari A
    addu $t7, $t2, $t4      # nilai gabungan = 21
    addi $v0, $zero, 10
    syscall
