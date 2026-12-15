# SEGEPO IHM

Reconstruction de l’interface industrielle dans [le dépôt officiel](https://github.com/vdurieux74960-cyber/segepo-ihcm-), exclusivement dans Codex Cloud. Mission 000 en attente de validation. Aucun programme à lancer.

Lire les [règles](AGENTS.md), la [feuille de route](ROADMAP.md) et le [journal](CHANGELOG.md). Pour reprendre une session, suivre le [guide Cloud](docs/DEVELOPMENT.md).

- [Exigences et reprise historique](docs/REQUIREMENTS.md)
- [Architecture envisagée](docs/ARCHITECTURE.md) et [décisions](docs/DECISIONS.md)
- [Registres industriels](docs/MODBUS.md)
- [Compétences ECC et licence](docs/ECC.md)
- [Preuves et contrôles](docs/VALIDATION.md)

## Mission 001 — extraction documentaire en brouillon

[Lire la synthèse](docs/audit/00-SYNTHESE.md), [le protocole Modbus](docs/MODBUS.md) et [l’inventaire documentaire non opérationnel](config/modbus.inventory.yaml).

La PR de mission 001 dépend de [la fondation 000](https://github.com/vdurieux74960-cyber/segepo-ihcm-/pull/1). Aucune validation humaine de 000 n’est supposée. Le mandat 001 reçu autorise cette extraction documentaire ; il n’ouvre aucune mission de développement. L’extraction a été préparée localement car l’environnement Cloud disponible n’est pas exécutable. Sa reprise Cloud et l’accès à l’ancien dépôt restent à vérifier. Aucune fusion automatique ni intervention machine.
