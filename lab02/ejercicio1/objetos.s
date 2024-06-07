.ifndef OBJETOS_S
OBJETOS_S:

    .include "formas.s"

    .equ SCREEN_WIDTH,   640 //80
	.equ SCREEN_HEIGH,   480 //60
	.equ BITS_PER_PIXEL, 32

columnas:
	sub sp, sp, 8
	stur lr, [sp]

    bl columna1
    bl columna2
	bl columna3
	bl archC1R
	bl archC2L
	bl archC2R
	bl archC3L

	ldur lr, [sp]
	add sp, sp, 8
	ret


columna1:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 0
	mov x1, 24

	mov x2, 272
	mov x3, 432

    add x0, x0, x27
    add x1, x1, x27

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna2:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 296
	mov x1, 328

	mov x2, 256
	mov x3, 432

    add x0, x0, x27
    add x1, x1, x27
    
	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna3:

	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 616				// x3 = 300px (eje X0)
	mov x1, 640				// x3 = 340px (eje X1)

	mov x2, 256				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	ldur lr,[sp]
	add sp,sp,8
	ret

archC1R:

	sub sp, sp, 8
	stur lr, [sp]

	mov x0,24					//x0 = 3px X0
	mov x1,160					//x1 = 19px X1

	mov x2,280						//x2 = 38px Y0
	mov x3,288					//x3 = 39px Y1

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,104					//x1 = 18px

	mov x2,288					//x2 = 38px
	mov x3,296					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,80					//x1 = 19px

	mov x2,296					//x2 = 38px
	mov x3,304					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,56					//x1 = 19px

	mov x2,304					//x2 = 38px
	mov x3,312					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,48					//x1 = 19px

	mov x2,312					//x2 = 38px
	mov x3,320					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,40					//x1 = 19px

	mov x2,320					//x2 = 38px
	mov x3,328					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,32					//x1 = 19px

	mov x2,328					//x2 = 38px
	mov x3,336					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,24					//x0 = 3px
	mov x1,32					//x1 = 19px

	mov x2,336					//x2 = 38px
	mov x3,344					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	ldur lr,[sp]
	add sp,sp,8
	ret

//Arco izq columna 2

archC2L:

	sub sp, sp, 8
	stur lr, [sp]
	

	mov x0,160					//x0 = 3px X0
	mov x1,296					//x1 = 19px X1

	mov x2,280					//x2 = 38px Y0
	mov x3,288					//x3 = 39px Y1

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,216					//x0 = 3px
	mov x1,296					//x1 = 18px

	mov x2,288					//x2 = 38px
	mov x3,296					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,240					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,296					//x2 = 38px
	mov x3,304					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,264					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,304					//x2 = 38px
	mov x3,312					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,272					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,312					//x2 = 38px
	mov x3,320					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,280					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,320					//x2 = 38px
	mov x3,328					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,288					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,328					//x2 = 38px
	mov x3,336					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,288					//x0 = 3px
	mov x1,296					//x1 = 19px

	mov x2,336					//x2 = 38px
	mov x3,344					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo
	
	ldur lr,[sp]
	add sp,sp,8
	ret
//Arco der columna 2

archC2R:

	sub sp, sp, 8
	stur lr, [sp]
	

	mov x0,328					//x0 = 3px X0
	mov x1,488					//x1 = 19px X1

	mov x2,280						//x2 = 38px Y0
	mov x3,288					//x3 = 39px Y1

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,416					//x1 = 18px

	mov x2,288					//x2 = 38px
	mov x3,296					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,392					//x1 = 19px

	mov x2,296					//x2 = 38px
	mov x3,304					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,368					//x1 = 19px

	mov x2,304					//x2 = 38px
	mov x3,312					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,360					//x1 = 19px

	mov x2,312					//x2 = 38px
	mov x3,320					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,352					//x1 = 19px

	mov x2,320					//x2 = 38px
	mov x3,328					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,344					//x1 = 19px

	mov x2,328					//x2 = 38px
	mov x3,336					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,328					//x0 = 3px
	mov x1,336					//x1 = 19px

	mov x2,336					//x2 = 38px
	mov x3,344					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo


	ldur lr,[sp]
	add sp,sp,8
	ret


//Arco izq columna 3

