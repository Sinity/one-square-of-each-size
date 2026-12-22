module

public import SquareTilings.Doubling
public import SquareTilings.Regions
public import SquareTilings.Rational
public import SquareTilings.Plane

/-!
# One square of each size

Where each statement of the paper is proved, in the paper's order. `Check.lean`
restates them in plain coordinates.

| Paper                               | File         | Theorem                          |
|-------------------------------------|--------------|----------------------------------|
| Lemma 1 (filling)                   | `Avoiding`   | `avoiding`                       |
| Theorem 1, the printed proof        | `Doubling`   | `quarter_planes_by_doubling`     |
| Theorem 1 with growth               | `Quarter`    | `quarter_planes`                 |
| Half-plane, plane with extra square | `Regions`    | `half_plane`, `plane_with_guest` |
| Theorem 2 (rational sides)          | `Rational`   | `rational_quarter_planes`        |
| Lemma 2 (many squares)              | `Prescribed` | `many_squares`                   |
| Theorem 3 (prescribed small tiles)  | `Prescribed` | `prescribed`                     |
| Corollary (partition)               | `Prescribed` | `partition`                      |
| Theorem 4 (plane, growth, order)    | `Plane`      | `plane`                          |
| Theorem 4, lower bound              | `Plane`      | `perimeter_lower`                |

How the files build on each other:

    ConsecutiveSquares    cell lemma for one rectangle (copied, see NOTICE)
            |
        Avoiding          Lemma 1, on the definitions in Basic
            |
          Tools           gluing cells, cutting lengths, room for new sides
            |
       Prescribed         Lemma 2, Theorem 3, corollary
            |
         Quarter          Theorem 1 with growth
            |
            +---- Doubling    Theorem 1 as printed
            +---- Regions     half-plane, plane with an extra square
            +---- Rational    Theorem 2
            +---- Plane       Theorem 4
-/
