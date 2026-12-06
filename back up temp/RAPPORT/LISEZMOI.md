# Rapport ELE3000 : Stabilisateur de flash motorisé

## Ouvrir dans TeXstudio
1. **Fichier → Ouvrir** : `main.tex`.
2. **Options → Document maître → Définir le document courant comme document maître explicite**
   (F5 compile alors tout le rapport, peu importe le fichier ouvert).
3. **Options → Configurer TeXstudio → Production** :
   - Compilateur par défaut : **pdfLaTeX**
   - Outil bibliographique par défaut : **Biber**
4. Première compilation : **F5**, **F8** (Biber), puis **F5** deux fois.
   Refaire F8 + F5 après avoir ajouté une référence dans `references.bib`.

## Structure
| Fichier / dossier | Rôle |
|---|---|
| `main.tex` | Document principal (ordre des sections) |
| `config/parametres.tex` | Titre, auteur, courriel, professeur, date, options |
| `config/style.tex` | Mise en page et présentation |
| `pages/` | Couverture, sommaire, sigles, quatrième de couverture |
| `sections/0_…` à `8_…` | Une section du plan par fichier |
| `annexes/` | A : matériel et caractéristiques des composants, B : modèle Simulink et code |
| `figures/` | Vos images (les logos sont dans `figures/logos/`) |
| `references.bib` | Références bibliographiques |

## Options (dans `config/parametres.tex`)
- `\guidefalse` : masque les encadrés « À rédiger » et « Graphique à insérer » (version finale).
- `\nouvellepagefalse` : les sections ne commencent plus sur une nouvelle page (environ 4 à 5 pages de moins).
- `\quatriemefalse` : retire la quatrième de couverture.

## Présentation
- Texte en noir et gris. Les couleurs de l'école n'apparaissent qu'à l'annonce des sections
  (carré du numéro et filet) et sur le numéro de page, en alternance : 1 rouge, 2 orange, 3 vert, 4 bleu.
- Figures, tableaux et équations numérotés par section : « Tableau 4.3 » = 3e tableau de la section 4.
  Légende **au-dessus** des tableaux, **sous** les figures.

## Macros utiles
| Macro | Résultat |
|---|---|
| `\figurePoly[0.8\linewidth]{nom}{Légende}{fig:etiquette}` | Insère `figures/nom.png/.pdf/.jpg`, ou un cadre « Figure à insérer » si le fichier n'existe pas encore |
| `\noteGraphique{Description}` | Encadré gris rappelant un graphique à insérer |
| `\begin{note}[Titre] … \end{note}` | Encadré gris (aussi `objectif`, `attention`, `retenir`, même style) |
| Tableau : `\toprule \ent{Col 1} & \ent{Col 2} \\ \midrule … \bottomrule` | Tableau sobre (filets horizontaux) |
| `\conforme`, `\partiel`, `\nonconforme`, `\aCompleter`, `\aMesurer` | Mentions pour les tableaux |
| `\cref{fig:…}` | Référence automatique (« la figure 3.1 », « le tableau 2.2 », « l'annexe A ») |
| `\qty{90}{\degree\per\second}`, `\ang{45}` | Unités au format français |

**Note :** dans le texte, mettez `\,:` avant un deux-points (espace fine). Pour `; ! ?`,
tapez simplement une espace avant le signe.
