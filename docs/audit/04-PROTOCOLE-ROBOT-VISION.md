# 04 — Reconstruction documentaire robot / vision

**Comportements observés dans des sources locales, non réceptionnés sur machine.** Les deux familles restent séparées. L’inventaire unique d’adresses est [modbus.inventory.yaml](../../config/modbus.inventory.yaml). Aucun diagramme n’est une instruction de commande physique.

- Partie A : protocole V7 actuel et divergences historiques.
- Partie B : protocole natif V8.
- Chacune comporte les huit scénarios demandés. Les valeurs 1/2/3/4 sont des codes, jamais des adresses.
- Les prescriptions futures sont distinctes : présence qualifiée, défaut sans conformité, délais robot bornés, reprise opérateur, transaction avant publication et idempotence. Elles ne sont pas affirmées opérationnelles.

# Partie A — V7

# Extraction du protocole V7 — documentaire, jamais configuration machine

Périmètre : copie locale `V7-production`, branche `developpement`, HEAD `ec7c6f986519df72ca5b60d9a435d16bfd7faf8b`, plus fichiers non enregistrés dont les SHA256 sont dans `config/modbus.inventory.yaml` (profil V7-WORKTREE), `communication_profiles.V7-WORKTREE` dans le YAML et `modbus-source-variants.json`. `version.json` déclare 7.1.1/build 20261117-7.1.1-compteurs, `source_dirty:true`. Aucune connexion au Pi/robot, aucune validation physique. La version installée demeure **NON_CONFIRMEE**.

Le présent examen de sources est statique et local. Les adaptations ECC retrouvées sur la fondation 000 ont été lues manuellement pour la consolidation finale ; aucun plugin ECC ni tâche Cloud n’a été exécuté. Les autres références Git et archives sont coalescées par SHA256 dans `modbus-source-variants.json`. Les fichiers racines et les archives ne sont pas sélectionnés comme production par leur date.

## Sources de référence et divergence bloquante

L’unique inventaire d’adresses de cette extraction est `config/modbus.inventory.yaml` (profil V7-WORKTREE) ; les schémas utilisent ses noms fonctionnels, sans seconde liste de numéros. Les paramètres et sens de communication sont dans `communication_profiles.V7-WORKTREE` dans le YAML. Les adresses réseau brutes sont **exclusivement** dans la configuration réseau locale protégée hors dépôt mode0600, à ne pas copier dans le dépôt destination. Les 8 exports robot et leurs 224 signaux sont dans `robot-export-observations.json` ; les 2 conflits nom/UUID sont dans `robot_symbol_reference_conflicts` dans le YAML.

Code courant : `core/modbus_exchange.py:64-101,138-177,224-240`; machine d’état : `core/camera_protocol.py:62-162,197-199`; persistance : `core/camera_cycle_repository.py`. Toutes les preuves contiennent branche/commit, chemin, ligne et SHA256 du contenu réellement lu. Les contenus non enregistrés ne sont pas attribués à tort au seul commit HEAD.

La variante actuelle utilise une commande robot 0/1/2. Les documents historiques décrivent un compteur de demande avec phase et pièce dans des registres distincts. Ils sont conservés comme **DIVERGENCE_NON_RESOLUE**, pas effacés ni appliqués. Même blocage pour le résultat technique9 historique, le moment du comptage, l’énumération robot `funCode="2"`, la configuration remappable et le rôle d’OpenCV. Détails et sources : `source_conflicts` dans le YAML.

## Rôles et données transportées

Le robot est client TCP ; le Pi est serveur. Il n’existe pas ici de client Modbus applicatif qui écrive des commandes de mouvement dans le robot. Les appels réels de mouvement/IO passent par une autre interface HTTP Elfin, séparée du protocole caméra. Les valeurs 1/2 des demandes, 1..4 des résultats, 0..4 des états et les masques de passage sont des **valeurs**, pas des adresses physiques.

