Algoritmo AdivinarNumero
    Definir numerazo, intento Como Entero
    numerazo <- Azar(25) + 1 
    Escribir "Adiviná el numero entre 1 y 25"
    Repetir
        Leer intento
        Si intento = numerazo Entonces
            Escribir "Adivinaste el numero"
        Sino
            Si abs(intento - numerazo) <= 3 Entonces
                Escribir "Estás cercano. Intentá de nuevo:"
            Sino
                Escribir "Estás alejado. Intentá de nuevo:"
            FinSi
        FinSi
    Hasta Que intento = numerazo
FinAlgoritmo