archC3L:

	sub sp, sp, 8
	stur lr, [sp]
	
	mov x0,464					//x0 = 3px X0
	mov x1,616					//x1 = 19px X1

	mov x2,280					//x2 = 38px Y0
	mov x3,288					//x3 = 39px Y1

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,536					//x0 = 3px
	mov x1,616					//x1 = 18px

	mov x2,288					//x2 = 38px
	mov x3,296					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,560					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,296					//x2 = 38px
	mov x3,304					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,584					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,304					//x2 = 38px
	mov x3,312					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,592					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,312					//x2 = 38px
	mov x3,320					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,600					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,320					//x2 = 38px
	mov x3,328					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,608					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,328					//x2 = 38px
	mov x3,336					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	mov x0,608					//x0 = 3px
	mov x1,616					//x1 = 19px

	mov x2,336					//x2 = 38px
	mov x3,344					//x3 = 39px

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	ldur lr,[sp]
	add sp,sp,8
	ret


sombras:
//Col 1

	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 16				// x0 = 300px (eje X0)
	mov x1, 24				// x1 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 336				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo

	mov x0, 16				// x0 = 300px (eje X0)
	mov x1, 24				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

//Bajo puente

	mov x0, 24				// x0 = 300px (eje X0)
	mov x1, 304				// x4 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 280				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo

//Col 2

	//Lado izq
	mov x0, 296				// x0 = 300px (eje X0)
	mov x1, 304				// x1 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 336				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo
	
	mov x0, 296				// x0 = 300px (eje X0)
	mov x1, 304				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	//Lado der

	mov x0, 320				// x0 = 300px (eje X0)
	mov x1, 328				// x1 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 336				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo

	mov x0, 320				// x0 = 300px (eje X0)
	mov x1, 328				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

//Bajo puente

	mov x0, 320				// x0 = 300px (eje X0)
	mov x1, 624				// x1 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 280				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo

//Col 3

	mov x0, 616				// x0 = 300px (eje X0)
	mov x1, 624				// x1 = 340px (eje X1)

	mov x2, 272				// x2 = 220px (eje Y0)
	mov x3, 336				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectangulo

	mov x0, 616				// x0 = 300px (eje X0)
	mov x1, 624				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	ldur lr,[sp]
	add sp,sp,8
	ret


fondo:
    sub sp, sp, 8
    stur lr, [sp]
    bl cielo
    bl mar
	bl detallesMar
    ldur lr, [sp]
    add sp, sp, 8

	cielo:
		sub sp, sp, 48
		stur x0, [sp, 40]
		stur x1, [sp, 32]
		stur x2, [sp, 24]
		stur x3, [sp, 16]
		stur x7, [sp, 8]
		stur lr, [sp]


		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 0			//y = 0
		mov x3, 400			//y = 400

		movz x7, 0xd8, lsl 16			// Color
		movk x7, 0x532b, lsl 0			// Color

		bl rectangulo

		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 0			//y = 0
		mov x3, 80			//y = 400

		movz x7, 0x36, lsl 16			// Color #360d59
		movk x7, 0x0d59, lsl 0			// Color

		bl rectangulo

		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 80			//y = 0
		mov x3, 160			//y = 400

		movz x7, 0x6d, lsl 16			// Color#6d005e
		movk x7, 0x005e, lsl 0			// Color

		bl rectangulo

		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 160			//y = 0
		mov x3, 240			//y = 400

		movz x7, 0x9d, lsl 16			// Color #9d0057
		movk x7, 0x0057, lsl 0			// Color

		bl rectangulo

		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 240			//y = 0
		mov x3, 320			//y = 400

		movz x7, 0xc2, lsl 16			// Color #c22546
		movk x7, 0x2546, lsl 0			// Color

		bl rectangulo

		mov x0, 0			// x = 0
		mov x1, 640			// x = 640

		mov x2, 320			//y = 0
		mov x3, 400			//y = 400

		movz x7, 0xd8, lsl 16			// Color #d8542c
		movk x7, 0x542c, lsl 0			// Color

		bl rectangulo

		ldur x0, [sp, 40]
		ldur x1, [sp, 32]
		ldur x2, [sp, 24]
		ldur x3, [sp, 16]
		ldur x7, [sp, 8]
		ldur lr, [sp]
		add sp, sp, 48
		ret

mar:
	sub sp, sp, 48
	stur x0, [sp, 40]
	stur x1, [sp, 32]
	stur x2, [sp, 24]
	stur x3, [sp, 16]
    stur x7, [sp, 8]
	stur lr, [sp]

	mov x0, 0
	mov x1, 640

	mov x2, 400
	mov x3, 480

 	movz x7, 0x375C, lsl 0			// Color
 	movk x7, 0x46, lsl 16			// Color

	bl rectangulo

	ldur x0, [sp, 40]
	ldur x1, [sp, 32]
	ldur x2, [sp, 24]
	ldur x3, [sp, 16]
    ldur x7, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 48
	ret

