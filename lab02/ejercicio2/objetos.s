.ifndef OBJETOS_S
OBJETOS_S:

    .include "formas.s"

    .equ SCREEN_WIDTH,   640
	.equ SCREEN_HEIGH,   480
	.equ BITS_PER_PIXEL, 32


mountains:
	sub sp, sp, 16
	stur x26, [sp, 8]
	stur lr, [sp]

	mov x9, 9

    bl mountain

loopMountains:
	sub x9, x9, 1
	cbz x9, endMountains

    bl mountain

	add x26, x26, 80

	b loopMountains

endMountains:
	ldur x26, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 16
	ret


mountainsReflex:
	sub sp, sp, 16
	stur x26, [sp, 8]
	stur lr, [sp]

	mov x9, 9

    bl mountainReflex

loopMountainsReflex:
	sub x9, x9, 1
	cbz x9, endMountainsReflex

    bl mountainReflex

	add x26, x26, 80

	b loopMountainsReflex

endMountainsReflex:
	ldur x26, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 16
	ret


mountainsReflexStatic:
	sub sp, sp, 16
	stur x26, [sp, 8]
	stur lr, [sp]

	mov x9, 9

	mov x26, 0

    bl mountainReflex

loopMountainsReflexStatic:
	sub x9, x9, 1
	cbz x9, endMountainsReflexStatic

	add x26, x26, 80

    bl mountainReflex

	b loopMountainsReflexStatic

endMountainsReflexStatic:
	ldur x26, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 16
	ret
	

mountain:
	sub sp, sp, 8
	stur lr, [sp]

    // Color
	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16

	mov x0, 24				
	mov x1, 112				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 384	
	mov x3, 392	

	bl rectangulo

	mov x0, 32				
	mov x1, 104				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 376	
	mov x3, 384	

	bl rectangulo

	mov x0, 48				
	mov x1, 96				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 368	
	mov x3, 376	

	bl rectangulo

	mov x0, 64				
	mov x1, 80				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 360	
	mov x3, 368	

	bl rectangulo

	// Reflejo

	// Color
	movz x7, 0x3939, lsl 00
	movk x7, 0x39, lsl 16

	mov x0, 72				
	mov x1, 80				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 360	
	mov x3, 368	

	bl rectangulo

	mov x0, 80				
	mov x1, 96				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 368	
	mov x3, 376	

	bl rectangulo

	mov x0, 96				
	mov x1, 104				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 376	
	mov x3, 384	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

mountainReflex:
	sub sp, sp, 8
	stur lr, [sp]

    // Color
	movz x7, 0x2940, lsl 00
	movk x7, 0x29, lsl 16

	mov x0, 24				
	mov x1, 112				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 392	
	mov x3, 400	

	bl rectangulo

	mov x0, 32				
	mov x1, 104				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 400	
	mov x3, 408	

	bl rectangulo

	mov x0, 48				
	mov x1, 96				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 408	
	mov x3, 416	

	bl rectangulo

	mov x0, 64				
	mov x1, 80				

	add x0, x0, x26
	add x1, x1, x26

	mov x2, 416	
	mov x3, 424	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

puenteMov:
	sub sp, sp, 16
	stur x27, [sp, 8]
	stur lr, [sp]

    // Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	mov x9, 3

loopPuenteMov:
	sub x9, x9, 1
	cbz x9, endPuenteMov

	bl columna1
	bl columna2
	bl arco
	bl decoracionesPuente

	add x27, x27, 320

	b loopPuenteMov

endPuenteMov:

	ldur x27, [sp, 8]
	ldur lr, [sp]
	add sp, sp, 16
	ret

arco:
	sub sp, sp, 8
	stur lr, [sp]

	// Color
 	movz x7, 0x29, lsl 16
 	movk x7, 0x2929, lsl 0

	bl arco1C0
	bl arco1C1
	bl arco1C2
	bl arco1C3
	bl arco1C4
	bl arco1C5
	bl arco1C6
	bl arco1C7
	bl arco1C8

	bl arco2C0
	bl arco2C1
	bl arco2C2
	bl arco2C3
	bl arco2C4
	bl arco2C5
	bl arco2C6
	bl arco2C7
	bl arco2C8

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C0:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 32

    mov x2, 360
    mov x3, 376

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C1:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 40

    mov x2, 344
    mov x3, 360

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C2:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 48

    mov x2, 328
    mov x3, 344

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C3:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 56

    mov x2, 320
    mov x3, 328

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C4:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 64

    mov x2, 312
    mov x3, 320

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C5:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 72

    mov x2, 304
    mov x3, 312

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C6:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 88

    mov x2, 296
    mov x3, 304

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C7:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 104

    mov x2, 288
    mov x3, 296

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco1C8:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 24
    mov x1, 136

    mov x2, 278
    mov x3, 288

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret



