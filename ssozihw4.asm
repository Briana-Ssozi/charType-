###############################################################################
# TITLE: homework 4
# AUTHOR:Briana Ssozi 
# DATE: 3/1/2026 & 3/2/2026 
# DESCRIPTION: This will read a line of text /symbols by 
#looking up it in CHAR_TABLE,then putting it TYPE_BUFFER
###############################################################################
.data
IN_BUFFER: .space 80
TYPE_BUFFER: .space 80
PROMPT: .asciiz "Enter a new input line. \n"
CHAR_TABLE: .word 0x09, 6 # tab
.word 0x0a, 6 # line feed
.word 0x0d, 6 # carraige return
.word ' ', 6
.word '#', 5
.word '$', 4
.word '(', 4
.word ')', 4
.word '*', 3
.word '+', 3
.word ',', 4
.word '-', 3
.word '.', 4
.word '/', 3
.word '0', 1
.word '1', 1
.word '2', 1
.word '3', 1
.word '4', 1
.word '5', 1
.word '6', 1
.word '7', 1
.word '8', 1
.word '9', 1
.word ':', 4
.word 'A', 2
.word 'B', 2
.word 'C', 2
.word 'D', 2
.word 'E', 2
.word 'F', 2
.word 'G', 2
.word 'H', 2
.word 'I', 2
.word 'J', 2
.word 'K', 2
.word 'L', 2
.word 'M', 2
.word 'N', 2
.word 'O', 2
.word 'P', 2
.word 'Q', 2
.word 'R', 2
.word 'S', 2
.word 'T', 2
.word 'U', 2
.word 'V', 2
.word 'W', 2
.word 'X', 2
.word 'Y', 2
.word 'Z', 2
.word 'a', 2
.word 'b', 2
.word 'c', 2
.word 'd', 2
.word 'e', 2
.word 'f', 2
.word 'g', 2
.word 'h', 2
.word 'i', 2
.word 'j', 2
.word 'k', 2
.word 'l', 2
.word 'm', 2
.word 'n', 2
.word 'o', 2
.word 'p', 2
.word 'q', 2
.word 'r', 2
.word 's', 2
.word 't', 2
.word 'u', 2
.word 'v', 2
.word 'w', 2
.word 'x', 2
.word 'y', 2
.word 'z', 2
.word 0x5c, -1 # '\' used as the end-of-table symbol
.text
MAIN:
  # push   by adding 1 space 
	sub $sp, $sp, 4
	sw $ra, 0($sp)
	
	# bookmark and come back 
	jal GET_USER_INPUT
	
	# book mark  and come back 
	jal PROCESS_TYPES
	
	# bookmark  and comeback
	jal PRINT_TYPES
	
	# pop the main by putting the info in main by 1
	lw $ra, 0($sp)
	add $sp, $sp, 4
	
	li $v0, 10          # exit 
	syscall

###############################################################################
# INPUT:  reads from IN_BUFFER so none 
# OUTPUT: TYPE_BUFFER filled with character types
# MODIFIED: $t0, $t1, $t2, $t3
###############################################################################
PROCESS_TYPES:
 # we gonna check to see  if it is type_buffer
 
  # assigining part 
   # $t2 = b= CHAR_TABLE(i)
   #$a1= c  

 # variables 
 # $t0= a 
 #$t2=i 
 # $t1 = b

	# pop main 
	sub $sp, $sp, 4
	sw $ra, 0($sp)
	
	la $t0, IN_BUFFER       #  a= *IN_BUFFER()
	la $t1, TYPE_BUFFER     # b= *TYPE_BUFFER()
	li $t2, 0               #i= 0
	
LOOP:
	lb $t3, 0($t0)          # c= IN_BUFFER(i)
	
	# not sure this is correct but in ASCCII 10 means new line or it can work in this case 
	beq $t3, $zero,DONE              # while( c!='0')&&(c!=10)  {       
	beq $t3, 10, DONE
	
	# pop 4 spaces for c(3), b(2), a(1) and i(0) in stack  so add 
	sub $sp, $sp, 16
	sw $t0, 0($sp)
	sw $t1, 4($sp)
	sw $t2, 8($sp)
	sw $t3, 12($sp)
	
	
	move $a0, $t3           # input= IN_BUFFER()
	jal GET_CHAR_CODE       # boonmakr this spot and go to GET_CHAR_CODE
	
	# push  4 spaces again to c, b,a and i  so minus 
	lw $t0, 0($sp)
	lw $t1, 4($sp)
	lw $t2, 8($sp)
	lw $t3, 12($sp)
	add $sp, $sp, 16
	
	
	sw $v0, 0($t1)          #output= *IN_BUFFER 
	
	# Move to next character
	add $t0, $t0, 1        # a++
	add $t1, $t1, 4        # add a space to b
	add $t2, $t2, 1        #  i++
	
	j LOOP    # go back to loop 
	
DONE:
	
	lw $ra, 0($sp)      # pop main  and return the value 
	add $sp, $sp, 4
	jr $ra

 


###############################################################################
# INPUT:  $a0 character to look up
# OUTPUT: $v0 type code 
# MODIFIED: $t0, $t1, $t2
###############################################################################

GET_CHAR_CODE:
	
	la $t0, CHAR_TABLE      #  a = *CHAR_TABLE()
	li $t1, 0               # i = 0 
	
LOOPS:
	
	lw $t2, 0($t0)          #  b= CHAR_TABLE(i)
	
	
	beq $t2, $a0, FOUND   #while (CHAR_TABLE(i)!=input){ goto found }
	
	

	add $t0, $t0, 8     # add two spaces to CHAR_TABLE(i)
	j LOOPS             # goto loop 
	j NOT_FOUND         # goto NOT_FOUND
FOUND:
	
	lw $v0, 4($t0)      #output= CHAR_TABLE( i+4)
	jr $ra
	
NOT_FOUND:
	li $v0, 0               # exit 
	jr $ra

###############################################################################
# INPUT:  TYPE_BUFFER =  user  input
# OUTPUT: user input 
# MODIFIED: $t0, $t1
###############################################################################
PRINT_TYPES:
	# pop 1 space to main 
	sub $sp, $sp, 4
	sw $ra, 0($sp)
	
	la $t0, TYPE_BUFFER     #  a = *TYPE_BUFFER
	la $t1, IN_BUFFER       # b = *IN_BUFFER 
	
PLOOP:
	lw $t2, 0($t0)          # c=  TYPE_BUFFER()
	beq $t2, $zero, DONES     # while (c!=null){
	
	
	move $a0, $t2           #input= TYPE_BUFFER()
	li $v0, 1               # printf TYPE_BUFFER()
	syscall
	
	
	
	li $v0, 11              # print character printf(%c), TYPE_BUFFER()
	syscall
	
	add $t0, $t0, 4        #a++
	j PLOOP               # go back to while
	
DONES:
	
	
	li $v0, 11            #print character
	syscall
	
	
	lw $ra, 0($sp)     #pop main by 1 save 
	add $sp, $sp, 4  
	jr $ra               # return main

###############################################################################
# INPUT:  none 
# OUTPUT:  IN_BUFFER 
# MODIFIED: none
###############################################################################
GET_USER_INPUT: 
 la $a0, IN_BUFFER      # get the address of the input and check if in buffer
 
 li $a1, 80             #  give out one space to it 
 
 li $v0 , 8              # read the string 
 syscall 
 
 jr $ra   # return to main 
 