detallesMar:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 110
	add x1, x0, 96	

	mov x2, 427			// altura 1
	add x3, x2, 6

	movz x7, 0x4b94, lsl 00
	movk x7, 0x38, lsl 16

	bl rectangulo

	mov x0, 600
	add x1, x0, 24

	bl rectangulo

	mov x0, 186
	add x1, x0, 40	

	add x2, x2, 6		// altura 2
	add x3, x2, 6

	bl rectangulo

	mov x0, 620
	add x1, x0, 8

	bl rectangulo

	mov x0, 206
	add x1, x0, 76	

	add x2, x2, 6		// altura 3
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 190
	add x1, x0, 24

	bl rectangulo

	mov x0, 610
	add x1, x0, 28

	bl rectangulo

	mov x0, 90
	add x1, x0, 180	

	add x2, x2, 6		// altura 4
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 55
	add x1, x0, 16

	bl rectangulo

	mov x0, 124
	add x1, x0, 24	

	add x2, x2, 6		// altura 5
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 120
	add x1, x0, 64

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

	
estrellas:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	bl Estrella1
	bl Estrella2
	bl Estrella3
	bl Estrella4
	bl Estrella5
	bl Estrella6

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret


Estrella2:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 80
	mov x10, 30

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

Estrella5:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 570
	mov x10, 35

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

Estrella1:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 45
	mov x10, 110

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

Estrella4:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 450
	mov x10, 100

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

Estrella3:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 400
	mov x10, 60

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

Estrella6:
	sub sp, sp, 8
	stur lr, [sp] 

	movz x7, 0xEBB3, lsl 00
	movk x7, 0xFC, lsl 16

	mov x9, 220
	mov x10, 70

	bl brilloLargoVertical	
	bl brilloHorizontal
	bl centro

	ldur lr, [sp]
	add sp, sp, 8
	ret

sol:
	sub sp,sp,8
	stur lr,[sp]

	bl mediosol
	bl reflection

	ldur lr,[sp]
	add sp,sp,8
	ret

brilloLargoVertical:
	sub sp, sp, 8
	stur lr, [sp] 

	mov x0, x9	
	add x13, x9, 4
	mov x1, x13	

	mov x2, x10	
	add x13, x10, 8 
	mov x3, x13 

	bl rectangulo

	mov x0, x9		
	add x13, x9, 4
	mov x1, x13		

	add x2, x10, 20		
	add x3,  x2, 8	

	bl rectangulo

	mov x0, x9		
	add x13, x9, 4
	mov x1, x13		

	add x2, x10, 32		
	add x3,  x2, 4	

	bl rectangulo

	mov x0, x9		
	add x13, x9, 4
	mov x1, x13		

	sub x2, x10, 8		
	add x3,  x2, 4	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret
	
brilloHorizontal:	

	sub sp, sp, 8
	stur lr, [sp] 

	add x0, x9, 8		
	add x1, x9, 16		

	add x2, x10, 12		
	add x3, x10, 16 	

	bl rectangulo

	sub x0, x9, 12		
	sub x1, x9, 4		

	add x2, x10, 12
	add x3, x10, 16

	bl rectangulo


	add x0, x9, 20
	add x1, x9, 24

	add x2, x10, 12		
	add x3, x10, 16 	

	bl rectangulo

	sub x0, x9, 20		
	sub x1, x9, 16		

	add x2, x10, 12		
	add x3, x10, 16 	

	bl rectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

centro:		
	sub sp, sp, 8
	stur lr, [sp] 

	sub x0, x9, 4	
	mov x1, x9		

	add x2, x10, 8		
	add x3, x10, 12 	

	bl rectangulo

	add x0, x9, 4		
	add x1, x9, 8		

	add x2, x10, 8		
	add x3, x10, 12 	

	bl rectangulo

	add x0, x9, 4		
	add x1, x9, 8		

	add x2, x10, 16		
	add x3, x10, 20 	

	bl rectangulo

	sub x0, x9, 4		
	mov x1, x9		

	add x2, x10, 16		
	add x3, x10, 20 

	bl rectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