arco2C0:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 296
    mov x1, 304

    mov x2, 360
    mov x3, 376

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C1:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 288
    mov x1, 304

    mov x2, 344
    mov x3, 360

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C2:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 280
    mov x1, 304

    mov x2, 328
    mov x3, 344

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C3:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 272
    mov x1, 304

    mov x2, 320
    mov x3, 328

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C4:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 264
    mov x1, 304

    mov x2, 312
    mov x3, 320

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C5:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 256
    mov x1, 304

    mov x2, 304
    mov x3, 312

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C6:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 240
    mov x1, 304

    mov x2, 296
    mov x3, 304

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C7:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 224
    mov x1, 304

    mov x2, 288
    mov x3, 296

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

arco2C8:
	sub sp, sp, 8
	stur lr, [sp]

    mov x0, 192
    mov x1, 304

    mov x2, 278
    mov x3, 288

	add x0, x0, x27
	add x1, x1, x27

    bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret


decoracionesPuente:
	sub sp, sp, 8
	stur lr, [sp]

	bl lineaHorizontal
	bl ladrillo0
	bl ladrillo1
	bl ladrillo2
	bl ladrillo3
	bl ladrillo4

	ldur lr, [sp]
	add sp, sp, 8
	ret

ladrillo0:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 32
	mov x1, 56

	mov x2, 239
	mov x3, 247

	add x0, x0, x27
	add x1, x1, x27

	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret	

ladrillo1:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 232
	mov x1, 248

	mov x2, 239
	mov x3, 247

	add x0, x0, x27
	add x1, x1, x27

	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

ladrillo2:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 144
	mov x1, 160

	mov x2, 247
	mov x3, 255

	add x0, x0, x27
	add x1, x1, x27

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

ladrillo3:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 40
	mov x1, 48

	mov x2, 296
	mov x3, 304

	add x0, x0, x27
	add x1, x1, x27

	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

ladrillo4:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 256
	mov x1, 272

	mov x2, 288
	mov x3, 296

	add x0, x0, x27
	add x1, x1, x27

	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16	

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

lineaHorizontal:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 24
	mov x1, 304

	mov x2, 264
	mov x3, 272

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret	


columna1:
	sub sp, sp, 8
	stur lr, [sp]

	bl columna1Relleno
	bl columna1Reflejo
	bl columna1Sombra

	ldur lr, [sp]
	add sp, sp, 8
	ret


columna1Relleno:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 0
	mov x1, 16

	mov x2, 256
	mov x3, 464

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna1Reflejo:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 16
	mov x1, 24

	mov x2, 376
	mov x3, 464

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna1Sombra:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 16
	mov x1, 24

	mov x2, 264
	mov x3, 376

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret


columna2:
	sub sp, sp, 8
	stur lr, [sp]

	bl columna2Relleno
	bl columna2Reflejo
	bl columna2Sombra

	ldur lr, [sp]
	add sp, sp, 8
	ret


columna2Relleno:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 312
	mov x1, 328

	mov x2, 256
	mov x3, 464

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna2Reflejo:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 304
	mov x1, 312

	mov x2, 376
	mov x3, 464

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x4343, lsl 00
	movk x7, 0x43, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

columna2Sombra:
	sub sp, sp, 8
	stur lr, [sp]	

	mov x0, 304
	mov x1, 312

	mov x2, 264
	mov x3, 376

	add x0, x0, x27
	add x1, x1, x27

	// Color
	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

fondoEstatico:
    sub sp, sp, 8
    stur lr, [sp]
    bl cielo
	bl luna
	bl estrellas
    bl mar
    bl viaPrincipal
    ldur lr, [sp]
    add sp, sp, 8

