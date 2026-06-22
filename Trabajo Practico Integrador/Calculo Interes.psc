Algoritmo CalculoInteres
    Definir capital, tiempo, interes, tasa Como Real
    tasa <- 0.05
    Escribir "La tasa de interés actual es de: ", tasa * 100, "%"
    Escribir "Ingrese el capital inicial:"
    Leer capital
    Escribir "Ingrese el tiempo:"
    Leer tiempo
    interes <- capital * tasa * tiempo
    Escribir "El interés simple generado es: ", interes
FinAlgoritmo