mediosol:

	sub sp, sp, 48
	stur x0, [sp, 40]
	stur x1, [sp, 32]
	stur x2, [sp, 24]
	stur x3, [sp, 16]
    stur x7, [sp, 8]
	stur lr, [sp]

	mov x0, 454				// x0 = 300px (eje X0)
	mov x1, 484				// x1 = 340px (eje X1)

	mov x2, 328				// x2 = 220px (eje Y0)
	mov x3, 336				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 448				// x0 = 300px (eje X0)
	mov x1, 496				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 344				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 432				// x0 = 300px (eje X0)
	mov x1, 512				// x1 = 340px (eje X1)

	mov x2, 336				// x2 = 220px (eje Y0)
	mov x3, 344				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 424				// x0 = 300px (eje X0)
	mov x1, 520				// x1 = 340px (eje X1)

	mov x2, 344				// x2 = 220px (eje Y0)
	mov x3, 352				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 416				// x0 = 300px (eje X0)
	mov x1, 528				// x1 = 340px (eje X1)

	mov x2, 352				// x2 = 220px (eje Y0)
	mov x3, 360				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 408				// x0 = 300px (eje X0)
	mov x1, 536				// x1 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 408				// x0 = 300px (eje X0)
	mov x1, 536				// x1 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	mov x0, 392				// x0 = 300px (eje X0)
	mov x1, 544				// x1 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xCB8F, lsl 00
	movk x7, 0xFF, lsl 16

	bl rectangulo

	ldur x0, [sp, 40]
	ldur x1, [sp, 32]
	ldur x2, [sp, 24]
	ldur x3, [sp, 16]
    ldur x7, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 48
	ret

reflection:

	sub sp, sp, 48
	stur x0, [sp, 40]
	stur x1, [sp, 32]
	stur x2, [sp, 24]
	stur x3, [sp, 16]
    stur x7, [sp, 8]
	stur lr, [sp]

	mov x0, 400				// x0 = 300px (eje X0)
	mov x1, 544				// x1 = 340px (eje X1)

	mov x2, 400				// x2 = 220px (eje Y0)
	mov x3, 408				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo


	mov x0, 408				// x0 = 300px (eje X0)
	mov x1, 536				// x1 = 340px (eje X1)

	mov x2, 408				// x2 = 220px (eje Y0)
	mov x3, 416				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo

	mov x0, 416				// x0 = 300px (eje X0)
	mov x1, 528				// x1 = 340px (eje X1)

	mov x2, 416				// x2 = 220px (eje Y0)
	mov x3, 424				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo

	mov x0, 424				// x0 = 300px (eje X0)
	mov x1, 520				// x1 = 340px (eje X1)

	mov x2, 424				// x2 = 220px (eje Y0)
	mov x3, 432				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo
	
	mov x0, 432				// x0 = 300px (eje X0)
	mov x1, 512				// x1 = 340px (eje X1)

	mov x2, 432				// x2 = 220px (eje Y0)
	mov x3, 440				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo

	mov x0, 448				// x0 = 300px (eje X0)
	mov x1, 496				// x1 = 340px (eje X1)

	mov x2, 440				// x2 = 220px (eje Y0)
	mov x3, 448				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo

	mov x0, 392				// x0 = 300px (eje X0)
	mov x1, 592				// x1 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0xA162, lsl 00
	movk x7, 0xD9, lsl 16

	bl rectangulo

	ldur x0, [sp, 40]
	ldur x1, [sp, 32]
	ldur x2, [sp, 24]
	ldur x3, [sp, 16]
    ldur x7, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 48
	ret

montanas:

	sub sp, sp, 48
	stur x0, [sp, 40]
	stur x1, [sp, 32]
	stur x2, [sp, 24]
	stur x3, [sp, 16]
    stur x7, [sp, 8]
	stur lr, [sp] 

//They're drawed bottom to top
	//Mountains base
	mov x0, 0				// x0 = 300px (eje X0)
	mov x1, 640				// x2 = 340px (eje X1)

	mov x2, 392				// x2 = 220px (eje Y0)
	mov x3, 400				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//First

	mov x0, 24				// x0 = 300px (eje X0)
	mov x1, 112				// x2 = 340px (eje X1)

	mov x2, 386				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 32				// x0 = 300px (eje X0)
	mov x1, 104				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 48				// x0 = 300px (eje X0)
	mov x1, 96				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 64				// x0 = 300px (eje X0)
	mov x1, 80				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 72				// x0 = 300px (eje X0)
	mov x1, 80				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 80				// x0 = 300px (eje X0)
	mov x1, 96				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 96				// x0 = 300px (eje X0)
	mov x1, 104				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 104				// x0 = 300px (eje X0)
	mov x1, 112				// x2 = 340px (eje X1)

	mov x2, 386				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

