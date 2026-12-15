# Données et spécification de migration — extraction documentaire

**Statut : spécification, pas outil de migration. Production réellement déployée NON_CONFIRMEE.**

Sources : alias V7, V8 et ARCHIVE_NATIVE à résoudre dans l’inventaire général de mission. Aucun fichier SQLite de production n’a été ouvert, aucune ligne métier, aucun secret, aucune image ni configuration réseau complète n’est exporté. Les vues des schémas sont obtenues depuis le code, par compilation des seuls CREATE TABLE dans SQLite en mémoire.

## Portée des inventaires

- `schema_tables.csv` : **277 occurrences de définitions CREATE TABLE**, et non 277 tables réelles ou uniques de production. Une même table peut figurer dans V7, des sauvegardes imbriquées V7, la V8 courante et l’ancien socle natif.
- `schema_columns.csv` : **2 405 occurrences de colonnes des définitions de base**, pas des enregistrements métier. La présence d’un défaut est indiquée sans publier sa valeur.
- `schema_migrations.csv` : ALTER TABLE littéraux et emplacements de migrations dynamiques. Des dictionnaires de colonnes V7 nécessitent interprétation avant de reconstruire le schéma final.
- `schema_extraction_gaps.csv` : deux tentatives déclaratives de recréation de la table interne SQLite `sqlite_sequence`, refusées par SQLite lors de l’extraction. Ces emplacements appartiennent au service d’export et à sa copie historique ; ne pas traiter sqlite_sequence comme table métier à importer.
- Les clés étrangères et uniques sont extraites de chaque définition compilée. Les CHECK sont signalés ; les conditions critiques sont précisées ci-dessous. Les index ajoutés séparément et vues ne sont pas implicitement inclus dans ces CSV.
- Les bases effectivement présentes, leur `user_version`, leurs migrations appliquées et leur intégrité ne sont pas confirmés par cette lecture statique.

## Familles de données V8

| Magasin / source | Structures | Conservation requise |
|---|---|---|
| `camera-real.sqlite3`, `foundation.sqlite3` ; V8/database/ledger.py:8–27, industrial.py:122–157 | pieces, inspections, industrial_counts, industrial_cycle, bin_counter, counter_events | Garder séparés inspections réelles et banc simulé ; conserver identités pièce/token, référence, phase, verdict, horodatage et preuve. |
| `operateur.sqlite3` ; V8/ui/production_store.py:170–336,450–461 | machines, references_production, sequences, defauts, causes_arret, maintenance, rebuts, ia_captures, ia_events, arrets_machine, sessions_production, ordres_fabrication, import_of_pdfs, auto_controles ; station, documents, document_library, journal ; visual_control_runs/photos | Préserver contextes référence/OF/séquence, comptes de sessions et déclarations opérateur ; ne pas fusionner automatiquement NOK industriel et rebut déclaré. |
| `maintenance.sqlite3` ; V8/ui/CentreStore.py:19–27 | machine_maintenance_tasks, machine_maintenance_records | Gammes, périodicités et traces d’exécution ; conserver auteur et journée locale, sans publier données personnelles. |
| `vision-models/catalog.sqlite3` ; V8/ui/model_store.py:40–47 | models, assignments | Identité du modèle, nom descriptif, couple référence/phase et affectation. Revalider l’empreinte sur le fichier réel dans une migration privée. |
| `access.sqlite3` ; V8/ui/login.py:16–20 | account | Ne pas publier ni migrer des mots de passe dans le dépôt. Définir reprovisionnement/réinitialisation contrôlée ; hachages/sels restent données sensibles hors Git. |
| Documents et modèles ; V8/ui/production_store.py:704–722, model_store.py:112–134 | fichiers content-addressed, bibliothèques référence/séquence, ONNX | Migrer les métadonnées et vérifier les empreintes en environnement protégé ; ne pas placer les fichiers industriels dans le dépôt public. |

## Contrats de schéma industriel V8

