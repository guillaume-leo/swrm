# Widgets `param_*` pour v8ui

Composants d'interface (mgraphics) pilotés par un dict de config et exposés à `pattrstorage`.

| Fichier             | Rôle                                                                          |
| ------------------- | ----------------------------------------------------------------------------- |
| `param_core.js`     | tout le code partagé : config, valeur, hover, layout, messages, interpolation |
| `param_toggle.js`   | bascule ON/OFF                                                                |
| `param_slider.js`   | slider avec zone valeur, molette à inertie, saisie clavier                    |
| `param_select.js`   | liste verticale, un item par ligne                                            |
| `param_template.js` | modèle pour créer un nouveau widget                                           |

Tous les fichiers sont dans le même dossier (celui du patch ou le search path). **Après modification de `param_core.js`, recréer les objets `v8ui`** (rouvrir le patch).

## Utilisation

```
[v8ui @filename param_slider.js @arguments n_cohorts]
```

L'argument est l'`id` : il sert à retrouver l'entrée dans le dict `params` et devient le scripting name de l'objet (donc le nom du client pour pattr/pattrstorage).

## Le dict `params`

```json
{
  "data": [
    { "id": "gain", "label": "Gain", "min": 0, "max": 1 },
    {
      "id": "n_cohorts",
      "label": "nb of cohorts",
      "min": 1,
      "max": 8,
      "is_int": 1,
      "interp": ["thresh", 0.8],
      "send": ["sim", "n_cohorts"]
    },
    {
      "id": "bounds",
      "label": "bounds behavior",
      "items": ["wrap", "bounce"],
      "default": 1
    },
    { "id": "enable", "label": "", "invisible": 1 }
  ]
}
```

Seul `id` est obligatoire. Tout le reste a un défaut. Résolution de chaque champ : **dict > défaut du widget > défaut du core**.

### Champs communs

| Champ       | Défaut          | Rôle                                                                                           |
| ----------- | --------------- | ---------------------------------------------------------------------------------------------- |
| `id`        | requis          | clé de recherche (comparée en texte, un id numérique est accepté)                              |
| `label`     | l'`id`          | texte affiché. `""` = aucun label. Tronqué avec « ... » si trop long                           |
| `send`      | aucun           | `["receveur", arg1, ...]` : la valeur est envoyée via `messnamed(receveur, arg1, ..., valeur)` |
| `default`   | selon le widget | valeur initiale (toggle 0, select 0, slider = `min`)                                           |
| `invisible` | 0               | `1` : scripting name vide, donc ignoré par pattr / pattrstorage                                |
| `interp`    | selon le widget | mode d'interpolation pattrstorage (voir plus bas)                                              |

### Champs spécifiques

| Widget | Champs                             |
| ------ | ---------------------------------- |
| toggle | aucun                              |
| slider | `min` (0), `max` (1), `is_int` (0) |
| select | `items` (liste de textes)          |

## Interpolation pattrstorage

Le core envoie `interp <id> <mode> [arg]` à l'objet `pattrstorage` trouvé par `this.patcher.getnamed("pattrstorage")` (constante `STORAGE_NAME` en tête de `param_core.js`). Envoi à 0, 500 ms et 2 s après la config (`INTERP_DELAYS`), car le pattrstorage peut ne pas exister ou ne pas encore connaître le client. Rien n'est envoyé pour un widget `invisible`.

| Valeur du champ `interp`            | Effet                                                       |
| ----------------------------------- | ----------------------------------------------------------- |
| `"off"`                             | pas d'interpolation                                         |
| `"linear"`                          | linéaire                                                    |
| `"thresh 0.5"` ou `["thresh", 0.5]` | valeur du 1er preset sous le seuil, du 2e à partir du seuil |
| `"ithresh 0.5"`                     | l'inverse                                                   |
| `"pow 2"`                           | courbe de puissance                                         |
| `"table nom"`                       | courbe lue dans une table                                   |

Défauts : slider `linear`, toggle et select `thresh 0.5`. Un mode inconnu affiche une erreur dans la console. Vérification : `getinterp <id>` envoyé au pattrstorage.

Limite : le chemin envoyé est l'`id`, donc le pattrstorage doit être dans le même patcher que les widgets.

## Messages acceptés par tous les widgets

| Message         | Effet                                                                         |
| --------------- | ----------------------------------------------------------------------------- |
| `int` / `float` | change la valeur (normalisée), sort, notifie pattr, redessine                 |
| `set <v>`       | change la valeur sans sortie                                                  |
| `bang`          | ressort la valeur courante                                                    |
| `reload`        | relit le dict (erreur dans la console si l'`id` est introuvable)              |
| `interp`        | renvoie le mode d'interpolation au pattrstorage (erreur s'il est introuvable) |