//Second

	mov x0, 120				// x0 = 300px (eje X0)
	mov x1, 200				// x2 = 340px (eje X1)

	mov x2, 386				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 128				// x0 = 300px (eje X0)
	mov x1, 196				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 144				// x0 = 300px (eje X0)
	mov x1, 184				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 160				// x0 = 300px (eje X0)
	mov x1, 176				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 168				// x0 = 300px (eje X0)
	mov x1, 176				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 176				// x0 = 300px (eje X0)
	mov x1, 192				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 192				// x0 = 300px (eje X0)
	mov x1, 200				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 200				// x0 = 300px (eje X0)
	mov x1, 208				// x2 = 340px (eje X1)

	mov x2, 386				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

//Third


	mov x0, 216				// x0 = 300px (eje X0)
	mov x1, 296				// x2 = 340px (eje X1)

	mov x2, 386				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 224				// x0 = 300px (eje X0)
	mov x1, 296				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 240				// x0 = 300px (eje X0)
	mov x1, 288				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 256				// x0 = 300px (eje X0)
	mov x1, 272				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 264				// x0 = 300px (eje X0)
	mov x1, 272				// x2 = 340px (eje X1)

	mov x2, 362				// x2 = 220px (eje Y0)
	mov x3, 370				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 272				// x0 = 300px (eje X0)
	mov x1, 288				// x2 = 340px (eje X1)

	mov x2, 370				// x2 = 220px (eje Y0)
	mov x3, 378				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 288				// x0 = 300px (eje X0)
	mov x1, 296				// x2 = 340px (eje X1)

	mov x2, 378				// x2 = 220px (eje Y0)
	mov x3, 386				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

//Fourth

	mov x0, 328				// x0 = 300px (eje X0)
	mov x1, 416				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 336				// x0 = 300px (eje X0)
	mov x1, 408				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 352				// x0 = 300px (eje X0)
	mov x1, 400				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 368				// x0 = 300px (eje X0)
	mov x1, 384				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 376				// x0 = 300px (eje X0)
	mov x1, 384				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 384				// x0 = 300px (eje X0)
	mov x1, 400				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 400				// x0 = 300px (eje X0)
	mov x1, 408				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 408				// x0 = 300px (eje X0)
	mov x1, 416				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

//Fifth

	mov x0, 424				// x0 = 300px (eje X0)
	mov x1, 512				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 432				// x0 = 300px (eje X0)
	mov x1, 504				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 448				// x0 = 300px (eje X0)
	mov x1, 496				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 464				// x0 = 300px (eje X0)
	mov x1, 480				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 472				// x0 = 300px (eje X0)
	mov x1, 480				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 480				// x0 = 300px (eje X0)
	mov x1, 496				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 496				// x0 = 300px (eje X0)
	mov x1, 504				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 504				// x0 = 300px (eje X0)
	mov x1, 512				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

//Sixth

	mov x0, 520				// x0 = 300px (eje X0)
	mov x1, 608				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 528				// x0 = 300px (eje X0)
	mov x1, 600				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 544				// x0 = 300px (eje X0)
	mov x1, 592				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	mov x0, 560				// x0 = 300px (eje X0)
	mov x1, 576				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

//Highlight

	mov x0, 568				// x0 = 300px (eje X0)
	mov x1, 576				// x2 = 340px (eje X1)

	mov x2, 360				// x2 = 220px (eje Y0)
	mov x3, 368				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 576				// x0 = 300px (eje X0)
	mov x1, 592				// x2 = 340px (eje X1)

	mov x2, 368				// x2 = 220px (eje Y0)
	mov x3, 376				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	bl rectangulo

	mov x0, 592				// x0 = 300px (eje X0)
	mov x1, 600				// x2 = 340px (eje X1)

	mov x2, 376				// x2 = 220px (eje Y0)
	mov x3, 384				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	mov x29, x30
	bl rectangulo

	mov x0, 600				// x3 = 300px (eje X0)
	mov x1, 608				// x2 = 340px (eje X1)

	mov x2, 384				// x2 = 220px (eje Y0)
	mov x3, 392				// x3 = 260px (eje Y1)

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	mov x29, x30
	bl rectangulo

	ldur x0, [sp, 40]
	ldur x1, [sp, 32]
	ldur x2, [sp, 24]
	ldur x3, [sp, 16]
    ldur x7, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 48
	ret

