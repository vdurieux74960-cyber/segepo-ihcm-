# Travailler dans Codex Cloud

Observation 000 dans /workspace/segepo-ihcm- sur Debian 13 x86_64, noyau 6.18.64. Branche initiale work et main distante au commit 00e353a0bbe408eb3a554fea96c126f2028693df. Seul README.md était suivi. Branche préparée mission-000-cloud-foundation.

Git 2.56.1, Python 3.12.14 avec PyYAML, Node 24.22.3, npm 11.19.1 et gh disponibles. Codex CLI 0.172.0-alpha.2 détecté avec avertissement de création d’alias en lecture seule. Aucun second client requis. pytest et ruff absents du PATH initial.

La session fournit shell isolé, édition du dépôt et catalogue de compétences. Écriture locale sous /workspace et /tmp avec chemins protégés. Accès réseau soumis aux paramètres de la tâche. Lecture Git HTTPS du dépôt officiel et d’ECC et lecture HTTPS de api.github.com et raw.githubusercontent.com réussies. Aucun droit de push, création de PR, administration ou accès historique vérifié. Préserver le proxy Git fourni.

## Reprise

1. Sélectionner la branche contenant la fondation. Dans le dépôt existant, vérifier avec git status -sb, git rev-parse HEAD et git ls-remote origin refs/heads/main. Préserver le travail présent.
2. Lire AGENTS.md et vérifier le jalon autorisé. Contrôler les compétences selon ECC.md. Aucun service à lancer pour 000.
3. Relier le diff aux exigences et suivre VALIDATION.md. Préparer une PR dédiée vers main avec risques, tests et limites. Attendre la revue indépendante et la décision humaine.

La reprise intersession repose sur les commits disponibles sur GitHub après publication de la branche. Une branche seulement locale ne garantit pas cette reprise. Les instantanés Cloud publiés peuvent conserver les outils. Ne dépendre ni de /tmp, ni de processus actifs, ni d’identifiants persistants.
