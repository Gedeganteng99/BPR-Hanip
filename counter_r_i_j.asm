# Counter kombinasi R, I, dan J Type: menghitung faktorial 5
.data
pesan: .asciiz "Faktorial 5 = "
.text
.globl main
main:
    addi $t0, $zero, 5       # pencacah i mulai dari 5 (I)
    addi $s0, $zero, 1       # hasil awal faktorial = 1 (I)
ulang:
    mult $s0, $t0            # hasil * i (R)
    mflo $s0                  # ambil hasil 32-bit (R)
    addi $t0, $t0, -1        # kurangi pencacah (I)
    bne  $t0, $zero, ulang   # selama i bukan nol, ulangi (I)
    jal  cetak                # panggil subrutin tampilan (J)
    j    selesai              # lewati isi subrutin setelah kembali (J)
cetak:
    addi $v0, $zero, 4       # cetak label pesan
    la   $a0, pesan
    syscall
    addi $v0, $zero, 1       # cetak integer hasil
    addu $a0, $s0, $zero     # argumen print = hasil
    syscall
    jr   $ra                  # kembali ke pemanggil (R)
selesai:
    addi $v0, $zero, 10
    syscall
