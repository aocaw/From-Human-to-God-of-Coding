#Définie les valeurs maximals
LARGEURMAX = 5
HAUTEURMAX = 4 
PRIXM2 = 2

#demande a l'utilisateur quelle sont les largeur / hauteur
largeur = float(input("Donner la largeur de la planche ? \n"))
hauteur = float(input("Donner la hauteur de la planche ? \n"))

if largeur > LARGEURMAX:
    print("Désolé la largeur est trop grande")
elif hauteur > HAUTEURMAX: 
    print("Désolé la hauteur est trop grande")
else: 
    surface = hauteur * largeur 
    print(f"La surface est de {surface}m2\nLe prix sera de {surface * PRIXM2}CHF")