mar:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 0
	mov x1, 640

	mov x2, 392
	mov x3, 480

 	movz x7, 0x35, lsl 16			// Color
 	movk x7, 0x3051, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

detallesMar:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 110
	add x1, x0, 96	

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	mov x2, 427			// altura 1
	add x3, x2, 6

	movz x7, 0x4b94, lsl 00
	movk x7, 0x38, lsl 16

	bl rectangulo

	mov x0, 600
	add x1, x0, 24

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	bl rectangulo

	mov x0, 186
	add x1, x0, 40

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	add x2, x2, 6		// altura 2
	add x3, x2, 6

	bl rectangulo

	mov x0, 620
	add x1, x0, 8

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	bl rectangulo

	mov x0, 206
	add x1, x0, 76	

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	add x2, x2, 6		// altura 3
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 190
	add x1, x0, 24

	bl rectangulo

	mov x0, 610
	add x1, x0, 28

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	bl rectangulo

	mov x0, 90
	add x1, x0, 180

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	add x2, x2, 6		// altura 4
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 55
	add x1, x0, 16

	bl rectangulo

	mov x0, 124
	add x1, x0, 24

	add x0, x0, x27
	add x1, x1, x27
	add x0, x0, x26
	add x1, x1, x26

	add x2, x2, 6		// altura 5
	add x3, x2, 6

	bl rectangulo

	sub x0, x0, 120
	add x1, x0, 64

	bl rectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

cielo:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 0
	mov x1, 640

	mov x2, 0
	mov x3, 392

 	movz x7, 0x23, lsl 16			// Color
 	movk x7, 0x2a61, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

viaPrincipal:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 0
	mov x1, 640

	mov x2, 232
	mov x3, 280

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

tren:
	sub sp, sp, 8
	stur lr, [sp]

	bl trenEstructura
	bl trenDecoraciones
	bl vagones

	ldur lr, [sp]
	add sp, sp, 8
	ret	

trenEstructura:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 264
	mov x1, 376

	mov x2, 208
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagones:
	sub sp, sp, 8
	stur lr, [sp]

	bl vagon1Estructura
	bl vagon1Techo
	bl vagon2Estructura
	bl vagon2Techo

	bl vagonesVentanas

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagonesVentanas:
	sub sp, sp, 8
	stur lr, [sp]

 	movz x7, 0x43, lsl 16			// Color
 	movk x7, 0x4343, lsl 0			// Color

	bl vagon1Ventana1
	bl vagon1Ventana2
	bl vagon1Ventana3

	bl vagon2Ventana1
	bl vagon2Ventana2
	bl vagon2Ventana3

	bl trenVentana

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagonesLuces:
	sub sp, sp, 8
	stur lr, [sp]

 	movz x7, 0xe8, lsl 16			// Color
 	movk x7, 0xcd74, lsl 0			// Color

	bl vagon1Ventana1
	bl vagon1Ventana2
	bl vagon1Ventana3

	bl vagon2Ventana1
	bl vagon2Ventana2
	bl vagon2Ventana3

	bl trenVentana

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon1Estructura:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 392
	mov x1, 504

	mov x2, 208
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon1Techo:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 392
	mov x1, 504

	mov x2, 200
	mov x3, 208

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

trenVentana:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 344
	mov x1, 360

	mov x2, 200
	mov x3, 208

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret


vagon1Ventana1:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 408
	mov x1, 424

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon1Ventana2:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 440
	mov x1, 456

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon1Ventana3:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 472
	mov x1, 488

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon2Estructura:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 520
	mov x1, 632

	mov x2, 208
	mov x3, 232

 	movz x7, 0x21, lsl 16			// Color
 	movk x7, 0x2121, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon2Techo:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 520
	mov x1, 632

	mov x2, 200
	mov x3, 208

 	movz x7, 0x29, lsl 16			// Color
 	movk x7, 0x2929, lsl 0			// Color

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon2Ventana1:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 536
	mov x1, 552

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon2Ventana2:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 568
	mov x1, 584

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret

vagon2Ventana3:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 600
	mov x1, 616

	mov x2, 216
	mov x3, 224

	bl rectangulo

	bl restoreFromStackRectangulo

	ldur lr, [sp]
	add sp, sp, 8
	ret	

