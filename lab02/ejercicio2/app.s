.include "objetos.s"

.equ DELAY_ANIMATION,	26		//default: 26

.equ SCREEN_WIDTH,   	640
.equ SCREEN_HEIGH,   	480
.equ BITS_PER_PIXEL, 	32
.equ FRAMEBUFFERSIZE,   (SCREEN_WIDTH * SCREEN_HEIGH * BITS_PER_PIXEL / 8)

.globl main

main:
	// x0 contiene la direccion base del framebuffer
	mov x19, x0         // Guarda la dirección base del framebuffer en x19 (primer framebuffer)
	ldr x22, =FRAMEBUFFERSIZE
	add x22, x19, x22  // Calcula la dirección del segundo framebuffer y la guarda en x22
	mov x20, SCREEN_WIDTH
	mov x21, SCREEN_HEIGH

	// Framebuffer actual (1 o 2)
	mov x17, #1 // 1 indica el primer framebuffer (x19), 2 indica el segundo framebuffer (x22)

	mov x12, x19

	//---------------- CODE HERE ------------------------------------

	bl fondoEstatico
	bl estacion
	bl tren
	bl mountains
	bl reflejoLuna
	bl mountainsReflex
	bl puenteMov
	bl movimiento

	b InfLoop

// FUNCIONES

movimiento:
	sub sp, sp, 8
	stur lr, [sp]

	mov x23, 10				// Setea frames entre velocidades de aceleracion
	mov x24, 3				// Comienzo de velocidad de puente
	mov x25, 15				// Aceleracion maxima puente

	mov x26, 0				// Seteo velocidad inicial mountains
	mov x27, 0				// Seteo velocidad inical puente

	mov x14, 344			// Contador para controlar que la estacion no se pinte luego de salir de pantalla

	mov x18, 320			// Contador para primer animacion inicial

loopInicial:
	bl mar
	bl reflejoLuna
	bl detallesMar
	bl mountainsReflexStatic
	bl puenteMov
	cmp x18, 200
	b.gt skipPrenderLuces
	bl luzPrincipal
	bl tren
	bl vagonesLuces
skipPrenderLuces:
	bl delay_animation
	bl swapFrameBuffers
	add x26, x26, 2
	sub x18, x18, 2
	cmp x18, xzr
	b.gt loopInicial




	mov x18, 640			// Cantidad de pixeles que se ejecuta la animacion
	b loopMovimiento

resetx26:
	mov x26, 0
	b loopMovimiento
resetx27:
	mov x27, 0
	b loopMovimiento

loopMovimiento:
	bl fondoEstatico
	cmp x14, 640
	b.gt skipEstacion
	bl estacion
skipEstacion:
	bl luzPrincipal
	bl tren
	bl vagonesLuces
	bl mountains
	bl reflejoLuna
	bl detallesMar
	bl mountainsReflex
	bl puenteMov
	bl delay_animation

	bl swapFrameBuffers

	cmp x26, x18
	b.ge resetx26
	cmp x27, x18
	b.ge resetx27

	cmp x24, x25
	b.ge skipAcelaracionInicial

	subs x23, x23, 1
	b.ne skipX24Add1
	add x24, x24, 1
	mov x23, 8
skipX24Add1:
	add x26, x26, 1
	add x27, x27, x24
	add x14, x14, x24

	b loopMovimiento

skipAcelaracionInicial:

	add x26, x26, 3
	add x27, x27, 15
	add x14, x14, x27
	b loopMovimiento
endMovimiento:
	add sp, sp, 8
	ldur lr, [sp]
	ret




swapFrameBuffers:
	sub sp, sp, 8
	stur x14, [sp]
	// Seleccionar el framebuffer de destino basado en el framebuffer actual
	cmp x17, 1
	b.eq use_framebuffer2

use_framebuffer1:
	mov x12, x22  // Fuente: segundo framebuffer
	mov x13, x19  // Destino: primer framebuffer
	b copy_buffers

use_framebuffer2:
	mov x12, x19  // Fuente: primer framebuffer
	mov x13, x22  // Destino: segundo framebuffer

copy_buffers:
	ldr x16, =FRAMEBUFFERSIZE
copy_loop:
	ldrb w14, [x12], #1
	strb w14, [x13], #1
	subs x16, x16, #1
	b.ne copy_loop

	// Alternar el framebuffer actual
	cmp x17, 1
	b.eq set_framebuffer2
set_framebuffer1:
	mov x17, 1
	b end_swapFrameBuffers
set_framebuffer2:
	mov x17, 2

end_swapFrameBuffers:
	ldur x14, [sp]
	add sp, sp, 8
	ret


delay_animation:
	sub sp, sp, 8
	stur x15, [sp]

	mov x15, 1
	lsl x15, x15, DELAY_ANIMATION
delayloop_animation:
	sub x15, x15, 1
	cbnz x15, delayloop_animation

	ldur x15, [sp]
	add sp, sp, 8
	ret

//---------------------------------------------------------------
// Infinite Loop

InfLoop:
	b InfLoop
