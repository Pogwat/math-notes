
$
  ((x+1)-1)=x^r = sum_(b=0)^(r-1)[binom(r,b)(x-1)^b]+(x-1)^r
  x^r = sum_(b=0)^(x-1)[sum_(c=0)^(r-1)[binom(r,c)b^c]]+(0)^r
$

each row in pasclas trinage recurses into itself, producing a sum of its lower degree terms, these lower degree terms can be epxressed as lower row terms which also recurse into themselves, eventually they all degreade to row 0 which is 1.

        1
      1 1
    1 2 1
  1 3 3 1

$
  x^3 = sum_(b=0)^(x-1)[binom(3,2)b^2 + binom(3,1)b^1 + binom(3,0)b^0]
  
$


    