`funCode="2"` dans les exports JSON est une valeur de configuration du fournisseur ; sa correspondance au code fonction réseau n’est pas prouvée. Le serveur logiciel accepte FC03/FC06/FC16. Les FC01/02/04/05/15 ne sont pas exposées par son validateur. Aucun offset caché +1 n’apparaît dans les surcharges `getValues/setValues` ; elles reçoivent directement l’adresse du PDU. Les noms `M_1_n` sont symboliques, pas une notation universelle one-based.

## Séquence constatée dans le code courant

- La commande0 arme. Une commande1/2 identique à la précédente est ignorée ; le robot doit conserver sa demande durant l’analyse puis repasser par0.
- Un changement non nul durant analyse/résultat ou sans armement crée un défaut. Il n’y a pas de file de demandes simultanées ; les écritures sont sérialisées par verrou de contexte.
- La commande1 crée pièce/cycle/token internes. La commande2 requiert le passage avant conforme acquitté, même référence, sauf logique spéciale de contrôle désactivé ; le robot ne fournit pas le token.
- Le résultat vérifie demande interne, phase et token ; un ancien résultat est refusé. Un résultat retransmis identiquement à l’état prêt renvoie l’instantané sans recomptage.
- Le statut2 conserve le résultat jusqu’à commande0. Le robot doit mémoriser sa branche avant cet acquittement, qui remet le résultat à0.
- Avant NOK ou après OK/NOK finalise une seule fois par cycle UUID. Avant OK ne finalise pas encore si après est requis. Les contrôles désactivés peuvent renvoyer un code de poursuite1/3 sans détection ; le journal le distingue, mais le registre résultat ne porte pas cette distinction. Les compteurs et messages nécessitent donc connaître la sélection des contrôles.
- Temps par défaut : analyse30s, contact5s. Le tick serveur est de0,1s. L’historique de lecture du moniteur est borné/logué1fois/s : ce n’est pas une preuve de cadence robot. Les100..250ms sont une recommandation documentaire, pas une mesure.
- Heartbeat optionnel : si exigé, surveille son changement ; sinon, contact mis à jour lorsqu’on lit le statut configuré ou écrit la commande configurée. Le dernier contact `None` n’est pas à lui seul un timeout dans `tick`; au déclenchement habituel, l’écriture de commande établit ce contact.
- Défaut technique : état3 ou4, résultat0, jeton invalidé ; aucune analyse tardive ne produit un OK. Toutefois le code courant **réarme automatiquement après commande0 en état3/4**, donc une boucle de zéro robot peut abandonner un défaut. Ce constat ne constitue pas une recommandation pour la future version.
- Redémarrage : l’état durable non idle devient défaut ; armement initial faux, demande précédente effacée. Les totaux restent conservés. Une commande0 après redémarrage peut préparer un nouveau cycle ; réconcilier la pièce manuellement reste nécessaire.

## Diagrammes de séquence — comportement constaté

Les trois participants sont des rôles logiciels ; aucune trajectoire ou commande physique n’est supposée. Les attentes robot ci-dessous décrivent le dialogue attendu par les notes et les exports, mais leurs délais ne sont pas prouvés exécutables : les fichiers `robot/CDSA_2/*A_VALIDER.json` restent à valider dans l’éditeur Elfin.

### 1. Avant soudure conforme

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant D as Analyse et SQLite
 R->>P: commande0 (armer)
 P-->>R: disponible, résultat0
 R->>P: commande1
 P->>D: nouvelle pièce, jeton, capture/analyse
 P-->>R: analyse, phase avant
 D-->>P: OK + jeton actif
 P->>D: enregistrer résultat avant
 P-->>R: prêt, résultat1
 Note over R: mémoriser décision avant acquittement
 R->>P: commande0
 P-->>R: disponible, résultat0
 Note over P,D: attend après si requis ; pas encore de total final
```

### 2. Avant soudure non conforme

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant D as Analyse et SQLite
 R->>P: commande0 puis commande1
 P->>D: analyse avant sous jeton unique
 D-->>P: NOK
 P->>D: finalisation unique, total et NOK
 P-->>R: prêt, résultat2
 Note over R: mémoriser branche rejet ; trajectoire non qualifiée ici
 R->>P: commande0
 P-->>R: disponible, résultat0
```

