# Journal

## Mission 000 en revue — 15 décembre 2026

Fondation documentaire, règles de contribution, critères des treize missions et cinq adaptations ECC locales. Aucune migration historique, installation applicative ou interaction matérielle.

## Missions 000.1 à 000.3 — 15 décembre 2026

Publication de la PR nº 1, qualification locale des cinq fiches et revue indépendante du premier commit. Le contrôle documentaire conserve ses vérifications en Python optimisé et accepte un historique superficiel. La validation humaine et le test d’invocation dans une nouvelle tâche Cloud restent ouverts.

## Mission 000.4 — Découverte ECC

Ajout de la procédure de préparation dans docs/ECC.md. Sur l’instance testée, les cinq fiches sont visibles dans le client Codex depuis /workspace, le dépôt et docs. L’invocation dans une nouvelle conversation Cloud et la décision humaine restent à confirmer.

Revue indépendante favorable sur cette même instance. Une nouvelle session d’agent a découvert les cinq noms et invoqué $segepo-change-impact via skills.read depuis skill://user-agent-skills/home/agent/.agents/skills/segepo-change-impact/SKILL.md. La cible Git est .agents/skills/segepo-change-impact/SKILL.md. Le catalogue de la conversation déjà ouverte reste inchangé. Ce test ne prouve pas la persistance dans une nouvelle tâche Cloud.

## Mission 000.5 — Préparation des nouvelles tâches Cloud

La procédure Bash de 000.4 devient tools/setup-ecc.sh, unique source de la préparation ECC. L’inventaire passe à 18 fichiers avec cet outil hors application. La publication de l’instantané et le contrôle en tâche indépendante restent à confirmer.
