# Validation

Pour chaque évolution, consigner dans la PR exigence, commit, environnement, commande, résultat attendu et observé, exclusions, responsable et risque résiduel. Exiger une revue indépendante du diff et des preuves puis un accord humain. Distinguer Cloud, simulateur et cible de développement.

## Contrôle reproductible de la fondation 000

Depuis la racine du commit 000 avec Python et PyYAML, lancer ce contrôle sur une copie propre.

```bash
git diff --check 00e353a0bbe408eb3a554fea96c126f2028693df HEAD || exit 1
python - <<'PY'
import re, subprocess, yaml
from pathlib import Path
names = 'change-impact python-patterns python-testing security-review verification-loop'.split()
files = set('AGENTS.md README.md ROADMAP.md CHANGELOG.md .gitignore'.split())
files.update('docs/'+n+'.md' for n in 'REQUIREMENTS ARCHITECTURE MODBUS DECISIONS VALIDATION DEVELOPMENT ECC'.split())
for name in names:
    p = Path('.agents/skills/segepo-'+name+'/SKILL.md')
    files.add(str(p))
    start, header, body = p.read_text().split('---', 2)
    meta = yaml.safe_load(header)
    assert not start and set(meta)=={'name','description'}
    assert meta['name']==p.parent.name and meta['description'] and body.strip()
    assert p.parent.name in Path('docs/ECC.md').read_text()
assert files == set(subprocess.check_output(['git','ls-files'], text=True).splitlines())
assert re.findall(r'^\| (\d{3}) ',Path('ROADMAP.md').read_text(),re.M)==[f'{i:03}' for i in range(13)]
for file in files:
    p = Path(file)
    assert not p.is_symlink() and not p.stat().st_mode & 0o111
    for target in re.findall(r'\]\((?!https://)([^)]+)\)',p.read_text()):
        assert (p.parent/target).is_file(), target
    assert not re.search(r'-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{30,}|AKIA[A-Z0-9]{16}|sk-[A-Za-z0-9_-]{30,}',p.read_text())
print('17 fichiers, 5 fiches, 13 jalons, liens et motifs sensibles contrôlés')
PY
```

Le contrôle des motifs sensibles est partiel. Compléter par lecture du diff et comparaison des cinq empreintes selon ECC.md. Vérifier séparément la découverte en nouvelle session, la revue tierce et la validation humaine. Aucun test applicatif applicable à 000.