luzPrincipal:
	sub sp, sp, 8
	stur lr, [sp]

	bl saveToStackRectangulo

	mov x0, 139
	mov x1, 264	

	mov x2, 224
	mov x3, 232

	movz x7, 0xcd74, lsl 00
	movk x7, 0xe8, lsl 16

	bl rectangulo

	bl restoreFromStackRectangulo

	movz x7, 0xcd74, lsl 00
	movk x7, 0xe8, lsl 16

	mov x4, 182		
	mov x16, 224	
	mov x5, 139		
	mov x6, 141		
	
	bl triangulo	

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

brilloLargoVertical:
	sub sp, sp, 8
	stur lr, [sp] 

	mov x0, x9		// brillo largo arriba
	add x13, x9, 4
	mov x1, x13		//eje x final

	mov x2, x10		//eje y principio x5 = 20 206
	add x13, x10, 8 // x13 = 28 214
	mov x3, x13 	//eje y final x6 = 28 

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

estacion:
	sub sp, sp, 8
	stur lr, [sp] 

	bl cuerpo
	bl torre1
	bl torre2
	bl techo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

torre1:
	sub sp, sp, 8
	stur lr, [sp] 

	bl saveToStackRectangulo

	mov x0, 360
	mov x1, 405

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 170
	mov x3, 190

	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectanguloLimitePantalla
	bl detallesTorre

	bl restoreFromStackRectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

torre2:
	sub sp, sp, 8
	stur lr, [sp] 

	bl saveToStackRectangulo

	mov x0, 540
	mov x1, 585

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 170
	mov x3, 190

	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectanguloLimitePantalla

	bl detallesTorre

	bl restoreFromStackRectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

detallesTorre:
	sub sp, sp, 8
	stur lr, [sp]

	add x0, x0, 8
	sub x1, x1, 8

	sub x2, x2, 10
	sub x3, x3, 20

	bl rectanguloLimitePantalla

	add x0, x0, 8
	sub x1, x1, 8

	sub x2, x2, 10
	sub x3, x3,10

	bl rectanguloLimitePantalla

	ldur lr, [sp] 
	add sp, sp, 8
	ret

cuerpo:
	sub sp, sp, 8
	stur lr, [sp] 

	bl saveToStackRectangulo

	mov x0, 360
	mov x1, 585

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 190
	mov x3, 232

	movz x7, 0x1919, lsl 00
	movk x7, 0x19, lsl 16

	bl rectanguloLimitePantalla

	bl restoreFromStackRectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

techo:
	sub sp, sp, 8
	stur lr, [sp] 

	bl saveToStackRectangulo

	mov x0, 376
	mov x1, 569

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 110
	mov x3, 150

	movz x7, 0xa288, lsl 00
	movk x7, 0x70, lsl 16

	bl rectanguloLimitePantalla

	mov x0, 569
	mov x1, 601

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 140
	mov x3, 150

	bl rectanguloLimitePantalla

	mov x0, 569	//
	mov x1, 589

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 130
	mov x3, 140

	bl rectanguloLimitePantalla

	mov x0, 569
	mov x1, 577

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 120
	mov x3, 130

	bl rectanguloLimitePantalla
	
	mov x0, 344
	mov x1, 376

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 140
	mov x3, 150

	bl rectanguloLimitePantalla

	mov x0, 356
	mov x1, 376

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 130
	mov x3, 140

	bl rectanguloLimitePantalla

	mov x0, 368
	mov x1, 376

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 120
	mov x3, 130

	bl rectanguloLimitePantalla

	bl detallesTecho

	bl restoreFromStackRectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

