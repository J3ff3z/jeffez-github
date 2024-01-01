# jeffez-github — pixel-art de contributions (GitHub, en boucle jusqu'en 2024)

Ce dépôt dessine un motif **en boucle** dans le graphe de contributions de mon
profil GitHub (@J3ff3z), étendu rétroactivement **jusqu'au 1er janvier 2024**.

GitHub compte les commits à leur **date d'auteur** : l'historique a été généré
rétroactivement puis poussé en une seule fois (force-push du 23 déc. 2026).

## La boucle

- **Période de 44 semaines** : 39 semaines de motif (grille
  `pixel-art/grille.txt`, 7 lignes = jours dimanche en haut × 39 colonnes)
  + **5 semaines d'espace** en fond naturel.
- Répétitions enchaînées vers le passé depuis le **22 mars 2026** :
  - rép. 0 : 22 mars 2026 → 19 déc. 2026
  - rép. 1 : 18 mai 2025 → 14 fév. 2026
  - rép. 2 : 14 juil. 2024 → 12 avr. 2025
  - rép. 3 (partielle) : → 8 juin 2024 (couvre janv. 2024)
- Cases `X` : **31 commits** (niveau max) ; cases `.` et espaces : **1 à 10**
  commits (fond déterministe).
- `pixel-art/calendar.txt` : la cible de commits pour chaque jour.
- Les jours où j'avais de vraies contributions (2024, 2025, 2026) sont
  complétés jusqu'à leur cible (top-up) pour garder le motif uniforme ;
  les jours réels dépassant la cible gardent leur compte exact.

Total : environ 19 500 commits, tous datés à 12 h 00 UTC, auteur
`J3ff3z <166908150+J3ff3z@users.noreply.github.com>`.

## Limites

- Le graphe du profil GitHub ne montre que les **12 derniers mois glissants** :
  les répétitions de 2024-2025 sont visibles via les **vues par année** de la
  page de contributions (github.com/users/J3ff3z/contributions).
- Instantané rétrodaté : sans pushs temps réel (robot Quotidien, ex. GitHub
  Actions), la boucle défilera vers la gauche sans se renouveler.

Le pendant GitLab (même motif, boucle temps réel via pipeline planifié) vit
dans le dépôt gitlab.com/Jeffez/jeffez-gitlab.
