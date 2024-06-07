# Laboratorio 2 - Organizacion del Computador 2024


## Participantes
- Antonio Garcia Aballay - [antonio.garcia@mi.unc.edu.ar](mailto:antonio.garcia@mi.unc.edu.ar) - DNI: 43925635
- Jana Bianco - [jana.bianco@mi.unc.edu.ar](mailto:jana.bianco@mi.unc.edu.ar) - DNI: 44194037
- Javier Sebastián Benítez - [javier.benitez@mi.unc.edu.ar](mailto:javier.benitez@mi.unc.edu.ar) - DNI: 44752851


## Ejercicios realizados e historia
### Ejercicio 1
Imagen Pixel Art.
Muestra un tren viajando al atardecer sobre un puente elevado sobre el mar.

### Ejercicio 2
Animacion estilo Pixel Art.
Comienza con el tren en su estación, en una noche estrellada. Pasados unos segundos el tren enciende sus luces y acelera progresivamente avanzando sobre un puente elevado sobre el mar, alcanzando su velocidad estándar, dejando la estación atrás.


* En el ejercicio 2 se incluyen constantes para cambiar el tiempo de delay a conveniencia.


## Estructura

* *[app.s](app.s)* Incluye llamadas a funciones que pintan los elementos en pantalla, y todo lo necesario para crear la animacion.
* *[objetos.s](objetos.s)* Incluye los llamados a funciones (con parametros) encargadas de pintar los objetos en pantalla.
* *[formas.s](formas.s)* Incluye las implementaciones de las funciones encargadas de pintar los objetos en pantalla, en especifico las formas rectangulo y triangulo.

* *[start.s](start.s)* Este archivo realiza la inicialización del hardware.
* *[Makefile](Makefile)* Archivo que describe como construir el software (que ensamblador utilizar, que salida generar, etc).
* *[memmap](memmap)* Este archivo contiene la descripción de la distribución de la memoria del programa y donde colocar cada sección.

* *README.md* este archivo.