- `pieces` : identifiant texte primaire ; référence obligatoire ; verdict contraint à OK/NOK ; date de création. L’identité de pièce est l’unité de dédoublonnage finale. Preuve : V8/database/ledger.py:16,39–46.
- `inspections` : token primaire, pièce/phase/verdict obligatoires, date et colonne `evidence` ajoutée en version 3. La relation `piece` est logique : aucun FOREIGN KEY n’est déclaré dans le CREATE historique. Ne pas inventer une FK existante. Preuve : ledger.py:22–27.
- `industrial_counts` : singleton contraint à 1 ; total/OK/NOK obligatoires. Trigger `industrial_piece_insert` incrémente après insertion dans pieces. Conserver la possibilité d’expliquer les valeurs après remise à zéro ; ne pas recalculer arbitrairement l’affichage depuis toutes les pièces anciennes. Preuve : industrial.py:124–133, reset_counts.
- `industrial_cycle` : singleton contraint à 1 ; état durable, pièce, token, phase, référence, verdict et code. Les colonnes ajoutées sont `piece_number` et `controls_mode`, cette dernière contraignant both/before/after. Au démarrage, tout état non IDLE devient RECOVERY. Ne pas importer une phase active comme autorisation automatique de reprendre un mouvement. Preuve : industrial.py:134–149.
- `bin_counter` : singleton et baseline ; `counter_events` conserve les remises à zéro avec ancien état des compteurs. Preuve : industrial.py:150–156.
- Les migrations doivent préserver le lien logique token → inspection → pièce même si un incident bloque la publication au robot après commit. Ne pas supprimer une inspection simplement parce que la pièce n’a pas reçu d’acquittement final.

## Migrations existantes

### Ledger V8

V8/database/ledger.py:12–27 : migration séquentielle user_version 0→1 (`pieces`), puis 1→2 (`inspections`), puis 2→3 (`evidence`). Une base existante non reconnue ou une version inconnue est rejetée. Les assertions portent sur user_version ; elles ne certifient pas automatiquement toutes les colonnes d’une base altérée.

V8/database/industrial.py:140–149 : ajouts conditionnels après PRAGMA table_info ; récupération de piece_number depuis l’union des identités déjà connues ; contrôles activés conservés. Une migration future doit reproduire la sémantique métier, pas recopier une valeur de compteur incohérente sans justification.

### Données métier V7

V7/database/migrations.py:107 et suivants : `application_migrations`, création conditionnelle puis ajouts de colonnes via dictionnaires. Les ALTER dynamiques sont recensés dans `schema_migrations.csv`. Le simple CREATE de base ne suffit pas à décrire la forme finale d’un poste ancien.

La vue `vue_kpi_sessions` est reconstruite par V7/database/migrations.py:16–104. Les index explicites de l’audit sont ajoutés aux lignes 173–175. La nouvelle spécification doit conserver l’intention des agrégats, les filtres et la définition du dénominateur ; pas seulement le nom de la vue.

### Héritage plus large que V8

V7 ajoute notamment utilisateurs/audit_log, nomenclature_lignes, outillages, gammes_reglage, planning_affectations, alertes_production, modbus_configuration, ichm_configuration et modbus_io_mappings (V7/database/migrations.py). L’absence de ces tables dans le magasin opérateur natif n’autorise pas leur abandon sans validation métier.

V7/core/vision/repository.py:39–48 définit un autre domaine `models/inspections/reviews/reports/model_history` dans la base de vision. **Les tables `models` et `inspections` V7 et V8 ne sont pas interchangeables** : affectations, identifiants, payload, statut, outcome et modèle sont différents.

V7/core/robot_io_names.py:2–23 définit noms des E/S et liaisons palettes. Préserver les intitulés et associations comme configuration industrielle protégée ; tout mappage Modbus explicitement identifié doit rejoindre l’inventaire canonique ; les indices de canaux HTTP restent distincts des adresses Modbus et rester non validée en cas de divergence.

## Configurations à préserver, valeurs non publiées

