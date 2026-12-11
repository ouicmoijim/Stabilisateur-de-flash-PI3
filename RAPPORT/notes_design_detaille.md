# Notes pour la section 4 (design détaillé)

## Références à citer (déjà dans references.bib)
- Filtre passe-bas du 1er ordre (étape 2 du filtre anti-nervosité) : `\cite{ele2611}`.
- Moment d'inertie (si utilisé pour le couple dynamique du servomoteur) : `\cite{phs1101}` (déjà cité pour le couple statique).
- Bus I2C (deux bus, adresses) : `\cite{ele3312}`.
- Équation de l'angle : renvoyer à `\cref{eq:angle-camera}` (cite `an3461`).
- Une entrée non citée n'apparaît pas dans la liste des références (biblatex).

Détails retirés ou à garder hors de la section 3.3 (design préliminaire).
Sources : `SystemeControl.slx`, `init_flash.m`, `moduleLecteur/`, `moduleAfficheur/`, `COMPENSATEUR/`.

## Fréquences de lecture et d'envoi (4.2 ou 4.4)
- Boutons : lus toutes les 40 ms (25 Hz), `Ts_boutons = 0.04`.
- GY-521 : lu toutes les 20 ms (50 Hz), `Ts_data = 0.02`. Le filtre anti-nervosité tourne à la même période (`Te`).
- Écran : rafraîchi toutes les 100 ms (10 Hz), `Ts_affichage = 0.1`.
- Pas de base du modèle : 10 ms (selon le bloc de la DEL de test).
- Blocs Rate Transition (angle désiré, mode, erreur) entre ces cadences.
- Fréquence de la commande MLI du servomoteur : inconnue (bloc Standard Servo Write, GPIO13). À vérifier.

## Lecture des paramètres
- Résistance de rappel interne, relâché = 1, enfoncé = 0. GPIO25 = moins, GPIO26 = mode, GPIO27 = plus.
- Bloc MATLAB Function « Module 1 » : détection de front, l'action se fait au relâchement (passage de 0 à 1). Un bouton maintenu compte une fois.
- Angles `[-90 -45 0 45 90]`, indice borné (min/max). Départ à 0° en mode manuel.

## Lecture de l'angle
- C++ (`LecteurV1.cpp`) intégré par IO Device Builder (bloc MATLAB System).
- Bus I2C 1 (`Wire1`), GPIO21 SDA, GPIO22 SCL, adresse 0x68. Réveil par le registre 0x6B = 0.
- Lecture de 4 octets à partir du registre 0x3D (a_y puis a_z, 16 bits signés).
- Calcul direct `atan2(ay, az) * 180/PI` (équation de la théorie, section 1). Gyroscope inutilisé.
- Aucune mise à zéro au démarrage. L'angle est absolu grâce à la gravité.

## Affichage
- `ModuleAfficheurV3.cpp`, bibliothèques Adafruit GFX et Adafruit OLED, intégré par IO Device Builder.
- Bus I2C 2 (`Wire`), GPIO23 SDA, GPIO18 SCL, adresse 0x3C.
- Affiche A/M en taille 2, puis `angle_DES:` et `erreur:` avec signe.

## Asservissement
- Mode A : angle désiré − angle de la caméra (bloc Sum), puis filtre anti-nervosité. Mode M : angle désiré seul, sans filtre.
- Bloc Switch selon le mode (retiré de 3.3).
- Filtre anti-nervosité (`filtre_calme_code.m`), en ordre : médian 3 points, passe-bas 1er ordre, angle mort avec maintien, recentrage après un petit écart stable, limiteur de vitesse.
  Valeurs confirmées dans le modèle (capture dans notes_references/, ne pas insérer) : Te = Ts_data = 0,02 s, tau = 0,1 s, delta = 2°, v_max = 300 °/s, médian activé, t_recal = 1 s, eps_recal = 0,5°.
- Conversion angle → commande (calibration) : gains 0,728 et -1, décalage 68,5. À expliquer avec la courbe de calibration (4.1).
- Envoi par Standard Servo Write sur GPIO13. Boucle ouverte.

## Autres
- DEL de test sur GPIO4, allumée 100 ms après un appui (test 4 du délai de réaction).
