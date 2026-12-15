# Registre des exigences

| ID | Besoin | Preuve attendue |
|---|---|---|
| F-01 | Reprendre la fondation dans Cloud | Inventaire Git et découverte des compétences sur nouvelle session |
| F-02 | Garantir une origine vérifiable des aides | Comparaison des empreintes ECC et revue du texte local |
| F-03 | Isoler le travail industriel | Diff sans code, accès matériel ni données historiques |
| F-04 | Gouverner les évolutions | Critères par mission, revue indépendante et accord humain |

## Périmètre futur de 001

Demander au lancement l’URL historique et une autorisation GitHub limitée à la lecture si elles manquent. Vérifier la lecture, figer le SHA et consulter les fichiers utiles séparément hors du dépôt actif. Aucune copie intégrale, écriture distante ou exécution de l’ancien projet.

Inventorier les adresses et types Modbus, entrées et sorties, séquences robot, commandes opérateur, contrôles avant et après soudure, modèles et configurations YOLO, compteurs, schémas et données SQLite, références, alarmes et diagnostics. Distinguer comportement observé, code présent et hypothèse. Documenter les fonctionnalités opérationnelles avec leur preuve, les contradictions et les inconnues. Ne publier aucune donnée sensible.

Pour chaque future exigence, consigner ID, source au commit et lignes, responsable, priorité, risque, résultat mesurable, test associé et statut. Les fonctions ci-dessus restent à confirmer.

## Mandat documentaire actuel MISSION001 — 15 décembre 2026

Ce mandat utilisateur autorise l’extraction documentaire, sans présumer l’approbation humaine de fusion de la fondation 000. Aucun développement des missions suivantes n’est ouvert.

| ID | Besoin et propriétaire | Preuve / sortie | État |
|---|---|---|---|
| M001-A | Sources/versions — coordination | docs/audit/01 et 02, empreintes et 29 commits locaux | Local documenté ; distant/production bloqués |
| M001-B | Registres/E/S — automatisme | YAML documentaire, 76 observations, 80 fiches E/S, divergences | Code sourcé ; aucune validation machine |
| M001-C | Protocole — automatisme/vision | 16 séquences, huit scénarios par famille | Constat statique, pas recette physique |
| M001-D | Fonctionnalités — architecture/vision | 81 fiches, maturités et risques | Aucun OPERATIONNEL_CONFIRME sans preuve |
| M001-E | Migration — données/qualité | Schémas déclaratifs et conservation ; zéro ligne métier copiée | Spécification, pas outil ni migration |
| M001-F | Ancienne architecture — architecture/qualité | Cartographie et doublons sourcés | Aucun ancien fichier corrigé |
| M001-G | Extraction — coordination | docs/audit et inventaire non opérationnel, manifestes | PR documentaire en brouillon |
| M001-H | Vérification — réviseur distinct | Avis indépendant, hashes, liens, normal/optimisé | Publication documentaire seulement ; clôture bloquée |

Risque commun : confusion entre preuve de code, donnée de banc, description historique et équipement réellement installé. Les champs inconnus restent inconnus et toute divergence interdit l’usage opérationnel.
