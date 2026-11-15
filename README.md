%--------- Auteur ---------%
    Jim Trépanier Martel
%--------------------------%

# Stabilisateur de flash

Système qui stabilise un flash externe monté sur une caméra grâce à un servomoteur et à un capteur d'inclinaison. Un asservissement (PID) corrige en temps réel l'angle du flash. C'était mon projet intégrateur de 3e année à Polytechnique Montréal pour le cours de ELE3000.

## Fonctionnement

Le GY-521 mesure l'inclinaison de la caméra. Le microcontrôleur calcule la correction et commande le servomoteur placé entre la caméra et le flash.

Deux modes sont disponibles :

- **Automatique (A)** : le flash garde l'angle désiré par rapport à l'horizontale, même si la caméra bouge.
- **Manuel (M)** : le flash se stabilise rapidement à l'angle désiré par rapport à la caméra.

Trois boutons permettent de diminuer l'angle, de l'augmenter et de changer de mode. L'écran OLED affiche le mode, l'angle désiré et l'erreur.

## Matériel

| Composant | Rôle |
|---|---|
| ESP32-WROOM-32 | Microcontrôleur |
| GY-521 (MPU-6050) | Mesure de l'angle |
| Servomoteur numérique DS3218 | Rotation du flash |
| Écran OLED 0,91" | Affichage |
| Convertisseur 9 V vers 5 V ELEGOO | Alimentation de l'ESP32 |
| 3 boutons | Réglage de l'angle et du mode |
| 1 interrupteur | Mise en marche |

L'alimentation se fait avec une batterie 9V à connecter au convertisseur ainsi qu'avec 4 batteries AA
pour l'alimentation du servomoteur.


Le système a été conçu pour la caméra **Nikon D5100** et le flash **Godox TT350n**.

## Logiciels

- MATLAB et Simulink (modélisation du système et programmation)
- Arduino IDE (Tests des composants sur l'ESP32)
- VS Code (édition du code)
- Autodesk Fusion 360 (modélisation pour l'impression 3D)

## Incertitudes et spécifications

| Spécification | Valeur |
|---|---|
| Vitesse maximale de rotation du servomoteur | À mesurer |
| Incertitude sur l'angle final reçu | À mesurer |
| Temps de réaction du système | À mesurer |

## Photos et schémas

À ajouter : photo du montage, schéma du circuit, modèle Simulink._
