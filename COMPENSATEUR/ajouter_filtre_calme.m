%% Insère (ou met à jour) le bloc « Filtre anti-nervosite » dans SystemeControl
%  Remplace le gain 999 (Gain4) entre Sum et Gain2.
%  Peut être relancé : si le bloc existe déjà, seul son code est mis à jour.

racine = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(racine,'moduleAfficheur','ModuleAfficheurV3'));
addpath(fullfile(racine,'moduleLecteur','LecteurV1'));

mdl = 'SystemeControl';
load_system(fullfile(racine,[mdl '.slx']));
sub = [mdl '/Filtre anti-nervosite'];
fcn = [sub '/filtre_calme'];

% Code du bloc = fichier de référence
code = fileread(fullfile(racine,'COMPENSATEUR','filtre_calme_code.m'));

if getSimulinkBlockHandle(sub) < 0
    % Sauvegarde avant modification
    copyfile(fullfile(racine,[mdl '.slx']), ...
             fullfile(racine,'backup',[mdl '_avant_filtre.slx']));

    pos = get_param([mdl '/Gain4'],'Position');
    delete_line(mdl,'Sum/1','Gain4/1');
    delete_line(mdl,'Gain4/1','Gain2/1');
    delete_block([mdl '/Gain4']);

    % Sous-système : Inport -> MATLAB Function -> Outport
    add_block('built-in/Subsystem', sub, 'Position', pos + [-20 -10 20 10], ...
              'BackgroundColor','lightBlue');
    add_block('simulink/Sources/In1',  [sub '/u'], 'Position',[40 53 70 67]);
    add_block('simulink/User-Defined Functions/MATLAB Function', fcn, ...
              'Position',[130 35 260 85]);
    add_block('simulink/Sinks/Out1', [sub '/y'], 'Position',[320 53 350 67]);

    % Masque : paramètres réglables par double-clic
    mo = Simulink.Mask.create(sub);
    mo.Type = 'Filtre anti-nervosite';
    mo.Description = ['Médian 3 pts -> passe-bas -> angle mort avec recentrage ' ...
                      '-> limiteur de vitesse. Mettre un paramètre à 0 le désactive.'];
    p = { 'Te'        'Période d''échantillonnage (s) = celle de LecteurV1' 'Ts_data'
          'tau'       'Constante de temps du passe-bas (s)'                 '0.1'
          'delta'     'Angle mort (deg)'                                    '2'
          'v_max'     'Vitesse maximale de la commande (deg/s)'             '300'
          'median_on' 'Filtre médian 3 points (1 = oui, 0 = non)'           '1'
          't_recal'   'Délai avant recentrage (s)'                          '1'
          'eps_recal' 'Écart minimal pour recentrer (deg)'                  '0.5' };
    for i = 1:size(p,1)
        mo.addParameter('Name',p{i,1},'Prompt',p{i,2},'Value',p{i,3});
    end
    set_param(sub,'MaskDisplay','disp(''Filtre\nanti-nervosité'')');

    add_line(mdl,'Sum/1','Filtre anti-nervosite/1','autorouting','smart');
    add_line(mdl,'Filtre anti-nervosite/1','Gain2/1','autorouting','smart');
end

% Code et portée des données du MATLAB Function
ch = sfroot().find('-isa','Stateflow.EMChart','Path',fcn);
ch.Script = code;
for n = {'Te','tau','delta','v_max','median_on','t_recal','eps_recal'}
    d = ch.find('-isa','Stateflow.Data','Name',n{1});
    d.Scope = 'Parameter';
end
try, add_line(sub,'u/1','filtre_calme/1','autorouting','smart'); catch, end  % déjà relié
try, add_line(sub,'filtre_calme/1','y/1','autorouting','smart'); catch, end

save_system(mdl);
fprintf('Bloc inséré : %s\n', sub);
