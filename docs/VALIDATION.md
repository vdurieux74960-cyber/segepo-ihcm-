# Validation

Pour chaque évolution, consigner dans la PR exigence, commit, environnement, commande, résultat attendu et observé, exclusions, responsable et risque résiduel. Exiger une revue indépendante du diff et des preuves puis un accord humain. Distinguer Cloud, simulateur et cible de développement.

## Contrôle historique de la fondation 000 (17 fichiers uniquement)

Exécuter depuis la racine propre de la branche de fondation avec Bash, Python 3 et PyYAML. Les vérifications restent actives avec Python optimisé. Si le commit initial manque, Git compare tout le contenu de HEAD à un arbre vide. Ce contrôle des espaces couvre alors toutes les lignes du projet. Il ne reconstitue pas le diff historique.

```bash
base=00e353a0bbe408eb3a554fea96c126f2028693df
if ! git cat-file -e "$base^{commit}" 2>/dev/null; then
    echo "Base absente, contrôle intégral de HEAD"
    base=$(git hash-object -t tree --stdin </dev/null) || exit 1
fi
git diff --check "$base" HEAD || exit 1
python - <<'PY'
import re, subprocess, yaml
from pathlib import Path

def verifier(condition, message):
    if not condition:
        raise SystemExit(message)

names = 'change-impact python-patterns python-testing security-review verification-loop'.split()
files = set('AGENTS.md README.md ROADMAP.md CHANGELOG.md .gitignore'.split())
files.update('docs/'+n+'.md' for n in 'REQUIREMENTS ARCHITECTURE MODBUS DECISIONS VALIDATION DEVELOPMENT ECC'.split())
for name in names:
    p = Path('.agents/skills/segepo-'+name+'/SKILL.md')
    files.add(str(p))
    start, header, body = p.read_text().split('---', 2)
    meta = yaml.safe_load(header)
    verifier(not start and set(meta)=={'name','description'}, f"En-tête incorrect dans {p}")
    verifier(meta['name']==p.parent.name and meta['description'] and body.strip(), f"Nom, description ou contenu incorrect dans {p}")
    verifier(p.parent.name in Path('docs/ECC.md').read_text(), f"Fiche absente de ECC.md pour {p}")
verifier(files == set(subprocess.check_output(['git','ls-files'], text=True).splitlines()), "Inventaire Git incorrect")
verifier(re.findall(r'^\| (\d{3}) ',Path('ROADMAP.md').read_text(),re.M)==[f'{i:03}' for i in range(13)], "Jalons incorrects")
for file in files:
    p = Path(file)
    verifier(not p.is_symlink() and not p.stat().st_mode & 0o111, f"Lien symbolique ou fichier exécutable {p}")
    for target in re.findall(r'\]\((?!https://)([^)]+)\)',p.read_text()):
        verifier((p.parent/target).is_file(), f"Lien invalide dans {p} vers {target}")
    verifier(not re.search(r'-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{30,}|AKIA[A-Z0-9]{16}|sk-[A-Za-z0-9_-]{30,}',p.read_text()), f"Motif sensible dans {p}")
print('17 fichiers, 5 fiches, 13 jalons, liens et motifs sensibles contrôlés')
PY
```

Le contrôle des motifs sensibles est partiel. Compléter par lecture du diff et comparaison des cinq empreintes selon ECC.md. Vérifier séparément la découverte en nouvelle session, la revue tierce et la validation humaine. Aucun test applicatif applicable à 000.

## Revue indépendante de la mission 000.2

Un second agent a relu les 17 fichiers de acc519f et recommandé de différer la fusion. Il a constaté que Python optimisé supprimait huit assertions et que le contrôle Git exigeait la présence de la base. La mission 000.3 traite ces deux constats. La preuve d’invocation dans une nouvelle tâche Cloud reste à fournir selon ECC.md. Cette revue porte sur le commit initial. L’approbation humaine reste requise.

## Validation documentaire de mission 001

Le bloc 000 précédent s’applique uniquement à son commit de fondation : son ensemble exact de 17 fichiers n’est pas l’inventaire attendu après 001. Pour 001, vérifier les fichiers de docs/audit/delivery-manifest.sha256.json, les champs/IDs du YAML, les références source, les 81 fiches, les 80 E/S, les 16 séquences, liens et absence de données sensibles. Le compte rendu, l’environnement, les résultats et les limites sont dans [10-VALIDATION](audit/10-VALIDATION.md) et [11-REVUE-INDEPENDANTE](audit/11-REVUE-INDEPENDANTE.md). Les contrôles 001 restent actifs en Python optimisé ; zéro test applicatif ou matériel n’est prétendu exécuté.

### Contrôle public minimal reproductible de 001

Depuis une copie propre de la branche 001, avec Python et PyYAML, exécuter ce bloc puis le même bloc sous PYTHONOPTIMIZE=1. Il ne contacte aucun équipement et ne charge aucune application. Il vérifie la livraison documentaire publiée ; les empreintes des anciens fichiers demandent séparément les sources privées autorisées.

```bash
python - <<'PYDOC'
import csv, hashlib, json
from pathlib import Path
import yaml

def verifier(ok, message):
    if not ok:
        raise SystemExit(message)

root = Path('.')
manifest = json.loads((root/'docs/audit/delivery-manifest.sha256.json').read_text())['sha256']
for name, digest in manifest.items():
    p = root/name
    verifier(p.is_file() and not p.is_symlink(), 'Fichier manquant ou lien: '+name)
    verifier(hashlib.sha256(p.read_bytes()).hexdigest() == digest, 'Empreinte invalide: '+name)
x = yaml.safe_load((root/'config/modbus.inventory.yaml').read_text())
verifier(x['documentary_only'] and not x['operational_configuration'], 'Usage opérationnel interdit')
regs = x['registers']
verifier(len(regs) == 76 and len({r['functional_id'] for r in regs}) == 76, 'Inventaire registres incorrect')
for r in regs:
    verifier(r['sources'] and not r['operational_use_authorized'], 'Preuve/usage incorrect')
    if r['unresolved_divergence_refs']:
        verifier(r['validation_status'] == 'DIVERGENCE_NON_RESOLUE', 'Divergence non bloquée')
with (root/'docs/audit/03-MATRICE-FONCTIONNELLE.csv').open(encoding='utf-8-sig', newline='') as f:
    features = list(csv.DictReader(f))
verifier(len(features) == 81 and not any(r['maturity'] == 'OPERATIONNEL_CONFIRME' for r in features), 'Maturité incorrecte')
with (root/'docs/audit/05-ENTREES-SORTIES.csv').open(encoding='utf-8-sig', newline='') as f:
    signals = list(csv.DictReader(f))
verifier(len(signals) == 80 and not any(r['raw_modbus_address'] for r in signals), 'Adresse E/S non prouvée')
verifier((root/'docs/audit/04-PROTOCOLE-ROBOT-VISION.md').read_text().count('```mermaid') == 16, 'Séquences manquantes')
print('Contrôles documentaires 001 réussis ; aucune validation industrielle')
PYDOC
```
