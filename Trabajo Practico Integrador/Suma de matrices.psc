Algoritmo SumarMatrices
    Definir matriz_a, matriz_b, matriz_suma Como Real
    Definir f, c Como Entero
    Dimension matriz_a[2,2], matriz_b[2,2], matriz_suma[2,2]
    
    Escribir "--- Carga de la Matriz A ---"
    Para f <- 1 Hasta 2 Hacer
        Para c <- 1 Hasta 2 Hacer
            Escribir "Ingrese el valor para A[", f, ",", c, "]:"
            Leer matriz_a[f,c]
        FinPara
    FinPara
    
    Escribir "--- Carga de la Matriz B ---"
    Para f <- 1 Hasta 2 Hacer
        Para c <- 1 Hasta 2 Hacer
            Escribir "Ingrese el valor para B[", f, ",", c, "]:"
            Leer matriz_b[f,c]
        FinPara
    FinPara
    Escribir "--- Matriz Resultado de la Suma ---"
    Para f <- 1 Hasta 2 Hacer
        Para c <- 1 Hasta 2 Hacer
            matriz_suma[f,c] <- matriz_a[f,c] + matriz_b[f,c]
            Escribir Sin Saltar matriz_suma[f,c], " "
        FinPara
        Escribir ""
    FinPara
FinAlgoritmo