### 3. Après soudure conforme

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant D as Analyse et SQLite
 Note over R,P: avant OK déjà acquitté, même pièce et référence
 R->>P: commande2
 P->>D: analyse après, nouveau jeton pour même cycle
 D-->>P: conforme
 P->>D: finalisation unique, total et OK
 P-->>R: prêt, résultat3
 Note over R: mémoriser décision finale
 R->>P: commande0
 P-->>R: disponible, résultat0
```

### 4. Après soudure non conforme

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant D as Analyse et SQLite
 Note over R,P: avant OK acquitté
 R->>P: commande2
 P->>D: analyse après
 D-->>P: non conforme
 P->>D: finalisation unique, total et NOK
 P-->>R: prêt, résultat4
 Note over R: mémoriser branche NOK
 R->>P: commande0
 P-->>R: disponible, résultat0
```

### 5. Perte de communication Modbus

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant D as SQLite
 R->>P: demande active
 Note over R,P: plus de lecture statut / plus de heartbeat requis
 P->>P: tick constate contact trop ancien
 P->>D: défaut et jeton invalidé
 Note over P: état3, résultat0 ; pas de nouvelle finalisation
 R--xP: lectures réseau en échec
 Note over R: réaction matérielle réelle non vérifiée
 Note over R,P: si un autre client entretient le contact, perte robot peut rester masquée
```

### 6. Défaut caméra ou modèle indisponible

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Protocole Pi
 participant V as Disponibilité vision
 R->>P: commande1 ou commande2
 P->>V: disponibilité contrôle requis
 V-->>P: caméra indisponible / modèle absent
 P->>P: défaut, résultat0, jeton invalidé
 P-->>R: état3 ou4, aucune conformité
 Note over R: ne pas attendre seulement état2 sans branche défaut
 R->>P: commande0 (comportement actuel)
 P->>P: abandon/réarmement automatique du cycle en défaut
 Note over P: disponibilité peut rester en défaut ; aucune validation matérielle
```

### 7. Absence de réponse de l’application

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Application Pi
 alt application vivante mais analyse bloquée
  R->>P: commande de contrôle
  P->>P: délai analyse atteint, défaut résultat0
  P-->>R: état3
 else application/processus arrêté
  R--xP: FC03 sans réponse / socket fermée
  Note over R: code Pi ne peut plus publier de défaut
  Note over R: timeout robot effectif NON PROUVÉ dans exports disponibles
 end
```

### 8. Redémarrage pendant un cycle

```mermaid
sequenceDiagram
 participant R as Robot client
 participant P as Application Pi
 participant D as SQLite
 R->>P: demande active
 P->>D: état intermédiaire durable
 Note over P: arrêt puis redémarrage
 P->>D: charger état existant
 D-->>P: cycle non idle
 P->>D: défaut de reprise, sans réutiliser jeton
 P-->>R: état3, résultat0 ; totaux préservés
 Note over R: pièce à réconcilier ; pas de poursuite automatique prouvée sûre
 R->>P: commande0
 P->>P: comportement actuel : nouveau cycle préparé
