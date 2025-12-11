Algoritmo Carrera_Autos
	// JUEGO DE CARRERA DE AUTOS EN PSEINT
	
	// --- 1. Definición de Variables y Constantes ---
	
	// Las posiciones y la meta se definen como Enteros
	Definir PosAuto1, PosAuto2, Velocidad, i, Meta Como Entero
	// Las cadenas para el dibujo y el ganador como Caracter
	Definir DistanciaCarrera, Auto1, Auto2, Pista, Ganador Como Caracter
	
	// Definir la longitud de la carrera (META)
	Meta <- 100 // Ajusta este valor para hacer la pista más larga o corta
	
	// --- 2. Inicialización ---
	
	PosAuto1 <- 0
	PosAuto2 <- 0
	Auto1 <- "A1@>" // Carácter o pequeño dibujo para el auto 1
	Auto2 <- "A2#>" // Carácter o pequeño dibujo para el auto 2
	
	// Mensaje de inicio
	Borrar Pantalla
	Escribir "Presiona una tecla para iniciar la carrera de ", Meta, " pasos."
	Esperar Tecla
	
	// --- 3. Bucle Principal de la Carrera ---
	
	// La carrera continúa mientras AMBOS autos estén antes de la meta
	Mientras PosAuto1 < Meta Y PosAuto2 < Meta Hacer
		
		Borrar Pantalla // Limpia la pantalla en cada paso para crear el efecto de animación
		
		// --- A. Movimiento Auto 1 ---
		// Genera una velocidad aleatoria entre 1 y 3 (corregido: Aleatorio(1, 3))
		Velocidad <- Aleatorio(1, 3) 
		PosAuto1 <- PosAuto1 + Velocidad
		
		// --- B. Movimiento Auto 2 ---
		Velocidad <- Aleatorio(1, 3)
		PosAuto2 <- PosAuto2 + Velocidad
		
		// --- 4. Dibujo de la Pista (Función simplificada) ---
		
		Escribir "=======================================================================================================" // Borde Superior
		
		// *** Dibuja Auto 1 ***
		DistanciaCarrera <- ""
		// Crea una cadena con tantos espacios como la posición actual
		Para i <- 1 Hasta PosAuto1 Con Paso 1 Hacer
			DistanciaCarrera <- Concatenar(DistanciaCarrera, " ")
		FinPara
		
		// Imprime: [espacios] + [Auto1]
		Escribir Concatenar(DistanciaCarrera, Auto1)
		
		Escribir " " // Separador de pistas
		
		// *** Dibuja Auto 2 ***
		DistanciaCarrera <- ""
		Para i <- 1 Hasta PosAuto2 Con Paso 1 Hacer
			DistanciaCarrera <- Concatenar(DistanciaCarrera, " ")
		FinPara
		
		Escribir Concatenar(DistanciaCarrera, Auto2)
		
		Escribir "=======================================================================================================" // Borde Inferior
		Escribir "Meta: ", Meta, " | Pos. Auto 1: ", PosAuto1, " | Pos. Auto 2: ", PosAuto2
		
		// Espera un corto tiempo para que la animación sea visible
		Esperar 100 Milisegundos
		
	FinMientras
	
	// --- 5. Fin de la Carrera y Declaración del Ganador ---
	
	Borrar Pantalla
	
	// Quien tenga la posición más alta al final es el ganador
	Si PosAuto1 >= PosAuto2 Entonces
		Ganador <- "¡El Auto 1 (@>) ha ganado la carrera!"
	SiNo
		Ganador <- "¡El Auto 2 (#>) ha ganado la carrera!"
	FinSi
	
	Escribir ""
	Escribir "======================================================================================================="
	Escribir "                                        CARRERA FINALIZADA"
	Escribir "======================================================================================================="
	Escribir ""
	Escribir Ganador
	Escribir "Posición Final Auto 1: ", PosAuto1
	Escribir "Posición Final Auto 2: ", PosAuto2
	Escribir ""
	
FinAlgoritmo