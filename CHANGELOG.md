# Changelog Grinder

## 1.2.1 (25 déc. 2026)
- Une taille de fenêtre changée à la main (menu Plugin Size ou coin tiré à la souris) vaut tant que la session est ouverte, même si la fenêtre est fermée puis rouverte. Elle n'est plus enregistrée : à la réouverture du projet, la fenêtre est à la taille par défaut.

## 1.2.0 (25 déc. 2026)
- La fenêtre s'ouvre tout de suite à la bonne taille : la taille par défaut choisie, jamais une autre avant.
- Une taille changée dans une fenêtre (menu Plugin Size ou coin tiré à la souris) est gardée, à la taille exacte, et enregistrée avec le projet.
- Default Size : une taille par défaut pour ce plugin (This Plugin) ou pour tous les plugins NINE HANDS | DSP (All My Plugins). Le dernier choix gagne : il s'applique à toutes les fenêtres, dans tous les projets.
- Un preset rappelé ou une annulation ne change jamais la taille d'une fenêtre.

## 1.1.1 (25 déc. 2026)
- Barre de presets : les flèches ◀ ▶ restent toujours affichées, même pendant un réglage, et un clic agit aussi à ce moment-là.
- Le menu des presets s'ouvre centré sur la barre.
- L'écran des presets n'est plus jamais vide.
- Taille par défaut de la fenêtre : elle est gardée dans tous les cas (projet rouvert, chaîne ou preset rappelé), et les fenêtres déjà ouvertes la suivent.
- « * » après le nom du preset aussi quand un réglage change par automation ou en MIDI.
- Menus communs avec une majuscule à chaque mot.

## 1.1.0 (25 déc. 2026)
- Suréchantillonnage au choix : Off, 2X ou 4X (clic droit > Settings > Oversampling) ; 4X reste le réglage par défaut et les projets existants gardent leur réglage.
- INPUT et OUTPUT à 0 coupent complètement le son, et la course sous 1 descend doucement jusqu'au silence.
- Ratio 2:1 : genou encore plus progressif, qui s'élargit avec l'attaque et le relâchement.
- DIST 3 : un peu d'harmonique 2 en plus de l'harmonique 3, davantage quand le relâchement est court.
- BRIT : le grain augmente avec l'attaque, comme attendu au-delà de 3.
- Barre de réduction de gain : plus aucune crête manquée entre deux images, et toujours aucun scintillement.
- Voyant REDLINE : chaque écrêtage de la sortie allume le voyant, même très court.
- Ligne d'état : elle remplace le nom du preset sans fondu croisé, puis le nom revient ; noms des réglages avec une majuscule à chaque mot.
- Changement de preset : le nom s'affiche tout de suite, sans ligne d'état ni étoile « modifié ».
- Potards nets, sans flou de mouvement.
- Façade épurée : plus de cadres autour des zones ni de traits de séparation ; nouveau sous-titre.
- Menus avec une majuscule à chaque mot.
- Six nouveaux presets : Slow Opto Leveler, Soft Knee Smooth, Fast Peak Grab, Warm Bus Hold, Tape Squeeze 2:1, Room Crusher.
- Compilation locale sans git (dossier JUCE local, -DJUCE_DIR ou archive zip) avec build_windows.bat et build_macos.sh.

## 1.0.8 (20 déc. 2026)
- Nom de fabricant « Nine Hands DSP » au lieu de « NINE HANDS | DSP » : REAPER range désormais le plugin dans le dossier « Nine Hands DSP » (il coupait l'ancien nom au « | » et affichait « NINE HANDS »). Les projets existants retrouvent le plugin normalement.

## 1.0.7 (18 déc. 2026)
- Fusion de la version GitHub et de la version du NAS.
- Repris de GitHub : menu Plugin size > Default size (taille des nouvelles fenêtres), ligne d'état sans scintillement.
- Repris du NAS : vu-mètres sans scintillement (dernière valeur gardée entre deux paquets audio de REAPER), nom du preset affiché tout de suite au changement de preset, taille de fenêtre gardée pour la session seulement, compilation locale sans git (JUCE local ou archive zip).

## 1.0.6 (6 déc. 2026)
- Changement de preset (flèches, menu, A / B, MIDI) : le nom du preset s'affiche tout de suite, sans ligne d'état d'un réglage ni étoile « modifié » (plus de 2 réglages qui bougent dans la même image = changement de preset).
- Changement de preset : chaque réglage passe directement à sa valeur finale (avant, tout repassait par la valeur par défaut, et le son pouvait traiter un bloc avec ces valeurs intermédiaires).

## 1.0.5 (30 nov. 2026)
- Taille de la fenetre : a chaque ouverture d'un projet, d'une chaine ou d'un preset, la fenetre s'ouvre a la taille par defaut choisie (clic droit > Plugin size > Default size). Une taille choisie pour une seule fenetre reste valable jusqu'a la fermeture de REAPER.