```

## Différences à définir pour la future application — non implémentées ici

1. Un profil de protocole validé unique, incluant la convention zéro-based et la correspondance des enums Elfin, avec approbation de toutes les divergences.
2. Mémorisation de décision côté robot avant zéro, délais bornés sur résultat et acquittement, et blocage réel des mouvements après erreur réseau. Les35s/5s des notes sont des propositions à qualifier, pas des temporisations confirmées dans les exports.
3. Défaut mémorisé et réarmement opérateur explicite, sans boucle automatique de zéro masquant une erreur ; décision métier à faire valider.
4. Séparation d’un OK produit, d’un contrôle désactivé et d’une simple autorisation de poursuivre. Pas de valeur/adresse nouvelle inventée : évolution de protocole à concevoir et approuver.
5. Surveillance de la véritable session robot et fraîcheur du heartbeat, non simple activité d’un moniteur tiers. Interdire qu’une absence de réponse ou une valeur gelée devienne un OK.
6. Réconciliation transactionnelle de reprise, unicité d’identité pièce et preuve de contrôle, avec journal des abandons.
7. Conserver les I/O physiques et commandes HTTP Elfin dans une interface distincte ; ne pas convertir DO7 ou DI4 en adresses coils fictives.

## Retours physiques disponibles et absents

`05-ENTREES-SORTIES.csv` distingue DI/DO/CI/CO0..7, variables robot, position TCP et signaux manquants. DI4/DI5 servent à la présence pièce sur les deux palettes dans l’UI locale ; le câblage n’est pas confirmé. Le verrouillage affiché vient d’une sortie DO configurée, pas d’un capteur de verrouillage. Les positions intermédiaires de vérins et capteurs verrouillés/déverrouillés ne doivent pas être inventés. Le robot immobile est déduit du champ moving, pas d’un capteur indépendant. La soudure manuelle utilise DO7 via HTTP et une impulsion logicielle0,5s, sans adresse Modbus associée.

## Limites de validation

Aucun OPERATIONNEL_CONFIRME sur la seule présence du code. Les tests trouvés servent de preuve de contrat local, les scripts simulés ne prouvent pas le robot. La mission ne permet aucune connexion matérielle ni reprise des bases/images industrielles. Cette extraction est un patrimoine fonctionnel documentaire ; tous les choix opérationnels et délais restent soumis à validation sur poste avec procédure industrielle adaptée.


# Partie B — V8 native

# MISSION001 — Protocole natif observé dans le code

Inventaire d'adresses : `config/modbus.inventory.yaml` (profil V8-NATIVE) (source de vérité documentaire, 34 mots). Signaux logiciels : `05-ENTREES-SORTIES.csv`. Paramètres : `communication_profiles.V8-NATIVE` dans le YAML. Preuves SHA256 : `native-source-proofs.json`. Ces fichiers ne sont pas une configuration de machine.

## Identité / validation

V8 `feature/v8-native`, HEAD `bb93118efff2a81fde50f25d8ea744bf5b6d0565`, build `20261211.12`, arbre propre lors du relevé. Branche = identité Git, non preuve de production. Aucun accès Pi/robot ni trafic Modbus réalisé. Les comportements ci-dessous sont **observés par lecture du code**, pas validés sur équipement. Statut IMPLEMENTE_NON_VALIDE. Aucun statut OPERATIONNEL_CONFIRME déduit d'un nom de dossier.

Le dépôt local `SEGEPO IHM V9 REFONTE ` (espace final) est un ancien doublon, branche `SEGEPO-IHM-V9-REFONTE-`, même HEAD. Tous les fichiers natifs Modbus comparés ont le même SHA256 ; ce dossier n'est pas le nouveau dépôt de destination.

## Rôles et convention

Le Pi est serveur Modbus TCP, robot Elfin client (le client fourni dans `simulation/elfin.py` est un simulateur loopback). Les valeurs de fonction 1/2 pour demande, 1/2/3/4 pour résultats sont des **codes transportés**, pas des adresses. La convention brute est zéro-based ; aucune notation 4xxxx inventée. L'unité 1 est codée ; autres unités ignorées sans réponse. FC03 lecture, FC06/FC16 écriture feedback. Aucun support FC01/02/04/05/15 de coils/discrete inputs dans le transport natif.

Les sorties DO et entrées DI de BenchIO sont des indices de tableaux Python. Elles ne constituent ni des adresses physiques Modbus ni des retours de capteurs. Leur reset hors ligne est un reset du modèle en mémoire, pas une preuve d'action électrique.

## Déclenchement / acquittement

Le client doit d'abord écrire une demande nulle pour armer. Un changement vers phase 1/2 est accepté seulement hors défaut, sans analyse/transaction en cours, caméra prête, référence/recette cohérentes. Une répétition de valeur identique est ignorée. Une valeur incohérente entraîne défaut. Zéro pendant analyse est un défaut ; zéro après résultat déclenche l'acquittement persistant. Le code de résultat n'est publié qu'après la transaction de résultat terminée. Le code logique interne et la banque feedback peuvent temporairement diverger pendant récupération.

Modes : both attend avant puis après ; before finalise après avant ; after accepte directement après. Une phase désactivée n'est pas convertie en OK. Chaque résultat porte un jeton interne et phase ; ni jeton ni identité UUID complète ne sont transportés au robot. Les identifiants historiques des feedbacks ne servent pas à dédoublonner une pièce native.

Les compteurs évoluent lors de la finalisation de pièce en base, **avant ACK robot** ; contrainte d'unicité sur pièce évite double insertion. Un résultat avant OK en mode both ne finalise pas encore la pièce. Un NOK avant finalise NOK sans attendre après.

Sources : `core/industrial.py:159–215`, `database/industrial.py:244–301`, `robot/modbus.py:160–198`.

## 1 — Avant conforme

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Moteur Pi
 participant V as Vision CPU
 participant D as SQLite
 R->>P: demande=0 (armement)
 R->>P: demande=1 (front)
 P->>D: begin phase1 + jeton
 P->>V: analyse image fraîche
 V-->>P: OK + jeton phase1
 P->>D: enregistrer résultat (commit)
 D-->>P: code1 persistant
 P-->>R: statut résultat prêt, phase1, code1
 R->>P: demande=0 (ACK)
 P->>D: ACK ; AWAIT_AFTER si both, IDLE si before
 P-->>R: statut disponible ; code0
```

