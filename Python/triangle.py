#pose la question et attend que tu écrives une réponse.
hauteur = int(input("Quelle hauteur veux tu ? "))
#Le programme sait maintenant qu'il doit fabriquer un triangle de tant de lignes.

#Cette ligne demande à Python de répéter des instructions plusieurs fois
# si x = 4 alors valeurs de x = 0,1,2,3.
for x in range(hauteur):
    #print(" " * (hauteur - x - 1) = calcule des espaces | tours 1 = 4 - 0 - 1 donc 3 espaces et affiche 
    # tant d'espace vide " "
#"*" * (2*x+1) = - "*" représente une étoile. * signifie qu'on répète cette étoile.
#       2*x+1 calcule combien d'étoiles afficher
#       tour 1 = 2*0+1 = 1 donc 1 etoiles 2 eme tour 2*1+1 = 3 etoiles.
    print(" " * (hauteur - x - 1)+ "*" *(2*x+1))