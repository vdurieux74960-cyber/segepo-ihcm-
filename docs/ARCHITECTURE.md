# Architecture envisagée

Hypothèse à instruire en 004. Une application native avec un domaine indépendant du matériel. L’interface soumet une intention, le domaine vérifie l’état, un adaptateur simulé répond et la vue reçoit un état explicite. Les traitements de vision et les attentes réseau doivent laisser la vue réactive.

À partir de 005, créer au besoin sous src/segepo les modules domaine, interface et adaptateurs. Isoler les tests sous tests. Prévoir des contrats substituables pour Modbus, la vision et SQLite. Évaluer Python et la disponibilité des bibliothèques sur la cible de développement avant de figer les dépendances.

Chaque paramètre aura un seul propriétaire. Pour la mission 001, config/modbus.inventory.yaml devient l’unique inventaire documentaire d’observations ; docs/MODBUS.md explique le protocole et référence ses identifiants sans seconde carte indépendante. Ce choix suit le mandat 001 et ne crée pas une configuration opérationnelle. La source machine ne sera décidée qu’après validation des divergences et contrats. Centraliser les options d’exécution dans un seul chargeur validé. Conserver les secrets dans les paramètres sécurisés Cloud.
