# Odométrie visuelle à partir de deux images

[English version](README.md)

Du code MATLAB qui estime le mouvement d'une caméra entre deux images, à partir de points repérés dans les deux.
**Seule l'homographie a été testée. Les deux dernières étapes, direction du déplacement et point en 3D, contiennent des erreurs.** Voir [Erreurs connues](#erreurs-connues).

Travaux pratiques de vision, Sorbonne Université, février 2021. Travail individuel : programme et rapport.
L'étude de cas propose une version corrigée à essayer dans le navigateur : [français](https://tferhat.com/me/fr/projets/odometrie-visuelle) · [anglais](https://tferhat.com/me/en/projects/odometrie-visuelle).

## Ce que fait le code

| Fichier | Rôle |
|---|---|
| `homography2d.m` | Homographie entre deux vues d'un plan, à partir d'au moins quatre points |
| `homography_transform.m` | Applique une homographie à des points |
| `fundamental_solve.m` | Matrice fondamentale, à partir d'au moins huit points |
| `essential_solve.m` | Matrice essentielle, à partir de la matrice fondamentale et de la matrice intrinsèque de la caméra |
| `get_r_and_t.m` | Rotations et directions de déplacement possibles |
| `reconstruction_3D.m` | Essai de placement d'un point dans l'espace |
| `From_world_to_reprojected.m` | Projette la mire dans la première image |
| `Homography_test.m`, `fundamental_test.m`, `reconstruction_test.m` | Scripts qui appellent ces fonctions |

Deux images ne donnent jamais la distance parcourue, seulement sa direction.

## Le lancer

Il faut MATLAB et son application Camera Calibrator. Les images, le calibrage et les points repérés ne sont pas dans le dépôt.

1. Calibrez une caméra avec une mire de 54 points et exportez le résultat sous le nom `cameraParams`.
2. Lancez `Homography_test`. Comparez `p` aux deux premières lignes de `image_points`.
3. Pour les deux autres scripts, créez d'abord `p1` et `p2` : les mêmes points dans chaque image, en pixels, une ligne `[u v 1]` par point, au moins huit lignes.

MATLAB n'était pas disponible pour écrire ce README (janvier 2027). Les erreurs ci-dessous viennent d'une relecture du code.

## Erreurs connues

- `get_r_and_t.m`, lignes 14 et 15 : la direction devrait être `U(:,3)`, et non `-R*U(:,3)`. L'écart peut atteindre l'angle de rotation de la caméra. Le sens opposé n'est jamais essayé non plus.
- `reconstruction_3D.m`, lignes 10, 25, 39 et 52 : les équations de projection sont fausses. Elles annulent un produit scalaire, alors qu'il faut un produit vectoriel.
- `reconstruction_3D.m`, lignes 59 et 61 : le quatrième cas réutilise la rotation et le résultat du troisième.
- `reconstruction_3D.m` : si aucun cas n'est retenu, `P` n'est jamais défini et MATLAB signale une erreur.
- `fundamental_test.m`, ligne 6 : les deux points sont inversés. La valeur qui doit être proche de zéro est `p2(1,:)*F*p1(1,:)'`.
- `From_world_to_reprojected.m`, lignes 20, 21, 27 et 29 : `H(3,2)` n'est pas multiplié par `y1`.

Seule l'homographie a été testée sur des points connus, les 54 points de la mire.
