# Ho va ten: Nguyen Tien Tai
# MSSV: 25521625
# Ma nguon 1 -- phan loai mot chi so AQI
.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6   # bang dia chi ten muc
.text
.globl main
main:
  la $s4, names
input:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5             # doc chi so AQI
  syscall
  add  $s0, $v0, $zero    # $s0 = chi so AQI
  # >>> Buoc 1.2: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
  slti $t0, $s0, 0
  beq $t0, $zero, check
  li   $v0, 4
  la   $a0, err
  syscall
  j input
check:
  slti $t0, $s0, 500
  bne $t0, $zero, continue
  li   $v0, 4
  la   $a0, err
  syscall
  j input
continue:
  add  $a0, $s0, $zero
  jal  aqi_level
  add  $s1, $v0, $zero    # $s1 = muc (1..6)
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s1, $zero
  syscall
  li   $v0, 4
  la   $a0, dash
  syscall
  # >>> Buoc 1.2: lay dia chi ten muc tu bang names roi in
  addi, $s1, $s1, -1
  sll $t2, $s1, 2
  add $t2, $t2, $s4
  li $v0, 4
  lw $a0, 0($t2)
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# aqi_level: $a0 = chi so AQI (0..500), tra ve $v0 = muc (1..6)
aqi_level:
  # >>> Buoc 1.1: xac dinh muc theo Bang 1
  slti $t1, $a0, 51
  bne $t1, $zero, Bac1
  slti $t1, $a0, 101
  bne $t1, $zero, Bac2
  slti $t1, $a0, 151
  bne $t1, $zero, Bac3
  slti $t1, $a0, 201
  bne $t1, $zero, Bac4
  slti $t1, $a0, 301
  bne $t1, $zero, Bac5
  j Bac6
Bac1:
  addi $v0, $zero, 1
  j End
Bac2:
  addi $v0, $zero, 2
  j End
Bac3:
  addi $v0, $zero, 3
  j End
Bac4:
  addi $v0, $zero, 4
  j End
Bac5:
  addi $v0, $zero, 5
  j End
Bac6:
  addi $v0, $zero, 6
  j End
End:
  jr   $ra
