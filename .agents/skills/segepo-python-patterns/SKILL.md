---
name: segepo-python-patterns
description: "Concevoir ou optimiser du Python pour les futurs modules SEGEPO."
---

# segepo-python-patterns

Appliquer AGENTS.md en priorité. Adaptation ECC sous licence MIT, voir docs/ECC.md à la racine.

Définir les types aux frontières, les erreurs attendues et la durée de vie des ressources. Examiner les allocations dans les boucles et les collections matérialisées inutilement.

Avant toute optimisation, fixer un jeu simulé, la version, le matériel et le nombre de répétitions. Mesurer latence médiane, p95 et pic mémoire. Comparer à conditions identiques après un seul changement, par exemple un générateur. Rejeter une régression fonctionnelle et consigner les écarts.
