# Architecture, patrimoine et risques de reconstruction

**Lecture du patrimoine local uniquement ; aucune preuve de production actuelle. Aucun développement applicatif commencé.**

## Architectures distinctes

| Variante | Point d’entrée et preuve | Architecture constatée | Limite |
|---|---|---|---|
| V7 locale | V7/server.py ; V7/core/server_runtime.py ; V7/api/ ; V7/web/ | Serveur HTTP, routes métier, client navigateur/kiosk, modules vision/robot, base métier et magasins vision annexes | Nom de dossier « production » et historique Git ne prouvent pas quelle release tourne sur machine. |
| V8 native courante | V8/app/__main__.py:4,42 ; V8/supervision/service.py:37–105 | Superviseur Python → core.server + GUI Qt, worker vision séparé, transport Unix privé et Modbus TCP | Edition DEVELOPMENT ; pas de paquet d’installation native autonome versionné. |
| Ancien socle natif archivé | ARCHIVE_NATIVE/app/__main__.py ; deployment/ ; ARCHIVE_NATIVE/AGENTS.md | Autre variante foundation/native CPU, services et exigences distincts | Ne pas assimiler ses services/contrats à l’application complète du Pi reprise plus tard. |
| Copies imbriquées V7 | V7/backups/… et références dans CSV | Instantanés/restaurations d’anciens espaces de travail contenant parfois leurs propres modules | Présence de doublons et de versions différentes dans une arborescence ne signifie pas plusieurs moteurs tous actifs simultanément. |

## Schéma natif constaté

```mermaid
flowchart TD
  OS[Service OS externe, état déployé non confirmé] --> SUP[app / supervision]
  SUP --> CORE[core.server / IndustrialCell]
  SUP --> GUI[ui / Qt QML]
  GUI <-->|Unix IPC versionné, UID local| CORE
  CORE <-->|Modbus TCP, voir inventaire canonique| RB[Client robot ou simulateur, matériel non contacté]
  CORE --> ST[StationVision]
  ST --> VP[Processus vision CPU ou aperçu seul]
  VP --> CAM[Unique acquisition caméra / LatestFrameCamera]
  CAM --> NN[Modèle CPU local]
  CAM --> VIDEO[Socket vidéo RGB privé]
  VIDEO --> GUI
  CORE --> W[File bornée / writer SQLite industriel]
  W --> LEDGER[(Ledger et cycle durable)]
  GUI --> OP[(Magasins opérateur / maintenance / catalogue)]
  GUI --> MAN[Essais manuels ONNX / OpenCV]
```

Preuves : V8/supervision/service.py:76–94 ; core/server.py:17–31 ; vision/runtime.py:12–60 ; vision/camera.py:8–80 ; vision/video_stream.py:33–86 ; ui/__main__.py:139–160 ; database/industrial.py:26–43,101–120.

## Modules, processus et responsabilités

- **Supervision** : verrou instance et writer, démarrage core/GUI, heartbeat local et rotation de logs. `attempts` limite cumulativement les reprises worker ; un crash de la GUI supervisée arrête aussi le worker (service.py:71–79,97–105). Le test de gel graphique historique ne prouve pas l’indépendance d’un redémarrage réel de la GUI supervisée.
- **Core industriel** : état cycle, demandes/acquittements Modbus, contexte actif, défauts et publication. Il ne faut pas déplacer cette responsabilité dans la future GUI ou dans un appel ERP.
- **Persistance industrielle** : file bornée et un writer ; inspections tokenisées, pièce finale et compteurs. Les états de reprise et fenêtres commit/publication doivent devenir des contrats explicites.
- **StationVision** : reconstruit recette depuis la référence, les affectations et les règles, charge/valide modèle, refuse un task différent de detect dans le chemin natif (station.py:61–98).
- **Acquisition/vidéo** : un lecteur continu fournit dernière trame, vidéo et inférence ; copie RGB bornée et flux jusqu’à deux clients locaux. Les rectangles annotés du retour manuel ne sont pas une preuve d’inspection robot.
- **GUI et magasins** : Qt expose des objets métier qui modifient directement le magasin opérateur et le catalogue modèles. La protection de cycle et les rôles ne sont pas uniformes entre ces chemins.
- **Métrologie** : essai isolé de perpendicularité sur image, pas chaîne dimensionnelle calibrée ni verdict intégré automatique.
- **V7 vision** : architecture backend CPU/Hailo, paquets modèles, historique et révisions plus riche que la V8 courante sur certains domaines. Extraire les besoins et contrats, pas importer globalement le code.