Sortie : l'outlet envoie la valeur seule (select : l'index). pattr : `getvalueof` / `setvalueof` (qui sort la valeur). Une valeur reçue avant le chargement de la config est mise en attente puis appliquée.

Le double-clic est ignoré (Max envoie déjà deux clics).

## Créer un widget

1. Copier `param_template.js` en `param_<nom>.js`.
2. Décrire le widget dans l'objet passé à `core.install(def, this)`.
3. Ne dessiner que le contrôle : le core fournit fond, coins de hover, label, curseur, valeur, config, messages.

### Clés de `def`

| Clé                                                             | Obligatoire | Rôle                                                                                           |
| --------------------------------------------------------------- | ----------- | ---------------------------------------------------------------------------------------------- |
| `name`                                                          | non         | nom dans les messages d'erreur                                                                 |
| `drawControl(g, rect, ctx)`                                     | **oui**     | dessine le contrôle dans `rect`                                                                |
| `layout`                                                        | non         | `"stacked"` (label au-dessus, défaut) ou `"inline"` (label à gauche)                           |
| `controlWidth(g, cfg, ctx)`                                     | si `inline` | largeur voulue par le contrôle                                                                 |
| `controlHeight(h, cfg)`                                         | non         | hauteur voulue en `stacked` (sinon toute la zone sous le label)                                |
| `defaults`                                                      | non         | défauts du widget (dont `interp`)                                                              |
| `fixConfig(cfg)`                                                | non         | corrige la config fusionnée                                                                    |
| `normalize(v, cfg)`                                             | non         | modèle de valeur (défaut : nombre, 0 si invalide)                                              |
| `hitTest(x, y, ctx)`                                            | non         | `true` sur les zones interactives (curseur main)                                               |
| `onClick`, `onDblClick`, `onDrag`, `onWheel`, `onKey`, `onMove` | non         | interactions. Un handler n'est installé que s'il est déclaré                                   |
| `onLeave(ctx)`, `onBlur(ctx)`, `onResize(w, h, ctx)`            | non         | cycle de vie                                                                                   |
| `onValue(v, source)`                                            | non         | valeur changée de l'extérieur (`"msg"`, `"set"`, `"pattr"`, `"config"`), jamais pour `ctx.set` |

Signatures des interactions : `onClick(x, y, ctx, e)`, `onDrag(x, y, ctx, e)`, `onMove(x, y, ctx)`, `onWheel(x, y, ctx, e)` (avec `e.dx`, `e.dy`), `onKey(keycode, char, ctx)` (retourne 1 si la touche est consommée). `e` contient `button`, `mod1`, `shift`, `caps`, `opt`, `ctrl`.

### Objet `ctx`

| Membre           | Contenu                                                                        |
| ---------------- | ------------------------------------------------------------------------------ |
| `value`          | valeur courante normalisée                                                     |
| `cfg`            | config fusionnée                                                               |
| `hover`          | 0 à 1, animé                                                                   |
| `hovered`        | souris sur l'objet                                                             |
| `rect`, `w`, `h` | zone du contrôle, taille de l'objet                                            |
| `set(v)`         | changement utilisateur : normalise, sort (si changé), notifie pattr, redessine |
| `setSilent(v)`   | normalise et redessine, sans sortie                                            |
| `redraw()`       | redessin throttlé                                                              |
| `col(nom)`       | couleur du thème : `ink`, `muted`, `track`, `white`, `edit`, `bg`              |

### Helpers exportés par le core

`core.norm.bool / clamp / int`, `core.draw.setCol / mixCol / roundedRect / text / textCentered / baselineIn / truncate`, `core.theme`, `core.PAD`.

## Constantes à connaître (`param_core.js`)

`CONFIG_DICT` (`"params"`), `FONT`, `FONT_SIZE`, `PAD`, `LABEL_H` (20 px de zone label en `stacked`), `STORAGE_NAME`, `INTERP_DELAYS`.

## Mise en page

- `stacked` : label en haut (20 px), contrôle centré dans le reste. Sans label : contrôle centré dans toute la hauteur.
- `inline` : label à gauche, contrôle calé à droite. Sans label : le contrôle prend toute la largeur.
- Hauteur utile du select : `20 + nombre d'items × 18` px pour tout afficher, sinon défilement à la molette.

## Points d'attention

- Modifier `param_core.js` demande de recréer les objets v8ui.
- `messnamed` reçoit une liste à plat (`receveur, extras..., valeur`).
- Pas de `localStorage` ni d'état partagé entre instances : tout l'état est dans la fermeture de `install()`.
