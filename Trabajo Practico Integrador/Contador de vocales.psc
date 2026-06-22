Algoritmo ContadorVocales
    Definir frase, letra Como Cadena
    Definir i, vocales Como Entero
    
    Escribir "Ingrese una palabra o frase:"
    Leer frase
    
    cantidad_vocales <- 0
    
    Para i <- 1 Hasta Longitud(frase) Con Paso 1 Hacer
        letra <- Mayusculas(Subcadena(frase, i, i))
        Si letra="A" O letra="E" O letra="I" O letra="O" O letra="U" Entonces
            vocales <- vocales + 1
        FinSi
    FinPara
    
    Escribir "La frase contiene ", vocales, " vocales."
FinAlgoritmo