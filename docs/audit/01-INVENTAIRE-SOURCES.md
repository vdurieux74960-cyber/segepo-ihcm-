# 01 — Inventaire des sources accessibles

## Sources locales identifiées

| ID | Ensemble | Branche | Base Git | État initial |
|---|---|---|---|---|
| V7-WORKTREE | Ancien projet V7 | developpement | ec7c6f986519df72ca5b60d9a435d16bfd7faf8b | 71 modifications suivies, 48 entrées non suivies |
| V8-NATIVE | V8 native complète, SEGEPO_NATIVE/ | feature/v8-native | bb93118efff2a81fde50f25d8ea744bf5b6d0565 | propre |
| V8-REFONTE-COPY | Dossier nommé SEGEPO IHM V9 REFONTE, espace final dans le nom local | SEGEPO-IHM-V9-REFONTE- | bb93118efff2a81fde50f25d8ea744bf5b6d0565 | propre, même contenu Git que V8-NATIVE |

Le nom V9 du troisième dossier ne représente donc pas une nouvelle implémentation indépendante. Le dépôt GitHub de destination est distinct de ces sources.

## Méthode de traçabilité

[sources-files.csv](sources-files.csv) contient chemins relatifs, branche, commit de base, état de fichier et SHA-256 des fichiers suivis et non ignorés présents. Aucun contenu source n’y est copié. Pour un fichier V7 modifié/non suivi, le commit de base **ne suffit pas** à identifier le contenu audité : son SHA-256 et son statut sont indispensables. Les numéros de ligne se rapportent aux octets identifiés par cette empreinte.

[source-refs.json](source-refs.json) conserve les 11 références Git localement connues. [git-history-files.csv](git-history-files.csv) fournit les noms/blobs des arbres historiques hors environnements tiers ; [history-counts.json](history-counts.json) conserve aussi les comptes des fichiers tiers/générés exclus.

## Historique accessible

Six arbres distincts aux extrémités des références locales ont été inventoriés : branches FRIST et sauvegarde historique, developpement, alpha industriel, ancien pointeur origin/feature/v8-native et V8 courante. Deux anciennes branches contiennent chacune environ 19 518 fichiers de dépendances/génération ; ils ne sont ni recopiés ni considérés comme du patrimoine fonctionnel propriétaire.

Des archives versionnées et variantes locales existent : héritage V7, ancien socle natif CPU, ancienne variante Mac et base complète récupérée du Pi. Les doublons sont rapprochés par empreinte, pas par nom de dossier. Les modèles, données et images ne sont pas transférés.

## Couverture et exclusions

L’extraction métier cible sources Python/JavaScript, configurations, scripts robot JSON, SQL, documentation et tests pertinents. Les binaires ne sont pas exécutés. Les guides PDF et anciens rapports ne constituent pas une preuve de déploiement. Les archives/sauvegardes sont inventoriées sans transférer de données métier.

Les références locales ne prouvent pas l’état actuel de GitHub. Les références dites remotes sont des caches locaux non rafraîchis : aucun fetch de l’ancien dépôt et aucune branche historique modifiée pendant la mission. Les releases GitHub non accessibles restent NON_VERIFIEES.

## Alias complémentaires des annexes

- `V7/` = V7-WORKTREE, chemin relatif à la racine ancienne V7.
- `V8/` = V8-NATIVE/SEGEPO_NATIVE, chemin relatif au paquet natif actif.
- `ARCHIVE_NATIVE/` = V8-NATIVE/Archives-versionnees/etat-avant-base-pi-6e402290/SEGEPO_NATIVE.

Les sauvegardes imbriquées V7 sont classées HISTORICAL_BACKUP ; les fichiers de test ne constituent pas une configuration de production. Une origine de fonctionnalité V7/V8 dans la matrice indique une famille où elle est observée, pas la preuve du tout premier commit d’introduction.

29 commits localement accessibles ont été inventoriés dans [commit-history.tsv](commit-history.tsv). La recherche historique Modbus hors dépendances couvre 1 857 occurrences chemin/commit, correspondant à 77 blobs distincts. Les 17 contenus spécifiquement retenus pour les cartes et protocoles V7 sont coalescés dans modbus-source-variants.json. Ce sous-ensemble ne transforme pas les 77 candidats en 77 cartes validées.
