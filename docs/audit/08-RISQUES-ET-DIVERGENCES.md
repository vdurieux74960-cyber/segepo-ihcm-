# 08 — Risques et divergences à résoudre

**Aucune adresse ni version de production sélectionnée par défaut.** Les divergences structurées et leurs sources sont dans [l’inventaire](../../config/modbus.inventory.yaml), champs source_conflicts et robot_symbol_reference_conflicts.

| ID | Différence ou risque | Conséquence d’une mauvaise sélection | Validation nécessaire |
|---|---|---|---|
| R-01 | Ancien protocole avec identifiant/phase/pièce séparés contre commande fixe dans les sources actuelles | Déclenchement incorrect ou attente sans réponse | Programme et configuration réellement installés, convention fournisseur |
| R-02 | Résultat technique historique de valeur 9 contre statut défaut et résultat zéro | Confondre absence de résultat et verdict, boucle robot infinie | Cas erreur caméra/modèle et timeout sur banc autorisé |
| R-03 | Compteur au début dans ancien guide contre finalisation transactionnelle | Double comptage ou perte de cohérence qualité | Définition d’une pièce et cas NOK/abandon/ACK |
| R-04 | Configuration remappable et adresses de tests | Déploiement d’une carte de banc au lieu de celle de la machine | Validation explicite par registre et profil |
| R-05 | funCode fournisseur non résolu | Choisir le mauvais type de registre ou code fonction | Documentation/import Elfin de la révision installée |
| R-06 | Deux nœuds robot avec désaccord nom symbolique / UUID | Lecture/écriture d’un registre différent de celui affiché | Règle de priorité de l’importeur et programme exporté vérifié |
| R-07 | OpenCV annoncé dans le verdict, mais chemin courant test_only | Croire disposer d’une barrière dimensionnelle inexistante | Chaîne de mesure, calibration et preuve du verdict réellement utilisé |
| R-08 | Autorisations de poursuite V7 lors de phases désactivées | Assimiler code 1/3 à une conformité mesurée | Contrat distinguant SKIPPED, autorisation et verdict qualité |
| R-09 | V7 zéro peut réarmer un défaut ; V8 récupération distincte | Reprise automatique non souhaitée ou blocage du cycle | Séquence de défaut et réconciliation de pièce |
| R-10 | V8 heartbeat mémorisé sans surveillance séparée ; second client entretient le contact | Masquer un robot figé par des lectures de diagnostic | Heartbeat figé avec trafic, identité du client |
| R-11 | Sorties/états déduits versus vrais capteurs | Affichage verrouillé ou vérin en position sans retour matériel | Schéma électrique et retours réellement câblés |
| R-12 | Faux conforme logique possible : zéro détection V7 sans règles ; recette défaut seul V8 ; classes sans géométrie | Libération qualité sans preuve suffisante de présence/assemblage | Jeux d’essais négatifs, présence et règles géométriques qualifiées |
| R-13 | Horodatage fin de read, pas exposition prouvée après positionnement | Ancienne vue utilisée au nouveau contrôle | Synchronisation visuelle/capteur, purge et stabilisation qualifiées |
| R-14 | Crash UI arrête worker ; listener Modbus non reflété globalement | Arrêt production ou état PRÊT trompeur | Isolation de disponibilité et watchdog par composant |
| R-15 | Contexte métier et abandons partiellement tracés | Réconciliation après coupure et migration incomplètes | Historique transactionnel de transitions et contexte figé |
| R-16 | Sauvegarde liée à clé locale, restauration interrompue non reprise | Archive inexploitable sur poste neuf ou station indisponible | Séquestre clé et restauration interrompue idempotente |
| R-17 | V7/V8/archives ont des tables de même nom et des contrats différents | Fusion destructive de modèles/inspections/compteurs | Migration privée par schéma réel et identifiants |
| R-18 | Pièce de mission tronquée, invocation ECC Cloud non validée, Cloud non exécutable et ancien GitHub inaccessible | Surévaluer exhaustivité et validation | Lever les accès et consignes manquants avant clôture officielle |

## État des preuves

Les diagnostics logiciels du rapport antérieur du 11 décembre sont des constats datés, pas une nouvelle réception de cette mission. Les défauts extraits statiquement restent à reproduire dans la future chaîne de tests isolée. Aucun risque de sécurité machine n’est déclaré résolu par ce patrimoine documentaire.

Une divergence de **valeurs** n’est pas une divergence d’**adresses** ; un indice de tableau, un masque et un nom M_1_n ne sont pas assimilés à une adresse physique.
