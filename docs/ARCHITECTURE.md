# Architecture envisagée

Hypothèse à instruire en 004. Une application native avec un domaine indépendant du matériel. L’interface soumet une intention, le domaine vérifie l’état, un adaptateur simulé répond et la vue reçoit un état explicite. Les traitements de vision et les attentes réseau doivent laisser la vue réactive.

À partir de 005, créer au besoin sous src/segepo les modules domaine, interface et adaptateurs. Isoler les tests sous tests. Prévoir des contrats substituables pour Modbus, la vision et SQLite. Évaluer Python et la disponibilité des bibliothèques sur la cible de développement avant de figer les dépendances.

Chaque paramètre aura un seul propriétaire. Le registre de docs/MODBUS.md fait foi pendant la collecte. Avant implémentation, décider du transfert vers une table machine unique et générer ensuite la vue documentaire. Centraliser les options d’exécution dans un seul chargeur validé. Conserver les secrets dans les paramètres sécurisés Cloud.
