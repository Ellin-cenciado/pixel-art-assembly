.ifndef FORMAS_S
FORMAS_S:

    .equ SCREEN_WIDTH,   640
	.equ SCREEN_HEIGH,   480
	.equ BITS_PER_PIXEL, 32

rectangulo:
	sub sp, sp, 40
	stur x0, [sp, 32]
	stur x1, [sp, 24]
	stur x2, [sp, 16]
	stur x3, [sp, 8]
	stur lr, [sp]

loopY:
	ldur x0, [sp, 32]
	mul x11, x2, x20
	add x11, x11, x0
	lsl x11, x11, 2
	add x11, x12, x11

loopX:
	stur w7, [x11]
    add x11, x11, 4
	add x0, x0, 1
	cmp x0, x1
	b.lt loopX
skipX:
	add x2, x2, 1
	cmp x2, x3
	b.lt loopY

	ldur x0, [sp, 32]
	ldur x1, [sp, 24]
	ldur x2, [sp, 16]
	ldur x3, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 40
	ret

rectanguloLimitePantalla:
	sub sp, sp, 40
	stur x0, [sp, 32]
	stur x1, [sp, 24]
	stur x2, [sp, 16]
	stur x3, [sp, 8]
	stur lr, [sp]

loopYLP:
	ldur x0, [sp, 32]
	mul x11, x2, x20
	add x11, x11, x0
	lsl x11, x11, 2
	add x11, x12, x11

loopXLP:
    cmp x0, x20
    b.gt skipXLP
	stur w7, [x11]
    add x11, x11, 4
	add x0, x0, 1
	cmp x0, x1
	b.lt loopXLP
skipXLP:
	add x2, x2, 1
	cmp x2, x3
	b.lt loopYLP

	ldur x0, [sp, 32]
	ldur x1, [sp, 24]
	ldur x2, [sp, 16]
	ldur x3, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 40
	ret

triangulo:		// toma parametros x4 = y inicio, x16 = y final, x5 = x inicio, x6 = x final
	sub sp, sp, 8
	//stur x9, [sp, 24]
	//stur x15, [sp, 16]
	//stur x10, [sp, 8]
	stur lr, [sp]

loop_t1:	
	mov x15, xzr // contador del loop t2 	x15=x19 antes

loop_t2:	
	mul x10, x4, x20		// y*640 	x10=x7 antes,	x20=x1 antes
	add x10, x10, x5		// y*640+x	
	lsl x10, x10, 2		//(y*640+x)*4
	add x9, x12, x10		//(y*640+x)*4+fb   x19 frame buffer		x9=x8 antes
	stur w7, [x9]		// pinta el pixel x9	x7=w11 antes
	add x5, x5, 1 
	add x15, x15, 1
	cmp x5, x6
	b.lt loop_t2

	add x4, x4, 1
	sub x5, x5, x15		// restaura x5 = 100
	//sub x5, x5, 1		//mueve x5 a la izquierda, si activo esto es isoseles
	add x6, x6, 3		// mueve x6 a la derecha
	cmp x4, x16			// x16=x3 antes
	b.lt loop_t1

	ldur lr, [sp]
	add sp, sp, 8

	//ldur x9, [sp, 24]
	//ldur x15, [sp, 16]
	//ldur x10, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 8
	ret


.endif
