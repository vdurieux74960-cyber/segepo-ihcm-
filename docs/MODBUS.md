# Modbus TCP et Elfin

Aucune adresse ni convention de décalage confirmée. Aucune connexion matérielle autorisée.

En 001 relever pour chaque signal son nom, sens E/S, table et type de registre, adresse source, base de numérotation, décalage protocolaire, largeur, signe, ordre des octets et mots, unité, échelle, accès, état associé et preuve au commit. Laisser les valeurs absentes inconnues. Conserver les divergences avec les deux sources jusqu’à arbitrage humain.

En 002 faire relire chaque correspondance. En 006 tester uniquement en simulation les conversions, limites, états, pertes de communication et réponses invalides. Une réussite simulée ne valide aucun équipement.
