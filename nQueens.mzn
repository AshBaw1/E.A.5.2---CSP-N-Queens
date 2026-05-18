% Use this editor as a MiniZinc scratch book
int: n;

set of int: COLS = 1..n;
set of int: ROWS = 1..n;

array[COLS] of var ROWS: q;

constraint n > 3;

constraint
  forall(i, j in COLS where i < j) (
    q[i] != q[j]
  );

constraint
  forall(i, j in COLS where i < j) (
    abs(q[i] - q[j]) != abs(i - j)
  );

solve satisfy;

output [
  "q = ", show(q), "\n"
];