En mode both le compteur n'avance pas encore. Le résultat reste tant qu'ACK absent sauf défaut/timeout.

## 2 — Avant non conforme

Même armement et phase1 ; Vision retourne NOK. Transaction inscrit inspection + pièce NOK, code2, compteur unique NOK. Pi publie état résultat prêt/code2 après commit. ACK zéro → IDLE. Pas de demande après nécessaire. Sources `database/industrial.py:273–285,292–301`.

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 participant D as SQLite
 R->>P: armement0 puis demande1
 P->>D: begin + résultat NOK
 D-->>P: commit pièce NOK, code2
 P-->>R: résultat prêt code2
 R->>P: ACK0
 P->>D: IDLE
```

## 3 — Après soudure conforme

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 participant V as Vision CPU
 participant D as SQLite
 Note over R,D: Mode both exige avant OK acquitté ; mode after accepte après directement
 R->>P: armement zéro puis demande de phase après
 P->>D: begin phase après et jeton
 P->>V: analyser image après
 V-->>P: conforme
 P->>D: commit inspection et pièce unique
 D-->>P: code transporté 3
 P-->>R: résultat prêt, code 3
 R->>P: acquittement zéro
 P->>D: IDLE
```

Chaîne active de détection ; aucune segmentation implicite. Code de résultat publié après commit.

## 4 — Après soudure non conforme

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 participant V as Vision CPU
 participant D as SQLite
 Note over R,D: Mode both exige avant OK acquitté ; mode after accepte après directement
 R->>P: armement zéro puis demande de phase après
 P->>D: begin phase après et jeton
 P->>V: analyser image après
 V-->>P: non conforme
 P->>D: commit inspection et pièce unique
 D-->>P: code transporté 4
 P-->>R: résultat prêt, code 4
 R->>P: acquittement zéro
 P->>D: IDLE
```

Chaîne active de détection ; aucune segmentation implicite. Code de résultat publié après commit.

## 5 — Perte communication Modbus

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 participant D as SQLite
 R->>P: demande valide
 Note over R,P: Plus de lecture contenant statut ni écriture contenant demande
 Note over P: check_timeout lorsqu'il est appelé, contact âgé>=5s et attente active
 P->>D: interruption RECOVERY
 P-->>R: Si connexion/relecture revient : défaut, résultat0
 Note over R,P: Aucune écriture ni mouvement émis par le serveur
```

