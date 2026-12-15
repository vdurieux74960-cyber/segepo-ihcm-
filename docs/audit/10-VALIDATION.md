# 10 — Validation de l’extraction et revue indépendante

## Statut de mission

**EXTRACTION_DOCUMENTAIRE_LOCALE_PREPAREE. Clôture officielle BLOQUEE. Production NON_CONFIRMEE.**

Les livrables ne sont pas une application, une configuration opérationnelle, une réception machine ou une migration exécutée. Aucun ancien projet n’est modifié, aucune donnée industrielle réelle recopiée et aucun équipement contacté.

## Contrôles automatisés locaux

Résultats détaillés : [validation-results.json](validation-results.json).

- 76 observations de registres avec tous les champs documentaires requis, identifiants uniques et sélection opérationnelle interdite.
- 118 références de preuve de registres vérifiées contre les fichiers locaux : SHA-256 et bornes de ligne. Pour V7 modifiée, le SHA identifie le contenu et non le seul HEAD.
- Divergences rattachées aux fiches concernées, statut DIVERGENCE_NON_RESOLUE et commissioning bloqué ; aucune sélection automatique de variante.
- 81 fiches fonctionnelles ; statuts autorisés uniquement. Aucune OPERATIONNEL_CONFIRME déduite du code.
- 80 fiches E/S et états ; pas d’adresse Modbus attribuée aux canaux HTTP, signaux déduits ou indices simulés.
- 16 diagrammes Mermaid : les huit scénarios dans chacune des familles V7 et V8, sans mouvement robot supposé.
- Recherche de littéraux réseau industriels, clés privées, tokens usuels et chemins personnels dans les livrables publics : aucun publié. Les noms de champs secret/password ne sont pas des valeurs secrètes.
- Types de fichiers livrés exclusivement documentaires : Markdown, CSV, YAML, JSON et TSV. Aucun générateur Python, programme robot complet, base, modèle ou image industrielle.
- Comparaison avant/après de 599 fichiers V7 et 754 fichiers dans chacun des deux ensembles V8 suivis/non ignorés ; SHA, HEAD et état Git inchangés. Les 119 entrées V7 sales étaient préexistantes.

Ces contrôles de contenu ne sont pas une preuve d’absence universelle de secret dans tout l’historique ancien, ni une validation de câblage, de données de production ou d’un programme robot chargé.

## Revue indépendante Codex

Un agent Codex distinct de l’extraction examine les adresses, valeurs, références, divergences et limites. ECC n’étant pas disponible, cette revue n’est pas présentée comme une revue ECC ou une exécution Cloud.

La première revue a demandé : blocage explicite des fiches de registre concernées, représentation non ambiguë des plages UINT16, qualification des E/S HTTP versus capteurs, et correction d’une formulation pouvant confondre indices HTTP et registres Modbus. Ces remarques ont été prises en compte. Le [compte rendu final](11-REVUE-INDEPENDANTE.md) est joint. Statut : PASSED_DOCUMENTARY_SCOPE_WITH_EXTERNAL_BLOCKERS. Les corrections documentaires demandées ont été appliquées ; les blocages externes et industriels restent ouverts.

## Preuves antérieures, non réexécutées

Le rapport du 11 décembre 2026 et l’essai court du Pi sont des preuves historiques limitées à leur version et à leur périmètre. Les 83 tests précédemment réussis ne sont pas recomptés comme des tests exécutés durant cette mission. L’essai caméra/Modbus utilisait un client Modbus local au Pi et des analyses manuelles ; il ne valide ni échanges physiques robot ni endurance 24 h/24.

La mission présente utilise lecture statique, métadonnées Git, compilation de déclarations DDL dans SQLite mémoire et vérification documentaire. Aucun module applicatif n’est importé pour démarrer la machine ; aucun script de test susceptible d’accéder au matériel n’est lancé.

## Blocages externes et actions nécessaires

| Blocage | Constat | Action requise |
|---|---|---|
| Ancien GitHub | 404 avec le compte connecté | Accorder un accès lecture à l’ancien dépôt ; vérifier branches/tags/releases distants |
| Cloud | Environnement destination ready mais runnable=false ; ancien dépôt non attaché | Rendre l’environnement exécutable et y attacher les deux dépôts |
| ECC | Compétences absentes du catalogue/emplacements vérifiés | Fournir des compétences validées si leur usage reste obligatoire ; ne pas prétendre les avoir exécutées |
| AGENTS / mission 000 | Absents du dépôt destination au commit initial | Fournir les consignes/documents attendus et réconcilier la structure sans doublons |
| Production réelle | Non inspectée par interdiction | Faire fournir un relevé de release/configuration/programme robot dans une mission distincte autorisée |
| Cartes divergentes | Variantes code/documentation/exports non résolues | Valider chaque fonction et registre avec preuve machine ; ne pas choisir la plus récente |

## Critère de passage à la mission suivante

L’existence d’une pull request documentaire ne vaut pas validation du patrimoine pour l’exploitation. Une reconstruction doit partir de contrats explicitement acceptés, conserver les inconnues et ne transformer aucun champ null, signal absent, contrôle désactivé ou absence de réponse en conformité.
