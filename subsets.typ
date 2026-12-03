suppose you want to count the ways to partition a set into subsets

parition a into b, min c

let $p(a,b,c)$ = ways to partitions a elements into b susbests with a minimum of c elements per subset.

$
  "let" B_1,B_2,...B_b "be our subsets"
  "lets denote their ranges"
  B_1 = {c..=a-((b-1)c)}
  B_2 = {c..=a-((b-2)c)-B_1}
  B_3 = {c..=a-((b-3)c)-B_1-B_2}
  ...
  B_(b-1) = {c..=a-((b-(b-1))c)-B_1-B_2-...-B_(b-2)}
  "B_b is fixed by the previous B's"
  B_(b) = a-B_1-B_2-...-B_(b-1)
$

