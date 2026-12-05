function y = filtre_calme(u, Te, tau, delta, v_max, median_on, t_recal, eps_recal)
%FILTRE_CALME  Rend la commande du servo plus calme (sans compensateur).
%   Code du bloc MATLAB Function « Filtre anti-nervosite » de SystemeControl.
%   Ce fichier sert de référence : le bloc contient une copie de ce code.
%
%   u         : correction d'angle (deg), sortie du Sum
%   Te        : période d'échantillonnage du bloc (s), doit valoir celle de LecteurV1
%   tau       : constante de temps du passe-bas (s), 0 = désactivé
%   delta     : angle mort (deg) : la sortie ne bouge pas tant que |écart| <= delta
%   v_max     : vitesse maximale de la sortie (deg/s), 0 = désactivé
%   median_on : 1 = filtre médian 3 points (rejette les chocs isolés)
%   t_recal   : durée (s) d'un petit écart stable avant recentrage, 0 = désactivé
%   eps_recal : écart minimal (deg) déclenchant le recentrage

persistent x1 x2 yf yh yr cnt
if isempty(x1)
    x1 = u; x2 = u; yf = u; yh = u; yr = u; cnt = 0;
end

% 1) Médian 3 points : un choc d'un seul échantillon est ignoré
if median_on > 0
    m = max(min(u, x1), min(max(u, x1), x2));
else
    m = u;
end
x2 = x1;
x1 = u;

% 2) Passe-bas du 1er ordre (moyenne exponentielle)
if tau > 0
    a = Te / (tau + Te);
else
    a = 1;
end
yf = yf + a * (m - yf);

% 3) Angle mort avec maintien : la sortie reste figée tant que |yf - yh| <= delta
d = yf - yh;
if abs(d) > delta
    yh  = yf;                      % grand mouvement : on suit sans retard
    cnt = 0;
elseif t_recal > 0 && abs(d) > eps_recal
    cnt = cnt + 1;                 % petit écart persistant
    if cnt * Te >= t_recal
        yh  = yf;                  % recentrage : erreur permanente ~ 0
        cnt = 0;
    end
else
    cnt = 0;
end

% 4) Limiteur de vitesse : évite les à-coups qui font bouger le montage
if v_max > 0
    pas = v_max * Te;
    yr  = yr + min(max(yh - yr, -pas), pas);
else
    yr = yh;
end

y = yr;
end
