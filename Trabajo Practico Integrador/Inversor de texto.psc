Algoritmo InvertirTexto
    Definir texto, textoinver Como Cadena
    Definir i Como Entero
    
    Escribir "Ingrese una frase:"
    Leer texto
    textoinver <- ""
    Para i <- Longitud(texto) Hasta 1 Con Paso -1 Hacer
        textoinver <- textoinver + Subcadena(texto, i, i)
    FinPara
    
    Escribir "El texto invertido es: ", textoinver
FinAlgoritmo