## Duplications et versions imbriquées

`duplicates_exact.csv` donne **136 groupes de contenus Python identiques** entre sources accessibles, par empreinte exacte, avec chemins seulement. Cela signale des candidats d’analyse ; ce n’est ni une liste de suppressions ni une preuve que les imports sont interchangeables. Les fichiers différents avec fonction équivalente ne sont pas détectés par cette comparaison.

`code_symbols.csv` donne **3 121 symboles statiques** (fonctions/classes) issus des variantes non-test parcourues. Ces symboles ne sont pas des fonctionnalités validées ; leur présence facilite la traçabilité et la recherche d’appelants. Les imports dynamiques, fonctions passées en callback et routes QML/HTTP doivent rester vérifiés avant toute suppression future.

Causes locales constatées de multiplication :

1. Maintien V7 et V8 dans des worktrees distincts, avec archives explicites ; ne pas rompre leurs métadonnées Git historiques.
2. Conservation d’un ancien socle natif et d’une variante Mac après réorientation sur la source complète issue du Pi.
3. Copies de sauvegarde/restauration V7 imbriquées dans l’arborescence ; une recherche récursive sans qualification surestime le nombre de modules réellement actifs.
4. Reprise partielle de schémas, routes et logique métier V7 dans Qt natif ; mêmes noms de tables ou pages ne prouvent pas les mêmes contrats.
5. Services et activations externes non versionnés comme un paquet natif unique ; la provenance d’une application affichée dépend de la release OS sélectionnée.
6. Duplication des essais manuels ONNX et du moteur industriel : prétraitement, seuils et formats de sortie diffèrent ; exemple seuil manuel 25% dans model_store.py, confiance recette configurable dans vision/cpu.py.

## Restes et candidats à écarter du futur runtime

| Élément | Utilité actuelle | Précaution |
|---|---|---|
| AppleDouble `._*` | Métadonnées de transfert macOS, pas sources Python exploitables | Exclure des archives exécutables ; ne pas parser comme code, ne pas supprimer l’ancien patrimoine ici. |
| `ui/__main__.py.before-portrait` | Copie historique d’un ancien point d’entrée | Aucun appelant actif trouvé ; garder provenance documentaire, ne pas installer dans futur runtime. |
| Routes terminant en `.html` dans QML | Identifiants de navigation natifs compatibles historique | Ne prouvent pas présence d’un navigateur ; ne pas les supprimer sur simple suffixe. |
| `ui/StationBackup.qml` | Réellement chargé depuis Main.qml:93–98 | Ne pas le déclarer mort malgré composant updates alternatif dans Centre.qml. |
| Composant updates alternatif Centre.qml:257–262 | Vue documentaire historique non utilisée par route root correspondante | Élimination future après test du loader/navigation, pas suppression automatique. |
| Métrologie V7 et native | Même besoin 2D et implémentations apparentées | Centraliser contrat futur avec preuve de calibration/reprise, pas choisir au hasard une copie. |
| `simulation/` et simulateur Elfin | Tests et banc explicite --simulate | Nécessaire aux tests isolés ; empêcher chargement implicite en réel, ne pas supprimer comme code inutile. |
| Anciennes unités systemd dans ARCHIVE_NATIVE | Référence d’une variante de déploiement | Ne pas les utiliser comme preuve service actif ni comme nouvel installateur. |

## Sécurité et fiabilité à réécrire en contrats

