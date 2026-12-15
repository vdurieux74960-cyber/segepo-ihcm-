# 02 — Versions et production

| Candidat | Preuves accessibles | Conclusion |
|---|---|---|
| V7 7.1.1 | version.json : date 2026-11-17, build 20261117-7.1.1-compteurs, source_dirty=true ; CHANGELOG et modifications locales | Version déclarée, pas un état reproductible de production |
| Tag reference/v7.1.1-local-20261127 | Tag local vers ec7c6f986519 ; annotation mentionnant un snapshot externe | Référence locale d’intention ; snapshot et installation non certifiés |
| V8 alpha.1 / alpha industriel | Tag v8.0.0-alpha.1 vers 5ea5db80d23b ; ancien socle avec bancs | Développement/expérimental, pas la V8 complète utilisée ensuite |
| Ancien cache origin/feature/v8-native | 12cad295675d, 617 fichiers | Pointeur distant local ancien ; aucune preuve de synchronisation actuelle |
| V8 native complète | bb93118e ; ui/Version.js build 20261211.12, canal Développement ; SOURCE_PI.json décrit origine 20261210.4 et code déployé déclaré | Développement local identifiable ; déclaration historique de déploiement, non vérification actuelle |
| Dossier V9 REFONTE | Même HEAD bb93118e et mêmes fichiers Git que V8 | Copie/worktree de V8, pas une reconstruction nouvelle |
| Nouveau dépôt indépendant | main : README seul à 00e353a ; fondation 000 sur branche séparée 3b684148, PR nº 1 initialement non fusionnée, puis fusionnée pendant la livraison (4840b479) | Destination documentaire ; aucun logiciel industriel nouveau |

## État de production

**Version réellement déployée : NON_CONFIRMEE. Dernière version stable réceptionnée : NON_ETABLIE.** Les noms V7-production, les dates de commits, le dernier build et les anciens comptes rendus ne suffisent pas. Aucun accès au matériel n’a été réalisé.

Pour lever ce blocage lors d’une mission expressément autorisée : obtenir un relevé signé/traçable de l’installation (release, SHA, configuration sélectionnée, programme robot et cartographie), sans lancer de commande industrielle. Ne sélectionner aucun registre sur la seule base de sa récence.

## Divergences importantes

- V7 mélange télémétrie/commandes Elfin HTTP/Engine.IO et serveur Modbus caméra ; V8 native réduit ce périmètre et garde des E/S de banc simulées.
- Les anciens guides de caméra ne correspondent pas tous au protocole effectivement codé dans les dernières sources locales.
- Certains paramètres V7 sont des changements non committés et ne peuvent pas être justifiés par un lien GitHub au commit de base.
- La chaîne manuelle ONNX et le cycle industriel Ultralytics V8 ne sont pas équivalents.
- Le comportement du service systemd dépend d’éléments externes non versionnés avec la V8 complète.