viaPrincipal:
	sub sp, sp, 48
	stur x0, [sp, 40]
	stur x1, [sp, 32]
	stur x2, [sp, 24]
	stur x3, [sp, 16]
    stur x7, [sp, 8]
	stur lr, [sp]

	mov x0, 0
	mov x1, 640

	mov x2, 248
	mov x3, 272

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0			// Color

	bl rectangulo

	ldur x0, [sp, 40]
	ldur x1, [sp, 32]
	ldur x2, [sp, 24]
	ldur x3, [sp, 16]
    ldur x7, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 48
	ret

tren:

//Body

	mov x0, 536
	mov x1, 640

	mov x2, 224
	mov x3, 248

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 416
	mov x1, 520

	mov x2, 224
	mov x3, 248

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 280
	mov x1, 400

	mov x2, 224
	mov x3, 248

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	
//Train roof

	mov x0, 536
	mov x1, 640

	mov x2, 216
	mov x3, 224

 	movz x7, 0x39, lsl 16			// Color
 	movk x7, 0x3939, lsl 0

	bl rectangulo

	mov x0, 416
	mov x1, 520

	mov x2, 216
	mov x3, 224

 	movz x7, 0x39, lsl 16			// Color
 	movk x7, 0x3939, lsl 0

	bl rectangulo
	
	mov x0, 280
	mov x1, 400

	mov x2, 224
	mov x3, 232

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

//Windows
	mov x0, 496
	mov x1, 512

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 472
	mov x1, 488

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 448
	mov x1, 464

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 424
	mov x1, 440

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 544
	mov x1, 560

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo


	mov x0, 568
	mov x1, 584

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 592
	mov x1, 608

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

	mov x0, 616
	mov x1, 632

	mov x2, 232
	mov x3, 240

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

//Engine

	mov x0, 272
	mov x1, 400

	mov x2, 240
	mov x3, 248

 	movz x7, 0x39, lsl 16			// Color
 	movk x7, 0x3939, lsl 0

	bl rectangulo

	mov x0, 296
	mov x1, 312

	mov x2, 208
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 328
	mov x1, 336

	mov x2, 216
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 352
	mov x1, 360

	mov x2, 216
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 368
	mov x1, 400

	mov x2, 208
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 400
	mov x1, 408

	mov x2, 208
	mov x3, 216

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0

	bl rectangulo

	mov x0, 376
	mov x1, 392

	mov x2, 216
	mov x3, 224

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0

	bl rectangulo

//Steam
	mov x0, 304
	mov x1, 320

	mov x2, 192
	mov x3, 200

 	movz x7, 0xF0, lsl 16			// Color
 	movk x7, 0xF0F0, lsl 0

	bl rectangulo

	mov x0, 312
	mov x1, 328

	mov x2, 184
	mov x3, 192

 	movz x7, 0xF0, lsl 16			// Color
 	movk x7, 0xF0F0, lsl 0

	bl rectangulo

	mov x0, 344
	mov x1, 352

	mov x2, 152
	mov x3, 160

 	movz x7, 0xF0, lsl 16			// Color
 	movk x7, 0xF0F0, lsl 0

	bl rectangulo
	 

luzPrincipal:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 145
	mov x1, 272

	mov x2, 240
	mov x3, 248

	movz x7, 0xcd74, lsl 00
	movk x7, 0xe8, lsl 16

	bl rectangulo

	bl restoreFromStackRectangulo

	movz x7, 0xcd74, lsl 00
	movk x7, 0xe8, lsl 16

	mov x4, 198		
	mov x16, 240	
	mov x5, 145		
	mov x6, 147		
	
	bl triangulo	

	ldur lr, [sp]
	add sp, sp, 8
	ret


saveToStackRectangulo:
	sub sp, sp, 40
	stur x0, [sp, 32]
	stur x1, [sp, 24]
	stur x2, [sp, 16]
	stur x3, [sp, 8]
    stur x7, [sp]
	ret

restoreFromStackRectangulo:
	ldur x0, [sp, 32]
	ldur x1, [sp, 24]
	ldur x2, [sp, 16]
	ldur x3, [sp, 8]
    ldur x7, [sp]
	add sp, sp, 40
	ret
	

.endif
