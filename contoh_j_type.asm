# Contoh J Type: lompatan melewati blok yang tidak dipakai
.data
pesan: .asciiz "Kontrol alur tiba di tujuan J."
.text
.globl main
main:
    j tujuan                 # langsung pindah ke label tujuan
    addi $s0, $zero, 77      # baris ini dilewati oleh j
tujuan:
    addi $v0, $zero, 4       # layanan cetak string
    la   $a0, pesan
    syscall
    addi $v0, $zero, 10      # layanan keluar
    syscall
