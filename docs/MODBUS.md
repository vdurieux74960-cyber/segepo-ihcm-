# Protocole Modbus SEGEPO — référence documentaire

**NE PAS UTILISER COMME CONFIGURATION MACHINE. Production NON_CONFIRMEE.**

La source unique des observations d’adresses et variantes est [config/modbus.inventory.yaml](../config/modbus.inventory.yaml). Ce document explique le dialogue et référence ses identifiants ; il ne maintient pas une seconde table d’adresses.

## Rôles, transports et preuve

Dans les sources étudiées, le Pi est serveur Modbus TCP et le robot client. V7 utilise pymodbus ; le natif V8 implémente MBAP et les PDU avec la bibliothèque standard. Leurs paramètres, versions déclarées, limites et timeouts sont dans `communication_profiles` de l’inventaire. La version installée de pymodbus n’est pas attestée par un fichier requirements.

Les E/S physiques, télémétrie et commandes Elfin V7 passent par HTTP/Engine.IO ; elles ne sont pas assimilées à des coils Modbus. Les indices DO/DI du BenchIO natif sont simulés en mémoire. Voir [05-ENTREES-SORTIES.csv](audit/05-ENTREES-SORTIES.csv).

## Adresse, valeur, symbole et offset

- `raw_address` est l’adresse brute utilisée dans le PDU, pas une valeur de commande.
- `documentary_address` peut être un nom symbolique ; ce n’est pas une conversion automatique one-based.
- `software_offset` et `bit_mask` sont séparés ; `null` signifie inconnu/non applicable, pas zéro.
- Aucune notation 4xxxx, coil ou entrée discrète n’est inventée.
- Les demandes **1 avant / 2 après** et les résultats **1 OK avant / 2 NOK avant / 3 OK après / 4 NOK après** sont des **valeurs transportées**, confirmées dans les chemins actuels. La valeur de résultat seule ne porte pas la preuve du contrôle désactivé dans certains chemins V7.
- L’énumération `funCode="2"` d’un export robot est une donnée fournisseur dont la correspondance au code fonction réseau reste non résolue.

## Repères fonctionnels, résolus uniquement dans le YAML

| Rôle | Identifiant(s) de l’inventaire |
|---|---|
| Demande caméra | V7-HR-0108-vision_request_id ; V8N-HR-108 |
| Statut caméra | V7-HR-0008-vision_state ; V8N-HR-008 |
| Phase et résultat | V7-HR-0009-vision_phase ; V7-HR-0010-vision_result ; V8N-HR-009 ; V8N-HR-010 |
| Heartbeat robot | V7-HR-0101-robot_heartbeat ; V8N-HR-101 |
| Compteurs | Entrées counter_total/counter_ok/counter_nok du profil choisi après validation ; ordre des mots explicitement documenté |
| Description historique divergente | Entrées V7-HISTORICAL-DOC-* ; jamais sélectionner automatiquement |
| Remappage de test | Entrées V7-TEST-REMAP-* ; jamais déployer comme configuration réelle |

## Mécanisme de contrôle constaté

Armement par demande nulle, changement vers une phase, analyse sous jeton, validation du contexte, persistance du résultat puis publication. Une demande identique répétée ne doit pas compter une nouvelle pièce. L’acquittement est distinct du résultat et remet les valeurs nécessaires à l’état prévu par chaque version.

Les comportements diffèrent : V7 possède des chemins de contrôle désactivé renvoyant une autorisation de poursuite sans mesure, et un réarmement de défaut par commande zéro ; V8 possède des modes de phases persistants et une récupération opérateur distincte. Ne pas fusionner ces comportements dans un protocole imaginaire.

Les huit cas et leur distinction constaté/souhaité sont détaillés dans [04-PROTOCOLE-ROBOT-VISION.md](audit/04-PROTOCOLE-ROBOT-VISION.md). Aucune trajectoire ni réaction de sécurité du robot physique n’est prouvée par les diagrammes.

## Validation bloquée et configuration privée

Toute divergence non résolue bloque la sélection du registre concerné. Le YAML conserve les hypothèses, leur provenance et leurs statuts ; aucun profil n’est sélectionné par défaut.

Les endpoints industriels extraits sont conservés dans des fichiers locaux privés, hors dépôt public, droits 0600. Aucune adresse IP industrielle réelle n’est publiée. Les secrets, paramètres machine et programmes robot complets ne font pas partie de cette livraison.

Avant une configuration opérationnelle : obtenir le programme robot réellement installé, la configuration Pi sélectionnée, les conventions fournisseur et une recette autorisée sur banc. Cette mission ne se connecte à aucun équipement.