detallesTecho:
	sub sp, sp, 8
	stur lr, [sp]

	mov x0, 344
	mov x1, 601

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 140
	mov x3, 150

	movz x7, 0x947a, lsl 00
	movk x7, 0x61, lsl 16

	bl rectanguloLimitePantalla

	mov x0, 400
	add x1, x0, 16

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 132
	mov x3, 140

	bl rectanguloLimitePantalla

	add x0, x0, 130
	add x1, x0, 16

	bl rectanguloLimitePantalla

	mov x0, 380
	add x1, x0, 16

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 122
	mov x3, 130

	movz x7, 0xb6a3, lsl 00
	movk x7, 0x90, lsl 16

	bl rectanguloLimitePantalla

	add x0, x0, 170
	add x1, x0, 16

	bl rectanguloLimitePantalla

	sub x0, x0, 85
	add x1, x0, 16

	bl rectanguloLimitePantalla

	mov x0, 400
	add x1, x0, 16

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 112
	mov x3, 120

	bl rectanguloLimitePantalla

	mov x0, 484
	add x1, x0, 16

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 112
	mov x3, 120

	bl rectanguloLimitePantalla

	sub x0, x0, 40
	add x1, x0, 16

	mov x2, 112
	mov x3, 120

	bl rectanguloLimitePantalla

	mov x0, 528
	add x1, x0, 16

	add x0, x0, x27
	add x1, x1, x27

	mov x2, 112
	mov x3, 120

	bl rectanguloLimitePantalla

	ldur lr, [sp] 
	add sp, sp, 8
	ret

luna:
	sub sp, sp, 8
	stur lr, [sp]

	// Color
	movz x7, 0xBDBD, lsl 00
	movk x7, 0xBD, lsl 16

	mov x0, 454				
	mov x1, 492				

	mov x2, 328	
	mov x3, 336	

	bl rectangulo

	mov x0, 440				
	mov x1, 504				

	mov x2, 336	
	mov x3, 344	

	bl rectangulo

	mov x0, 432				
	mov x1, 512				

	mov x2, 336	
	mov x3, 344	

	bl rectangulo

	mov x0, 424				
	mov x1, 520				

	mov x2, 344	
	mov x3, 352	

	bl rectangulo

	mov x0, 416				
	mov x1, 528				

	mov x2, 352	
	mov x3, 360	

	bl rectangulo

	mov x0, 408				
	mov x1, 536				

	mov x2, 360	
	mov x3, 368	

	bl rectangulo

	mov x0, 408				
	mov x1, 536				

	mov x2, 368	
	mov x3, 376	

	bl rectangulo

	mov x0, 408				
	mov x1, 536				

	mov x2, 376	
	mov x3, 384	

	bl rectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret


reflejoLuna:
	sub sp, sp, 8
	stur lr, [sp]
	
	// Color
	movz x7, 0x8e8e, lsl 00
	movk x7, 0x94, lsl 16

	mov x0, 454				
	mov x1, 492				

	mov x2, 432	
	mov x3, 440	

	bl rectangulo

	mov x0, 440				
	mov x1, 504				

	mov x2, 424	
	mov x3, 432	

	bl rectangulo

	mov x0, 424				
	mov x1, 520				

	mov x2, 416	
	mov x3, 424	

	bl rectangulo

	mov x0, 416				
	mov x1, 528				

	mov x2, 408	
	mov x3, 416	

	bl rectangulo

	mov x0, 408				
	mov x1, 536				

	mov x2, 400	
	mov x3, 408	

	bl rectangulo

	ldur lr, [sp] 
	add sp, sp, 8
	ret

trenDecoraciones:
	sub sp, sp, 8
	stur lr, [sp]

	// Color
	movz x7, 0x2929, lsl 00
	movk x7, 0x29, lsl 16

	mov x0, 256
	mov x1, 264

	mov x2, 224
	mov x3, 232

	bl rectangulo

	mov x0, 272
	mov x1, 280

	mov x2, 208
	mov x3, 216

	bl rectangulo

	mov x0, 296
	mov x1, 312

	mov x2, 208
	mov x3, 216

	bl rectangulo

	mov x0, 320
	mov x1, 336

	mov x2, 208
	mov x3, 216

	bl rectangulo

	// Color
	movz x7, 0x2121, lsl 00
	movk x7, 0x21, lsl 16

	mov x0, 280
	mov x1, 296

	mov x2, 192
	mov x3, 208

	bl rectangulo

	mov x0, 312
	mov x1, 320

	mov x2, 200
	mov x3, 208

	bl rectangulo

	mov x0, 336
	mov x1, 368

	mov x2, 192
	mov x3, 208

	bl rectangulo

	mov x0, 368
	mov x1, 376

	mov x2, 192
	mov x3, 200

	bl rectangulo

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

