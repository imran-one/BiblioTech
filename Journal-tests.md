# Journal des tests

## Objectif
Vérifier l'intégrité des données et le bon fonctionnement des contraintes SQL de la base de données BiblioTech.

## Tests réalisés

| Test | Résultat attendu | Résultat obtenu |
|---|---|---|
| ISBN en double | Refuser l'insertion | Réussi — PRIMARY KEY |
| Email en double | Refuser l'insertion | Réussi — UNIQUE |
| Quantity négative | Refuser l'insertion | Réussi — CHECK |
| Date d'échéance avant la date d'emprunt | Refuser l'insertion | Réussi — CHECK |
| Adhérent inexistant dans un prêt | Refuser l'insertion | Réussi — FOREIGN KEY |
| Suppression d'un adhérent ayant des prêts | Refuser la suppression | Réussi — FOREIGN KEY |
| Suppression d'un ouvrage lié à des catégories | Refuser la suppression | Réussi — FOREIGN KEY |
| Date de retour avant la date d'emprunt | Refuser l'insertion | Réussi — CHECK |

## Conclusion

Les tests réalisés montrent que les contraintes PRIMARY KEY, UNIQUE, CHECK et FOREIGN KEY fonctionnent correctement.

Elles permettent de protéger les données contre les doublons, les valeurs invalides et les relations incohérentes entre les tables.

La suppression définitive d'un ouvrage doit être étudiée avec précaution afin de préserver l'historique des prêts.