- IPC : UID et droits de fichiers privés constituent un bon contrôle local, mais tous les processus du même compte restent dans la même frontière de confiance ; ce n’est pas un RBAC opérateur/admin.
- Login natif : sel/PBKDF2 et comparaison constante ; autorisations non uniformes pour sauvegarde, restauration, modèles et catalogues. Pas de politique de session complète démontrée.
- V7 : existence de secrets de maintenance et provisioning historique détectée. Aucune valeur n’est exportée. La reconstruction doit exiger provisioning privé et rôles, pas reprendre ces identifiants.
- Réseau : séparer serveur Modbus et opérations locales ; les contraintes d’adresse et le caractère TCP sans authentification applicative ne remplacent pas la segmentation réseau et la validation du pair autorisé.
- Modèles et USB : nom content-addressed et validation ONNX, mais pas de signature fournisseur ni quota uniforme ; ne pas considérer un hash de fichier comme validation qualité d’un modèle.
- Dépendances natives : paquet Qt figé et dépendances numériques partiellement ouvertes ; absence de lock complet/hashes/wheels reproductibles, psutil utilisé optionnellement mais non déclaré.
- Sauvegarde : clé HMAC liée au poste ; prévoir récupération privée de clé et restauration sur matériel neuf. Échange de dossiers en deux étapes non idempotent après arrêt brutal.
- Déploiement : aucune nouvelle application ni mise à jour n’est fournie par cette mission. Le futur installateur doit avoir manifest signé, paquet reproductible, migrations explicites et activation/retour arrière testés.
- Journaux et modèles doivent avoir quotas/rétention, métriques d’espace disque et alerte ; les rapports de quelques minutes ne qualifient pas plusieurs jours 24h/24.
- Notifications Telegram et immobilité physique robot : aucune fonctionnalité active confirmée dans la V8 ; ne pas créer une promesse documentaire sans source validée.

## Réutilisation des preuves et limites

La mission présente des constats statiques datés de l’extraction, pas une réexécution des essais antérieurs. Les rapports historiques de tests ou du banc de cinq minutes, lorsqu’ils sont référencés par l’inventaire, restent limités à leurs commits, machine, modèle et périmètre : analyses manuelles CPU, transport Modbus local, aucun mouvement robot validé. Ils ne suffisent ni à OPERATIONNEL_CONFIRME en production ni à la conformité sécurité machine.

Aucune mesure physique CPU/RAM/température/latence n’est réalisée ici ; aucune connexion au Pi. Les anciens journaux ne sont pas traités comme état de déploiement actuel. L’accès à l’ancien dépôt distant non confirmé et l’environnement Cloud non exploitable empêchent l’exhaustivité distante. Les adaptations ECC locales de la fondation 000 ont ensuite été retrouvées et lues manuellement ; le plugin officiel et l’invocation Cloud ne sont pas présumés disponibles.

## Recommandations de reconstruction documentaire

1. Un dépôt applicatif sans copies de sauvegardes ni versions imbriquées ; releases et sauvegardes hors arbre source.
2. Un inventaire Modbus canonique référencé par toutes les fiches ; séparer adresse, offset, bit et valeur de protocole.
3. Un moteur industriel autonome avec contrat de cycle et persistance ; interface cliente indépendante, incapable d’inventer un verdict.
4. Un modèle de données versionné avec migration privée vérifiée et sources conservées ; séparation real/sim explicite.
5. Un contrat vision commun aux tests manuels et automatiques : prétraitement, seuils, règles, modèles, provenance et durée.
6. Interfaces périphériques optionnelles CPU/Hailo/caméra, présence matériel validée ; comportement indisponible jamais assimilé conforme.
7. Rôles appliqués aux services métier, gestion de sessions et audit ; aucune clé/endpoint industriel dans dépôt public.
8. CI reproductible sur hôtes isolés ; scénarios panne/commit/ack/reprise ; banc matériel validé séparément après autorisation.

## Provenance du working tree

La V7 accessible contient des modifications locales et fichiers non suivis préexistants. Les champs source_commit/source_branch situent le dépôt, sans attribuer ces modifications à HEAD. Les CSV indiquent source_worktree_status et source_file_sha256 pour distinguer fichier suivi conforme à HEAD, modifié ou non suivi/ignoré. La copie native V8 était propre lors de cette extraction. Aucune modification de ces anciens espaces n’est effectuée.

## Divergence vision à ne pas reprendre

V7/core/vision/engines.py:62–67 récupère les polygones result.masks.xy ; V7/core/vision/packages.py:184 accepte detect ou segment ; V7/core/vision/pipeline.py:123–127 dessine les contours. Cela constitue une prise en charge CPU partielle de segmentation, pas une preuve de conformité après soudure. La V8 courante exige detect et ne reprend pas ce contrat de masque.

V7/core/vision/pipeline.py:133 donne historiquement OK lorsque best est absent, avant le traitement de règles explicites des lignes136–140. La future règle métier doit rendre distincts absence de détection, image inexploitable, défaut technique et pièce conforme. Ne jamais migrer implicitement cette sémantique historique.
