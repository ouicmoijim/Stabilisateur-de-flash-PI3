%% ========================================================================
%  Projet   : Stabilisation d'un flash de caméra (asservissement PID)
%  Auteur   : Jim Trépanier Martel (2384853)
%  Cours    : ELE3000
%% ========================================================================

clear; clc; close all;

%% ajout de path

oldpath = path;
path(oldpath,'C:\Ecole\ELE3000\moduleAfficheur\ModuleAfficheurV3')
oldpath = path;
path(oldpath,'C:\Ecole\ELE3000\moduleLecteur\LecteurV1')

%% 1. Initialisation de l'ESP32
modele = 'SystemeControl';
carte  = 'ESP32-WROOM (Arduino Compatible)';

load_system(modele);

%% 2. MODULE : lire paramètres utilisateur
% Boutons (pull-up interne : appuyé = 0, relâché = 1)
pin_moins = 25;                 % GPIO25 : angle -
pin_plus  = 26;                 % GPIO26 : angle +
pin_mode  = 27;                 % GPIO27 : mode

angles = [-90 -45 0 45 90];     % angles possibles (degrée)
idx_a0 = 3;                     % indice de départ : angle 0 (MATLAB compte à partir de 1)
idx_m0 = 0;                     % mode de départ : 0 = manuel, 1 = automatique

Ts_boutons = 0.1;              % période de lecture des boutons (s)



%% 3. MODULE : afficher
Ts_affichage = 0.2;             % rafraîchissement de l'écran (s) : 5 Hz
% I2C : SDA = GPIO23, SCL = GPIO18
% le texte fice a été fait sur Arduino IDE