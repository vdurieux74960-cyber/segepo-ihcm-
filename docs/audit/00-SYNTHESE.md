# Mission 001 — Patrimoine industriel SEGEPO

Date : 15 décembre 2026. **Statut : EXTRACTION_DOCUMENTAIRE_LOCALE — VALIDATION_INDUSTRIELLE_BLOQUEE.**

Cette livraison prépare la reconstruction sans copier l’ancienne application et sans commencer son développement. Les adresses extraites sont des observations de sources, pas des instructions d’exploitation.

## Décisions impératives

- Production réellement déployée : **NON_CONFIRMEE**. Aucun accès au Pi ou au robot n’est autorisé ou réalisé.
- Dernière version stable qualifiée : **NON_ETABLIE**. Une étiquette « production », une date ou un tag ne constitue pas une réception machine.
- L’ancien projet reste en lecture seule. Empreintes et états Git contrôlés avant/après.
- Aucune adresse conflictuelle ne devient une valeur canonique. Les valeurs 1/2 de demande et 1/2/3/4 de résultat ne sont pas des adresses.
- `config/modbus.inventory.yaml` est **documentaire et non opérationnel**. Aucun logiciel machine ne doit le charger.
- Aucun code applicatif, base de production, image industrielle, secret ou adresse IP industrielle n’est transféré.

## Blocages et méthodologie

La session disponible est Codex Desktop/local. Le catalogue initial ne proposait pas ECC. Une vérification ultérieure de toutes les branches a retrouvé la fondation 000 et ses cinq adaptations Markdown sous .agents/skills. Les fiches segepo-change-impact, segepo-security-review et segepo-verification-loop ont été lues manuellement et appliquées à la consolidation finale, selon docs/ECC.md. Le plugin officiel n’est pas installé et la découverte/invocation automatique en nouvelle tâche Cloud reste non validée. Les agents d’extraction et de revue sont des agents Codex distincts, pas des agents ECC.

Le dépôt de destination GitHub est accessible et public. Sur main au début de la mission, il contient seulement README.md au commit `00e353a0bbe408eb3a554fea96c126f2028693df`. La fondation 000 a été retrouvée sur la branche alors non fusionnée mission-000-cloud-foundation au commit 3b6841481f21411d1524408967c5d3f9e67d4069, PR nº 1. Ses règles et documents sont conservés sans duplication et la PR 001 a été préparée au-dessus de cette fondation. Pendant la livraison, la PR 000 a été fusionnée sur GitHub (4840b4796924dcab0580528413c4c85749474ef0, 15:08:58 UTC). La PR 001 cible désormais main, sans fusion automatique et sans présumer une qualification industrielle. L’accès GitHub à `vndx25/SEGEPO-ICHM` répond 404 via le compte connecté ; cela ne prouve pas l’inexistence du dépôt. Son historique distant, ses releases et ses branches récentes ne peuvent pas être certifiés.

L’environnement Cloud nommé segepo-ihcm- est listé ready mais runnable=false ; il ne référence que la destination. L’accès à l’ancien dépôt et un environnement Cloud exécutable avec les deux dépôts sont demandés. La présente extraction n’est pas décrite comme une exécution Codex Cloud.

La pièce jointe reçue comprend les phases A à H et se termine au milieu de la dernière phrase de H. Aucun périmètre au-delà du texte reçu n’est supposé.

## Parcours de lecture

1. [Sources](01-INVENTAIRE-SOURCES.md) et [versions](02-VERSIONS-ET-PRODUCTION.md).
2. [Protocole](04-PROTOCOLE-ROBOT-VISION.md), [inventaire structuré](../../config/modbus.inventory.yaml), [E/S](05-ENTREES-SORTIES.csv).
3. [Matrice fonctionnelle](03-MATRICE-FONCTIONNELLE.csv), [données](06-DONNEES-ET-MIGRATION.md), [architecture](07-AUDIT-ARCHITECTURE.md).
4. [Risques](08-RISQUES-ET-DIVERGENCES.md), [recommandations](09-RECOMMANDATIONS.md), [validation et limites](10-VALIDATION.md).

L’acceptation de ces documents ne vaut pas validation d’une adresse pour une machine réelle.
