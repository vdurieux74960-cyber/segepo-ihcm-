# Préparation Cloud SEGEPO uniquement, à lancer avec Bash.
set -eu
racine=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
destination="$HOME/.agents/skills"
mkdir -p "$destination"
for nom in change-impact python-patterns python-testing security-review verification-loop; do
    source_fiche="$racine/.agents/skills/segepo-$nom"
    lien="$destination/segepo-$nom"
    test -f "$source_fiche/SKILL.md"
    test "$(realpath "$source_fiche/SKILL.md")" = "$source_fiche/SKILL.md"
    if test -L "$lien" && test "$(readlink "$lien")" = "$source_fiche"; then
        continue
    fi
    ln -sT "$source_fiche" "$lien"
done
