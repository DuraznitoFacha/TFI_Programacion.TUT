# Pedir la altura para armar la estructura
h = int(input("Coloque la altura para la pirámide: "))

val = 1

# Bucle para controlar las filas
for fila in range(1, h + 1):
    
    # Bucle para meter los números en cada escalón
    for col in range(fila):
        print(val, end=" ")
        val += 1
        
    print() # Salto de línea al terminar la fila