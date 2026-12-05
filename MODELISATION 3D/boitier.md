# Boîtier sous la caméra – stabilisateur de flash
Je suis débutant sur Fusion. Travaille par petites étapes, en mm, et attends ma validation entre chaque étape. Si une info manque, demande-la au lieu de deviner. Ne modifie que ce que je demande.

## Composants (mm, mesurés au pied à coulisse)
- Plaque de prototypage (ESP32, OLED, GY-521, 3 boutons, connexions servo et convertisseur) : 60 × 80, hauteur max 25
- OLED 128×32 : 11.8 × 30 zone visible. Doit rester visible : fenêtre dans le boîtier.
- 3 boutons 6 × 6, rangée de 24 de long au total (espaces compris), l'hauteur est la même que l'écran
- Convertisseur 9V→5V : 53.3 × 27.7, hauteur max 18.8. Son bouton POWER doit être accessible de l'extérieur
- Pile 9 V : 26.2 x 17.3 x 52.5, reliée au convertisseur par un long fil
- Support 4 piles AA : 62 × 60 x 15

## Positions
- Sur la plaque : OLED, boutons, port USB de l'ESP32, sortie des fils du servo 
- Sur le convertisseur : bouton POWER
Le point de référence est le coté haut gauche de la plaque et les axes sont positif vers la droite et le bas. Le coté haut gauche de l'écran se situe à 43 x 39.3. Les boutons sont juste en dessous de l'écran et ils longent l'écran sur une distance de 24. Le port USB de l'ESP32 est à 3.6 x 12. Poour les fils du servo, une petite ouverture a gauche du boitier est suffisant.

## Contraintes
- Orientation : la face du dessus est contre la caméra, la vis 1/4"-20 sort par cette face. La vis mesure 1/4" × [5/8" ? 1/2" ?], tête de diamètre [À COMPLÉTER] et de hauteur [À COMPLÉTER]. Propose-moi une poche pour la tête.
- Les piles AA et la pile 9 V sont accessibles par une porte coulissante sur la face du dessous, imprimable sans supports.
- Le port USB de l'ESP32 doit rester accessible (programmation).
- Le GY-521 doit être fixé rigidement et aligné avec les axes de la caméra.
- Écran et boutons sur la face [À COMPLÉTER].
- Fabrication : impression 3D FDM, paroi 2 mm.
- Prévois du jeu : jeu_impression = 0.3 mm (pièces imprimées entre elles) et jeu_composants = 1 mm (autour de l'électronique).
- Toutes les cotes doivent être des User Parameters nommés dans Fusion (Modify > Change Parameters), jamais des valeurs écrites en dur.

## Suivi du projet (mis à jour le 2026-11-26)

### Décisions prises
- Méthode : Claude modélise directement dans Fusion via le serveur MCP `autodesk-fusion` (http://127.0.0.1:27182/mcp). Fusion doit être ouvert avec le serveur MCP actif. Claude écrit des scripts Python (API Fusion) qu'il exécute lui-même. Il fait une partie complète, puis je corrige.
- Noms des paramètres : minuscules avec `_`, préfixés par la pièce (`plaque_l`, `p9v_h`, `ep_paroi`…). Chaque paramètre a un commentaire.
- CLAUDE.md est prioritaire sur ce fichier.
- Plaque : 80 en x × 60 en y. La caméra pointe vers les -y.
- Boutons : commencent à x = 43, y = ecran_y + ecran_p.
- Disposition : la plaque est sur le dessus, avec l'écran et les boutons vers le haut. Le boîtier dépasse de la caméra pour ne pas les cacher. Toutes les piles sont en dessous, avec la grande face du support AA vers le bas (porte coulissante dessous). Le convertisseur est derrière le reste, ce qui laisse le bouton POWER libre.
- Fait à la main par moi (Claude ne s'en occupe pas) : la vis 1/4"-20, le trou du bouton POWER et l'export.
- Fermeture sans vis. x extérieur max 120 mm, hauteur minimale.
- La plaque (avec le GY-521 dessus) est simplement posée, sans fixation.
- Les dossiers `import/` et `adaptateurs.md` sont pour plus tard.

### État actuel du modèle (document Fusion « Boitier du bas »)
- 3 corps : **Boitier**, **Couvercle**, **Porte**. Dimensions extérieures : 100.2 × 97.7 × 53.0 mm (x × y × hauteur).
- Repère Fusion : origine = coin haut-gauche de la plaque. X Fusion = x plaque, Y Fusion = −y plaque, Z vers le haut.
- Empilement (de bas en haut) :
  - lèvre de 1.2 ;
  - porte de 2 (`z_fond`) ;
  - piles posées sur la porte : support AA à x 0–62, pile 9 V couchée à côté ;
  - rebords avant et arrière de 3 × 2 qui portent la plaque (`z_rebord`, `z_plaque`) ;
  - plaque de 25 ;
  - jeu de 1 ;
  - couvercle (`z_couv`).
- Convertisseur derrière, sur un plancher fixe, séparé des piles par une cloison. La cloison a un passage de fils de 20 mm au-dessus de la 9 V.
- Butées de la plaque : 2 à droite (x = 81) et 1 à l'arrière. À gauche, c'est le mur qui la retient.
- Couvercle : il glisse dans des rainures rectangulaires de 2 mm (parois latérales de 4 mm = `ep_lat`), entre par l'arrière et s'arrête sur le mur avant. Il a une seule ouverture qui couvre l'écran et les boutons (jeu de 1 mm).
- Porte : elle glisse dans le même type de rainures et sort par l'avant. Encoche pour le doigt de 20 × 8.
- Mur gauche : ouverture USB centrée sur y = 12, et ouverture pour les fils du servo.
- Timeline : 38 éléments, sans erreur. Les 19 esquisses sont entièrement contraintes et pilotées par environ 55 User Parameters.

### Hypothèses à vérifier / questions ouvertes
1. `servo_y = 45` : position de l'ouverture des fils du servo choisie au hasard.
2. Ouverture USB : faite très haute (du dessus des rebords jusqu'à 2 mm sous le couvercle), parce que la hauteur du port USB est inconnue.
3. Hauteur de l'écran et des boutons au-dessus du circuit : inconnue. S'ils sont moins hauts que 25 mm, les boutons seront à plus de 3 mm sous le dessus du couvercle, donc difficiles à presser. Solutions possibles : surélever la plaque ou ajouter des rallonges de boutons.
4. On suppose que la pile 9 V couchée (17.3) est la plus haute pièce de l'étage des piles (`z_rebord`).
5. Rien ne retient les piles quand la porte est ouverte. Faut-il ajouter des clips ?
6. La fente de la porte dans le mur avant crée un pont d'environ 96 mm à l'impression (léger affaissement possible).
7. Porte et couvercle tiennent par friction seulement, sans cran d'arrêt.
8. Le convertisseur est posé sans fixation.
9. Le document Fusion n'a pas été enregistré par Claude : enregistrer avant de fermer.

### Prochaine étape
Je vérifie le modèle et je donne mes corrections, ou je réponds aux questions 3 et 5.
