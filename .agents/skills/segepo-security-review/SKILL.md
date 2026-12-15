---
name: segepo-security-review
description: "Examiner les risques de sécurité du code, des configurations et des données."
---

# segepo-security-review

Appliquer AGENTS.md en priorité. Adaptation ECC sous licence MIT, voir docs/ECC.md à la racine.

Recenser entrées non fiables et droits nécessaires. Examiner validation des formats et bornes, requêtes paramétrées, autorisations, dépendances et occultation des secrets dans les erreurs.

Pour chaque écart, donner emplacement, conséquence, priorité et test défensif hors ligne. Masquer toute valeur sensible. Soumettre les corrections à revue sans mise à jour automatique.
