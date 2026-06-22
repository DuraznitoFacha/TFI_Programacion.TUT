Algoritmo PromedioNumeros
    Definir numerazo, suma Como Real
    Definir contador Como Entero
    
    suma <- 0
    contador <- 0
    numerazo <- 0
    
    Escribir "Ingrese hasta 10 números positivos (un negativo para finalizar):"
    
    Mientras contador < 10 Y numerazo >= 0 Hacer
        Escribir "Ingrese el número ", contador + 1, ":"
        Leer numerazo
        
        Si numerazo >= 0 Entonces
            suma <- suma + numerazo
            contador <- contador + 1
        Sino
            Escribir "Ingresó un valor negativo. Finalizando carga..."
        FinSi
    FinMientras
    
    Si contador > 0 Entonces
        Escribir "El promedio de los números ingresados es: ", suma / contador
    Sino
        Escribir "No se ingresaron valores válidos para calcular el promedio."
    FinSi
FinAlgoritmo