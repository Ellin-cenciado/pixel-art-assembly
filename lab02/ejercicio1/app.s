	.include "objetos.s"
	
	.equ SCREEN_WIDTH,   640
	.equ SCREEN_HEIGH,   480
	.equ BITS_PER_PIXEL, 32
	
	.globl main

main:
	// x0 contiene la direccion base del framebuffer
	mov x19, x0 // Guarda la dirección base del framebuffer en x19
	mov x20, SCREEN_WIDTH
	mov x21, SCREEN_HEIGH
	//---------------- CODE HERE ------------------------------------
// FUNCIONES

	bl fondo
	bl estrellas
	bl sol
	bl montanas
	bl columnas
	bl sombras
	bl viaPrincipal
	bl tren
	bl luzPrincipal

	
	b InfLoop

	//---------------------------------------------------------------
	// Infinite Loop

InfLoop:
	b InfLoop
