# Stabilisateur de flash

**Auteur :** Jim Trépanier Martel
**Cours :** ELE3000, Projet personnel en génie électrique, Polytechnique Montréal (automne 2026)

Système qui oriente automatiquement un flash externe monté sur une caméra. Un capteur d'inclinaison mesure l'angle de la caméra, et un servomoteur fait pivoter le flash pour qu'il garde l'angle désiré, par exemple pointé vers le plafond pour une lumière diffuse, même quand le photographe passe du format paysage au format portrait.

## Fonctionnement

Le GY-521 mesure l'inclinaison de la caméra. L'ESP32 calcule la commande à envoyer au servomoteur, placé entre la caméra et le flash. Un filtre anti-nervosité adoucit cette commande pour éviter les mouvements brusques. Le signal de déclenchement ne passe pas par l'ESP32. Il va directement de la caméra au flash par un câble TTL, ce qui conserve toutes les fonctions i-TTL du flash.

Deux modes sont disponibles.

- **Automatique (A)** : le flash garde l'angle désiré par rapport à l'horizontale, même si la caméra bouge.
- **Manuel (M)** : le flash se place à l'angle désiré par rapport à la caméra.

Trois boutons permettent de diminuer l'angle, de l'augmenter et de changer de mode. Chaque appui déplace l'angle désiré de 45°, parmi -90°, -45°, 0°, 45° et 90°. L'écran OLED affiche le mode, l'angle désiré et l'erreur.

Le prototype est divisé en deux parties.

1. Un **boîtier imprimé en 3D, fixé sous la caméra** par une vis 1/4"-20 dans le trou pour trépied. Il contient l'ESP32, le GY-521, l'écran, les boutons, le module d'alimentation et les piles. Une porte coulissante donne accès aux piles et le couvercle s'enlève pour modifier le circuit.
2. Le **servomoteur**, relié par deux adaptateurs imprimés aux deux extrémités du câble TTL, entre la griffe de la caméra et le flash.

## Matériel

| Composant | Rôle |
|---|---|
| ESP32-WROOM-32 | Microcontrôleur |
| GY-521 (MPU-6050) | Mesure de l'angle de la caméra |
| Servomoteur numérique DS3218 | Rotation du flash |
| Écran OLED 0,91" WayinTop (128 × 32, I2C) | Affichage |
| Module d'alimentation ELEGOO Power MB V2 | Conversion 9 V vers 5 V pour l'ESP32, bouton POWER du système |
| 3 boutons-poussoirs | Réglage de l'angle et du mode |
| Câble TTL JJC FC-N3A (1,3 m) | Liaison i-TTL entre la caméra et le flash |
| Pièces imprimées en 3D (PLA) | Boîtier et adaptateurs du servomoteur |

L'ESP32 est alimenté par une pile 9 V reliée au module ELEGOO Power MB V2, dont le bouton POWER sert à mettre le système en marche. Le servomoteur est alimenté séparément par 4 piles AA.

Le système a été conçu pour la caméra **Nikon D5100** et le flash **Godox TT350n**. Le câble TTL utilisé est propre au système Nikon.

### Branchements

| Signal | Broche de l'ESP32 |
|---|---|
| Bouton angle - | GPIO25 |
| Bouton mode | GPIO26 |
| Bouton angle + | GPIO27 |
| Commande du servomoteur (MLI) | GPIO13 |
| I2C SDA du GY-521 (bus 1) | GPIO21 |
| I2C SCL du GY-521 (bus 1) | GPIO22 |
| I2C SDA de l'écran OLED (bus 2) | GPIO23 |
| I2C SCL de l'écran OLED (bus 2) | GPIO18 |

Les boutons utilisent la résistance de rappel interne (appuyé = 0).

## Résultats des tests

Chaque essai a été filmé à 30 images par seconde, puis analysé image par image dans Blender.

| Spécification | Cible | Résultat |
|---|---|---|
| Précision sur l'angle | ±5° | 2,25° en moyenne, 4° au maximum |
| Vitesse de rotation | ≥ 90°/s | 149,3°/s en mode manuel, 101,9°/s en mode automatique |
| Délai de réaction | ≤ 200 ms | 160 ms en moyenne |
| Angles prédéfinis | 5 angles | Pas de 45° à chaque appui |
| Modes de fonctionnement | Automatique et manuel | Les deux fonctionnent |
| Compatibilité TTL | Fonctionnelle | Fonctionne |

Toutes les spécifications sont respectées et le prototype est entièrement fonctionnel.

## Utilisation du code

1. Ouvrir MATLAB à la racine du projet.
2. Lancer `init_flash.m`. Il charge le modèle `SystemeControl.slx` et définit les paramètres (broches, angles, périodes d'échantillonnage).
3. Déployer le modèle sur l'ESP32 à partir de Simulink (cible « ESP32-WROOM (Arduino Compatible) »).

Le bloc « Filtre anti-nervosité » est déjà dans le modèle. Son code de référence est dans `COMPENSATEUR/filtre_calme_code.m`.

## Organisation du dépôt

| Dossier ou fichier | Contenu |
|---|---|
| `SystemeControl.slx`, `init_flash.m` | Modèle Simulink principal et script d'initialisation |
| `moduleLecteur/` | Module de lecture du GY-521 |
| `moduleAfficheur/` | Module d'affichage sur l'écran OLED |
| `COMPENSATEUR/` | Filtre anti-nervosité de la commande |
| `partitions.csv` | Table de partitions de l'ESP32 |
| `impression/` | Fichiers d'impression 3D (`.3mf`) du boîtier et des adaptateurs |
| `TESTS/` | Résultats des tests de validation |
| `RAPPORT/` | Rapport final (`main.pdf`) |
| `PRESENTATION/` | Affiche de présentation |

## Logiciels

- MATLAB et Simulink (modélisation du système et programmation de l'ESP32)
- Arduino IDE (tests des composants sur l'ESP32)
- VS Code (édition du code)
- Autodesk Fusion 360 (modélisation pour l'impression 3D)
- Blender (analyse vidéo image par image des tests)
- LaTeX (rapport)

## Photos et schémas

La photo du montage, le schéma du circuit et le modèle Simulink se trouvent dans la section 4 du rapport (`RAPPORT/main.pdf`).

## Site web

Une simulation interactive du stabilisateur se trouve sur [mon site](https://jimtrepaniermartel.ocmj.workers.dev/projets/electronique/#stabilisateur-de-flash), avec mes autres projets.
