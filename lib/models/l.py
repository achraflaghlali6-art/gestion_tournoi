
from tkinter import *
def calcul():

    notes = []
    notes.append(float(note1.get()))
    notes.append(float(note2.get()))
    notes.append(float(note3.get()))


  

    moyenne = sum(notes)/len(notes)
    maximum = max(notes)
    minimum = min(notes)
    resultat.config(text = "la moyenne est : "+str(round(moyenne,2)) +"\n le maximum est : "+str(maximum) + "\n le minimum est : "+str(minimum))
    


fen1 = Tk()
tex1 = Label(fen1 , text="Donner une note" )
tex1.pack()
note1 = Entry(fen1)
note1.pack()
tex1 = Label(fen1 , text="Donner une note" )
tex1.pack()
note2 = Entry(fen1)
note2.pack()
tex1 = Label(fen1 , text="Donner une note" )
tex1.pack()
note3 = Entry(fen1) 
note3.pack()
bou1 = Button(fen1 , text='Calcul' , command=calcul)
bou1.pack()


resultat = Label(fen1 , text="")
resultat.pack()
fen1.mainloop()


