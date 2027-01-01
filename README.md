# Visual odometry from two images

[Version française](README.fr.md)

MATLAB code that estimates how a camera moved between two images, from points matched in both.
**Only the homography was tested. The last two steps, direction of travel and 3D point, contain errors.** See [Known issues](#known-issues).

Computer vision lab, Sorbonne Université, February 2021. Individual work: program and report.
The case study has a corrected version to try in the browser: [English](https://tferhat.com/me/en/projects/odometrie-visuelle) · [French](https://tferhat.com/me/fr/projets/odometrie-visuelle).

## What the code does

| File | Role |
|---|---|
| `homography2d.m` | Homography between two views of a plane, from at least four points |
| `homography_transform.m` | Applies a homography to points |
| `fundamental_solve.m` | Fundamental matrix, from at least eight points |
| `essential_solve.m` | Essential matrix, from the fundamental matrix and the camera's intrinsic matrix |
| `get_r_and_t.m` | Possible rotations and directions of travel |
| `reconstruction_3D.m` | Attempt to place one point in space |
| `From_world_to_reprojected.m` | Projects the calibration pattern into the first image |
| `Homography_test.m`, `fundamental_test.m`, `reconstruction_test.m` | Scripts that call these functions |

Two images never give the distance travelled, only its direction.

## Running it

You need MATLAB and its Camera Calibrator app. The images, the calibration and the matched points are not in the repository.

1. Calibrate a camera with a 54-point pattern and export the result as `cameraParams`.
2. Run `Homography_test`. Compare `p` with the first two rows of `image_points`.
3. For the other two scripts, first create `p1` and `p2`: the same points in each image, in pixels, one `[u v 1]` row per point, at least eight rows.

MATLAB was not available when this README was written (January 2027). The issues below come from reading the code.

## Known issues

- `get_r_and_t.m`, lines 14 and 15: the direction should be `U(:,3)`, not `-R*U(:,3)`. The error can be as large as the camera's rotation. The opposite direction is never tried either.
- `reconstruction_3D.m`, lines 10, 25, 39 and 52: the projection equations are wrong. They set a dot product to zero, where a cross product is needed.
- `reconstruction_3D.m`, lines 59 and 61: the fourth case reuses the rotation and the result of the third.
- `reconstruction_3D.m`: if no case is accepted, `P` is never assigned and MATLAB reports an error.
- `fundamental_test.m`, line 6: the two points are swapped. The value that should be close to zero is `p2(1,:)*F*p1(1,:)'`.
- `From_world_to_reprojected.m`, lines 20, 21, 27 and 29: `H(3,2)` is not multiplied by `y1`.

Only the homography was tested on known points, the 54 points of the pattern.