| Structure | Sens | Règle de reconstruction |
|---|---|---|
| `station.config` JSON | Contexte opérateur/référence/OF/séquence | Versionner son schéma futur ; vérifier références et compatibilité, ne pas recycler un ancien identifiant interne sans table de correspondance. |
| `vision-controls.json` | Mode phases, périphérique, confiance, règles de classes par modèle | Valider chaque règle par modèle/phase ; absence de règle = indisponible, jamais OK implicite. |
| Profils modèles V7 ; V7/core/vision/config.py:20–64 | Référence, phase, révision et profil moteur | Conserver provenance et révision ; traduire explicitement vers contrat futur, Hailo/CPU non équivalents. |
| Configuration Modbus machine externe et tables V7 | Endpoint, unité, temporisations et mappages | Conserver dans fichier local protégé, publier uniquement noms des champs et références de provenance. Aucun endpoint réel dans les livrables publics. |
| `vision-cpu.json`, recettes runtime temporaires, répertoires cpu-models | Recettes d’autres chemins CPU et dérivations au démarrage | Ne pas supposer qu’un fichier historique présent est la configuration active. StationVision reconstruit sa recette depuis contexte/catalogue/règles. |
| `snapshot.key` et compte local | Authentification sauvegarde et accès | Ne pas publier ni inclure dans les spécifications de schéma en clair ; organiser récupération privée et reprovisionnement. |
| Journaux JSONL et historiques | Incidents, reprises, événements opérateur | Politique de rétention et données personnelles ; conserver les preuves utiles hors dépôt public. |

## Plan de migration futur, soumis à validation

1. Geler les entrées sur un environnement privé de migration et créer une sauvegarde cohérente de chaque base via API SQLite. Aucune opération de ce type n’a été faite sur le matériel pendant cette mission.
2. Inventorier en lecture seule `table_info`, `foreign_key_list`, `index_list`, triggers, vues et user_version des copies autorisées ; comparer aux variantes statiques, identifier migrations appliquées.
3. Vérifier intégrité SQLite, orphelins logiques, identités dupliquées et cohérence des compteurs en distinguant incidents techniques, verdicts produit et déclarations opérateur.
4. Définir IDs stables et tables de correspondance, conservation des horodatages/fuseaux, auteur et provenance ; aucune renumérotation silencieuse des pièces/inspections.
5. Exporter un format intermédiaire versionné et protégé ; exclure secrets et images du dépôt ; vérifier empreintes et associations documentaire/modèle dans l’espace privé.
6. Importer dans une base cible neuve en transactions ; ne jamais déployer un schéma futur par modification directe de la base historique de production.
7. Comparer totaux par référence/période/verdict, cardinalités, liens et échantillons opérateur approuvés ; documenter les écarts et conserver rapport de réconciliation.
8. Rejouer les interruptions autour des commits et de l’activation ; revenir à l’ancienne station sans perdre les preuves nouvelles. Faire valider les résultats avant toute bascule.

## Risques à conserver dans le backlog

- Clé de sauvegarde non récupérable sur poste neuf si la carte d’origine est perdue ; preuve d’audit antérieure en dossier temporaire, non revalidée matériel ici.
- Deux renommages de restauration sans reprise idempotente ; interruption peut conserver les données dans l’ancien dossier tout en bloquant le chemin actif.
- Cohérence de sauvegarde assurée par base, pas transaction globale commune aux magasins.
- Base simulée et base réelle doivent rester séparées dans tous les exports.
- Les bases opérateur, industrielle, vision et maintenance ont des conventions et durées différentes ; leur fusion par noms de tables serait destructive.
- Reprise d’un cycle interrompu ne doit jamais recréer un OK ni incrémenter une pièce sans preuve valide.

## Provenance du working tree

La V7 accessible contient des modifications locales et fichiers non suivis préexistants. Les champs source_commit/source_branch situent le dépôt, sans attribuer ces modifications à HEAD. Les CSV indiquent source_worktree_status et source_file_sha256 pour distinguer fichier suivi conforme à HEAD, modifié ou non suivi/ignoré. La copie native V8 était propre lors de cette extraction. Aucune modification de ces anciens espaces n’est effectuée.
