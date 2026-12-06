n = int(input("donner la taille du tableau : "))
T=[]
for i in range(n):
    x = int(input("donner la valeur a ajouter : "))
    T.append(x)

val = int(input("Donner la valeur a chercher : "))    
present = False
i=0
while present == False and i < n:
    if T[i] == val :
        present = True
    else:
        i = i+1


if present == True:
    print("La valeur est trouvé :" , val)
else :
    print("la valeur ne se trouve pas dans cette tableau")    


                