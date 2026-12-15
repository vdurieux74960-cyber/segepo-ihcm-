---
name: segepo-python-testing
description: "Appliquer le TDD Python aux comportements simulés et aux régressions."
---

# segepo-python-testing

Appliquer AGENTS.md en priorité. Adaptation ECC sous licence MIT, voir docs/ECC.md à la racine.

Écrire un test par critère. Vérifier que son échec initial provient du comportement manquant. Ajouter le minimum nécessaire puis refactoriser en conservant la suite verte.

Isoler les entrées et sorties avec des doubles hors ligne. Paramétrer cas nominal, limites et erreurs. Relever les tests collectés, échecs et exclusions avec la version de pytest si retenu. Zéro test exécuté laisse le critère ouvert.
