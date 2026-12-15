# 09 — Recommandations pour la reconstruction

Ces recommandations ne lancent aucun développement.

1. **Lever les blocages de preuve.** Rendre l’environnement Cloud exécutable avec les deux dépôts, reprendre les consignes AGENTS.md de la fondation 000 et vérifier l’état distant de l’ancien dépôt. Distinguer adaptations ECC disponibles en lecture manuelle, plugin officiel absent et invocation Cloud restant à valider.
2. **Geler les contrats métier avant le code.** Résoudre chaque divergence de registre avec des preuves datées et une validation de la configuration effectivement installée. Les valeurs transportées ne doivent jamais devenir des adresses implicites.
3. **Séparer quatre domaines.** Sécurité matérielle indépendante ; commande robot ; contrôle caméra ; affichage/ERP. Une télémétrie Engine.IO ne devient pas un coil Modbus, et une sortie commandée ne devient pas une entrée de confirmation.
4. **Une source documentaire de registres.** L’inventaire YAML contient les observations et variantes ; docs/MODBUS.md explique les mécanismes et renvoie aux identifiants. La future configuration opérationnelle devra être créée séparément après réception.
5. **Machine d’état explicite et idempotente.** Demande, jeton, phase, prise de vue synchronisée, résultat durable, publication, acquittement et remise à zéro doivent être distincts. Toute absence de réponse ou erreur reste un défaut, jamais OK.
6. **Préserver le patrimoine de données.** Conserver historiques, compteurs, événements de remise à zéro, affectations, documents et contexte de fabrication par migration spécifiée et testée ; aucune copie de données réelles dans GitHub.
7. **Indépendance de disponibilité.** Un crash GUI ne doit pas arrêter le pilote industriel ; santé Modbus, writer SQLite et vision doivent être surveillées séparément. Prévoir reprise et abandon documentés.
8. **Qualité de vision.** Condition explicite de présence, géométrie d’assemblage, recettes par référence, modèles vérifiés et validation sur jeux OK/NOK indépendants. Distinguer détection, segmentation et métrologie.
9. **Ressources bornées.** Historique paginé, quota des images, archivage et seuil d’espace libre ; qualification longue durée sans extrapoler un essai court.
10. **Déploiement reproductible.** Dépendances verrouillées ARM64/macOS, services versionnés, manifestes, restauration sur poste neuf et activation reprenable après coupure.
11. **Sécurité applicative.** Rôles appliqués aux opérations métier, secrets provisionnés hors dépôt, configuration réseau locale protégée, segmentation industrielle.
12. **VALEXIS autonome.** Futur contrat événementiel versionné avec acquittement/rejeu ; indisponibilité MES/ERP sans arrêt du pilotage local.

## Critères d’acceptation documentaire

Aucun enregistrement sans preuve source ; aucun conflit résolu arbitrairement ; pas de secret ni IP industrielle ; aucune fonctionnalité OPERATIONNEL_CONFIRME sur la seule présence de code ; aucune modification de l’ancien projet ; aucun code applicatif prématuré.
