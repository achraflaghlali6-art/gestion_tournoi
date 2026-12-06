n = int(input("donner un nombre : ")) 
T=[]
for i in range(n):
    x = int(input("sisie une valeur : "))
    T.append(x)
max = T[0]
position = 0
for i in range(1,n):
    if T[i] > max:
        max = T[i]
        position = i
    

print("le max est : ", T[i])
print("La position est : ",i)           

    
     
    
            
