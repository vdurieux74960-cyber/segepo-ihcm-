# Intégration ECC

[README officiel consulté](https://github.com/affaan-m/ECC/blob/98f77d1ca4f7c0a4bbfa6272f980d4cedf9804c5/README.md). ECC propose un plugin Codex. Pour garder la sélection dans Git, nous utilisons des adaptations françaises locales au format SKILL.md, sans installer le plugin. Chaque fiche est une synthèse modifiée, version SEGEPO 1, issue du paquet ecc-universal 2.2.3 (package.json), commit commun 98f77d1ca4f7c0a4bbfa6272f980d4cedf9804c5, licence MIT reproduite ci-dessous. La version du paquet identifie la source commune.

## Périmètre de revue

Seuls les passages sélectionnés des fichiers Markdown amont servent de base. Les distributions complètes ne sont pas approuvées. Chaque dossier local contient uniquement SKILL.md, sans script, dépendance d’exécution, hook, MCP, accès réseau ou installation. Les outils évoqués pour le développement futur restent à décider. Les consignes AGENTS.md priment.

| Fiche locale | Sections sources | Usage et exclusions | SHA-256 du SKILL.md amont |
|---|---|---|---|
| segepo-change-impact | How It Works et Before the Change | Plan et revue des contrats. Renvois aux autres compétences ECC retirés. | b8d8a11417af8b84e93983a8eb682e3b9a16d04f926778eb635c96e90019bf18 |
| segepo-python-patterns | Type Hints et Memory and Performance | Conception et mesure Python. Exemples et installation isort exclus. | 103e0130dac33a49d26705fc5a2df804980fcab6a0138d65bc7f370a987d49f6 |
| segepo-python-testing | Core Testing Philosophy et Parametrization | TDD hors ligne. Exemples réseau et dépendances de test exclus. | 8f8c24020abbf953727c5995abce8aabeb28d2a593cbc39b7e5de36cf5002abd |
| segepo-security-review | Pre-Deployment Security Checklist | Revue de sécurité. Commandes npm et exemples web exclus. | 15e1ca87c81b225522172ad142c50adee42c13cdb24e59c1281f2f8c2043372e |
| segepo-verification-loop | Verification Phases et Target Acceptance | Preuves fonctionnelles et documentation. Hooks et commandes npm exclus. | 51c96784d046143446d3d574da20ea6c6c66e6b09e136aedc60807b7ada4030c |

## Reproduction et découverte

Restaurer le commit SEGEPO validé pour reproduire exactement les adaptations. Pour contrôler chaque origine, retirer le préfixe segepo- et utiliser le nom restant dans la commande suivante, depuis la racine, en définissant nom dans le shell.

```bash
set -o pipefail
curl -fsSL "https://raw.githubusercontent.com/affaan-m/ECC/98f77d1ca4f7c0a4bbfa6272f980d4cedf9804c5/skills/$nom/SKILL.md" | sha256sum
```

Comparer à la ligne correspondante. Pour toute évolution, examiner le diff amont, sa licence et les dépendances avant adaptation manuelle et revue indépendante. Ne jamais synchroniser automatiquement.

En nouvelle session à la racine, vérifier les cinq chemins .agents/skills/<nom>/SKILL.md dans Git. Codex peut indexer le nom et la description YAML pour sélection implicite ou invocation explicite par dollar suivi du nom. Contrôler les cinq noms dans le catalogue et demander à $segepo-change-impact une analyse documentaire sans écriture. Vérifier le chemin chargé. Si le catalogue Cloud ne les expose pas, lire les fiches manuellement et signaler la découverte automatique comme non validée.

## Qualification 000.2

Deux essais avec le client Codex 0.172.0-alpha.2 installé dans Cloud et un CODEX_HOME temporaire vierge ont interrogé skills/list avec forceReload. Les cinq fiches apparaissent activées, de portée repo, depuis /workspace/segepo-ihcm-. Le second essai confirme le même résultat depuis docs. Depuis /workspace, aucune des cinq fiches n’apparaît. Les catalogues de la conversation ne les exposaient pas non plus.

Ce résultat établit l’indexation locale. Pour clôturer F-01, lancer une nouvelle tâche Cloud sur la branche publiée et suivre le test de découverte ci-dessus. Conserver le chemin de la fiche invoquée et le résultat dans la PR. Le plugin officiel ECC reste absent.

## Licence amont

MIT License

Copyright (c) 2026 Affaan Mustafa

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## Reprise 000.4 depuis /workspace

Le client Codex recherche les compétences dans les dossiers parents du répertoire courant. Depuis /workspace il ne descend pas dans le dépôt. Sur une instance dédiée à SEGEPO, exécuter la commande suivante sur une branche vérifiée pendant la préparation de l’environnement, avant de démarrer le client. Le dossier utilisateur doit être accessible en écriture.

```bash
bash /workspace/segepo-ihcm-/tools/setup-ecc.sh
```

Dans la conversation de préparation de l’environnement dédié, sélectionner la branche qui contient le [script](../tools/setup-ecc.sh). Vérifier que le dépôt est monté au chemin indiqué. Exécuter la commande dans cette conversation puis choisir **Save for future chats** et attendre la fin de la publication. Ouvrir ensuite une tâche indépendante sur cet environnement. Avant toute réinstallation, vérifier le catalogue et invoquer $segepo-change-impact. Conserver la version de configuration, le commit, les cinq noms et le chemin chargé dans la PR. Si les liens manquent, laisser F-01 ouverte. Une publication Git seule ne capture pas le dossier utilisateur.


Ces liens rendent les fiches visibles à toutes les sessions de cet utilisateur sur cette instance et suivent les changements de branche. Réexaminer les fiches après modification. Un conflit interrompt la procédure sans écraser le chemin existant. Pour revenir en arrière, retirer uniquement les liens créés après vérification de leur cible avec readlink. Refaire la préparation si une nouvelle instance ne conserve pas ces liens.

Dans un nouveau client, interroger skills/list avec forceReload depuis /workspace, la racine du dépôt et docs. Attendre exactement cinq noms segepo- activés par dossier et vérifier que chaque chemin pointe vers la fiche Git correspondante. Le catalogue de la conversation Cloud doit être vérifié séparément selon la procédure F-01 ci-dessus.
