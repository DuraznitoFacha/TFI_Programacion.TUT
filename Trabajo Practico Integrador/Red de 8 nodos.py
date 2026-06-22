import networkx as nx
import matplotlib.pyplot as plt

mapa_red = {
    1: [2, 3],
    2: [3, 4],
    3: [4, 5],
    4: [5, 6],
    5: [6, 7],
    6: [7, 8],
    7: [8, 1],
    8: [1, 2]
}

opc = ""
while opc != "4":
    print("\n=============================")
    print("  Red 8 Nodos ")
    print("=============================")
    print("1. Mapa de conexiones")
    print("2. Ver un noido")
    print("3. Graficar red en pantalla")
    print("4. Finalizar")
    
    opc = input("Seleccione una opción: ")
    
    if opc == "1":
        print("\n--- Enlaces Directos Configurados ---")
        for origen, destinos in mapa_red.items():
            print(f"Nodo {origen} ---> Transmite a: Nodo {destinos[0]} y Nodo {destinos[1]}")
            
    elif opc == "2":
        id_nodo = int(input("Número de nodo a consultar (1-8): "))
        if id_nodo in mapa_red:
            vecinos = mapa_red[id_nodo]
            print(f"\n[OK] El Nodo {id_nodo} tiene comunicación directa con:")
            print(f"  -> Vía Principal: Nodo {vecinos[0]}")
            print(f"  -> Vía Secundaria: Nodo {vecinos[1]}")
        else:
            print("\n[!] Identificador de nodo no válido.")
            
    elif opc == "3":
        print("\nDibujando topología... Por favor espere.")
        try:       
            grafico = nx.DiGraph()
                   
            for origen, destinos in mapa_red.items():
                for d in destinos:
                    grafico.add_edge(f"N{origen}", f"N{d}")
            
            distribucion = nx.circular_layout(grafico)
            
            plt.figure(figsize=(6, 6))
            
            nx.draw_networkx_nodes(grafico, distribucion, node_size=800, node_color='teal')
            nx.draw_networkx_labels(grafico, distribucion, font_color='white', font_weight='bold')
            
            nx.draw_networkx_edges(
                grafico, distribucion, 
                arrows=True, 
                arrowstyle='-|>', 
                arrowsize=18,
                edge_color='dimgray',
                connectionstyle='arc3,rad=0.15', 
                width=1.2
            )
            
            plt.title("Topología de Red Direccionada - 8 Nodos", fontsize=12, pad=15)
            plt.axis('off')
            plt.show()
            
        except Exception as error:
            print(f"\n[Error de Renderizado] Falta instalar librerías gráficas. Detalle: {error}")
            
    elif opc == "4":
        print("\nCerrando monitor de red.")