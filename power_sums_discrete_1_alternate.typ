#set align(center)

$
  (x+a)^r = sum_(b=0)^(r)[binom(r,b)x^b a^(r-b)] \
  ((x-a)+a)^r = x^r =sum_(b=0)^(r)[binom(r,b)(x-a)^b a^(r-b)] \
  "let" a=1 \
  x^r =sum_(b=0)^(r)[binom(r,b)(x-1)^b] \
  x^r =sum_(b=0)^(r-1)[binom(r,b)(x-1)^b] + (x-1)^r \
  x^r =sum_(c=0)^(x-1)[sum_(b=0)^(r-1)[binom(r,b) c^b]] + 0^r \
$

$
  "let" P_(x,r) = sum_(b=0)^(x)[b^r] 
$
goal: closed form defintion of $P_(x,r)$

$
  x^r =sum_(b=0)^(r-1)[binom(r,b)sum_(c=0)^(x-1)[ c^b]] +0^r \
  x^r =sum_(b=0)^(r-1)[binom(r,b)P_(x-1,b)] +0^r\
$
x^r has a max P of P_(x-1,r-1), therfore x^r and x^r-1 will have a overlaping term P_(x-1,r-2) which no other x^b can have, this exclusivity applys to all lower degree's r's therfore each lower degree can be used to remove P's from a higher degree.

any x^r has a sum of P's though not just the P_(x-1,r-1) whcih we are try to isolate, so by using a x^r-1 to isolate the P_(x-1,r-1) we introduce lower P term overlap which the next lower degree x^r-2 will have to account from when stripping a P. 

if we islate the last p and scale the lwoer degree terms by the inverse of the scaled coefficents we can remove P's from a higher degree.

Lets call these coefficent $K_(r,b)$

at r=0 the sum dosent run and contributes no P terms
$
  sum_(b=0)^(r-1)[K_(r,b)x^(r-b)] = P_(x-1,r-1) \

  x^r =sum_(b=0)^(r-1)[binom(r,b)P_(x-1,b)] +0^r\

  K_(r,0)x^r + K_(r,1)x^(r-1) + ... + K_(r,r-1)x^1 = \
  K_(r,0)sum_(b=0)^(r-1)[binom(r,b)P_(x-1,b)] +
  K_(r,1)sum_(b=0)^(r-2)[binom(r-1,b)P_(x-1,b)]
  + ... +
  K_(r,r-1)sum_(b=0)^(0)[binom(1,b)P_(x-1,b)] = P_(x-1,r-1) \

  =sum_(b=0)^(r-1)[K_(r,b)binom(r-b,0)]P_(x-1,0) + sum_(b=0)^(r-2)[K_(r,b)binom(r-b,1)]P_(x-1,1) +...+ sum_(b=0)^(r-r)[K_(r,b)binom(r-b,r-1)]P_(x-1,r-1) \

  P_(x-1,r-1)= sum_(b=1)^(r)[sum_(c=0)^(r-b)[K_(r,c)binom(r-c,b)]P_(x-1,b-1)]\
  P_(x-1,r-1)= sum_(b=0)^(r-1)[sum_(c=0)^(r-(b+1))[K_(r,c)binom(r-c,(b+1))]P_(x-1,b)] \
  sum_(b=0)^(r-1)[f(r-(b+1))] = sum_(b=0)^(r-1)[f(b)] \
  P_(x-1,r-1)= sum_(b=0)^(r-1)[sum_(c=0)^(b)[K_(r,c)binom(r-c,(b+1))]P_(x-1,b)] \
   P_(x-1,r-1)= sum_(b=0)^(r-1)[sum_(c=0)^(b)[K_(r,c)binom(r-c,(b+1))]P_(x-1,b)] \
  
 
  


$