Couper TCP seul ne remet pas immédiatement l'état à zéro. Une reconnexion <timeout peut retrouver le résultat ; elle ne doit pas rejouer une écriture ancienne. Le serveur compte les reconnexions mais n'implémente pas une politique client industriel. Heartbeat feedback daté mais pas requis comme cause séparée par `check_timeout`. À l'IDLE le timeout industriel5s ne s'applique pas. À distinguer timeout socket inactif15s.

## 6 — Défaut caméra / modèle

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 participant V as Vision
 participant D as SQLite
 V-->>P: indisponible / exception / modèle absent
 Note over P: Avant nouvelle demande : statut visible défaut, aucun OK
 R->>P: demande éventuelle
 P->>D: fail/RECOVERY si demande cycle
 P-->>R: statut3, résultat0
 Note over P: Récupération opérateur et remise à zéro requises
```

En initialisation défaillante, l'aperçu peut être disponible mais `camera_ready` reste faux. La V8 n'émet pas le statut4 «modèle absent» pourtant mentionné dans une documentation archivée : elle utilise3.

## 7 — Absence de réponse application

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Pi
 Note over P: Processus arrêté, bloqué ou réponse indisponible
 R-xP: Requête sans réponse
 Note over R: Programme physique non disponible : timeout/arrêt robot NON CONFIRMÉ
 Note over R: Simulateur seulement : sockettimeout2s, erreur levée, pas de replay auto
```

Ne pas inventer le comportement robot de sécurité ou de reprise. Si moteur vivant mais inférence dépasse recette (défaut30s), le Pi produit défaut sans OK ; si application entière bloquée, elle ne peut transmettre ce défaut.

## 8 — Redémarrage en cycle

```mermaid
sequenceDiagram
 participant R as Client robot
 participant P as Nouveau processus Pi
 participant D as SQLite
 Note over P: Mémoire perdue ; arming=false ; résultatsinitialisés0
 P->>D: ouverture base
 D-->>P: cycle inachevé => RECOVERY
 P-->>R: défaut résultat0 lors de lecture
 Note over P: Récupération opérateur explicite, pas de reprise automatique
 R->>P: après récupération, demande0 puis phase valide
```

État IDLE initial : nouveau zéro d'armement obligatoire. Résultat déjà committé mais non acquitté : conserver traçabilité, ne pas inventer l'action robot sur pièce. Sources `core/industrial.py:20–35,61–98`, initialisation/récupération `database/industrial.py`, supervision.

## Divergences à bloquer pour reconstruction

- Même numérotation native dans les socles archivés ; ne pas en conclure même fonctionnalité : la variante Mac est simulée et loopback seulement, la copie Pi active permet CPU et Ethernet explicite.
- HR4/5/14/feedback historiques ont une description métier dans les anciennes tables V7 ; natif active n'en implémente pas les actions (0/miroir). Ne pas recycler leur sémantique sans validation du programme robot.
- Documentation archivée statut4 «modèle absent», code natif seulement0..3. Divergence de valeurs, pas d'adresse ; validation bloquée.
- HR2 mode2 reste constant même CPU réel. Ne pas l'utiliser comme preuve de mode de contrôle.
- HR9 ne devient pas automatiquement0 après ACK normal ; phase mémoire conservée, statut/resultat changent. La future application doit spécifier explicitement ces invariants.
- HR11 séquentiel16bits n'est pas UUID pièce ; wrap modulo65536 attendu.
- Banque100..111 accepte toutes les écritures, alors que seuls101 et108 produisent un traitement spécifique. «RW» ne prouve pas action industrielle.
- V7 et archives peuvent offrir des adresses caméra configurables. Ne pas choisir la carte native comme carte validée sur cellule ; la production reste NON_CONFIRMEE.
- Aucun programme Elfin physique ou schéma électrique validé n'a été exécuté ou reçu dans cette sous-mission.
