# Contoh I Type: jumlah kelipatan 3 dari 3 sampai 18
.text
.globl main
main:
    addi $t0, $zero, 3       # bilangan pertama
    addi $t1, $zero, 18      # batas inklusif
    addi $s0, $zero, 0       # akumulator
ulang:
    add  $s0, $s0, $t0      # R: jumlah += kelipatan saat ini
    addi $t0, $t0, 3         # maju ke kelipatan tiga berikutnya
    slt  $t2, $t1, $t0       # 1 jika pencacah sudah melebihi 18
    beq  $t2, $zero, ulang   # ulangi jika belum melewati batas
    addi $v0, $zero, 10
    syscall
