$
(x+a)^r= sum_(b=0)^(r)[binom(r,b)x^b a^(r-b)] \
((x-a)+a)^r = x^r = sum_(b=0)^(r)[binom(r,b)(x-a)^b a^(r-b)] \
x^r = sum_(b=0)^(r-1)[binom(r,b)(x-a)^b a^(r-b)] + binom(r,r)(x-a)^r a^(r-r) \
x^r = sum_(b=0)^(r-1)[binom(r,b)(x-a)^b a^(r-b)] + (x-a)^r \
$
let $a$ be a divsior of x such that: $x/a = L; L in Z^(+) $ 

$
  x^r = sum_(b=0)^(r-1)[binom(r,b)(x-a)^b a^(r-b)] + sum_(b=0)^(r-1)[binom(r,b)(x-2a)^b a^(r-b)] + (x-2a)^r \

  x^r = sum_(b=0)^(r-1)[binom(r,b)(x-a)^b a^(r-b)] + sum_(b=0)^(r-1)[binom(r,b)(x-2a)^b a^(r-b)] + ... + sum_(b=0)^(r-1)[binom(r,b)(x-x/a a)^b a^(r-b)] (x-x/a a)^r \

  "x/a is a integer per my restriction, so there is a integer number of expansions, aka L (x/a) expansions" \

  "the sums term goes from x-a to 0 , in steps of a" $x-1a, x-2a, ..., x-(x/a) a$ \

  x^r = sum_(b_1=1)^(x/a)[sum_(b_2=0)^(r-1)[binom(r,b_2)(x-b_1 a)^(b_2) a^(r-b_2)]] + 0^r \
   
$

the beauty of this identity is that a recursive sum of the lower terms in pasclas triangle eaquls the rows degree. If we let $a$ be 1 we get a discrete sum, if we let $a$ be a infintesimal we get a continous sum. This is the basis for powers sums in discrete and continous calculus.

Discrete power sum: $ sum_(b=0)^(a)[b^r] $
Continous power sum: $ sum_(b=theta)^(a/theta)[(b theta)^r theta ] "where" theta approx 0^+ $

== Continous ($a approx 0^+$)
$
"let" a = theta approx 0^+ \

x^r = sum_(b_1=1)^(x/theta)[sum_(b_2=0)^(r-1)[binom(r,b_2)(x-b_1 theta)^(b_2) theta^(r-b_2)]] + 0^r \

theta^n = 0 "where" n>1 \

"all terms with" theta "to a degree higher than 1 vanish" \

"all pascals terms besides the last term" r-1 "have" theta^n "where" n>1 \

x^r = sum_(b_1=1)^(x/theta)[binom(r,r-1)(x-b_1 theta)^(r-1) theta^(r-(r-1))] + 0^r \

x^r = binom(r,r-1)sum_(b_1=1)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)] + 0^r \

(x^r-0^r)binom(r,r-1)^(-1) = sum_(b_1=1)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)]\

sum_(b_1=1)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)] + (x-0theta)^(r-1) theta^(1) = sum_(b_1=0)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)] \

(x^r-0^r)binom(r,r-1)^(-1) + (x-0theta)^(r-1) theta^(1) = sum_(b_1=0)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)]\

(x^r-0^r)binom(r,r-1)^(-1) + x^(r-1) theta^(1) = sum_(b_1=0)^(x/theta)[(x-b_1 theta)^(r-1) theta^(1)]\

(x^(r+1)-0^(r+1))binom(r+1,r)^(-1) + x^(r) theta^(1) = sum_(b_1=0)^(x/theta)[(x-b_1 theta)^(r) theta^(1)]\
$

the sum's inner term goes from $x-0 theta = x$ to $x-(x/theta) theta = 0$ ($(x/theta) theta ..=0$)
it's inner term can be reversed, it goes from 0 to x ($0..= (x/theta)theta$)

$
  (x^(r+1)-0^(r+1))binom(r+1,r)^(-1) + x^(r) theta^(1) = sum_(b_1=0)^(x/theta)[(b_1 theta )^(r) theta^(1)]\

  (x^(r+1)-0^(r+1))binom(r+1,r)^(-1) + x^(r) theta^(1) = sum_(b_1=0)^(x/theta)[(b_1 theta )^(r) theta^(1)] = integral_(0)^(x) t^r dif t\

$

the sums term is the second to last term in the pascal row of the degree r aka (r-1). Only if r>=1 will there be a second to last term

here is the origonal r-1 sum:
$
  x^r = sum_(b_1=1)^(x/theta)[sum_(b_2=0)^(r-1)[binom(r,b_2)(x-b_1 theta)^(b_2) theta^(r-b_2)]] + 0^r \
$

0^r where r>=1 is 0
$
  x^(r+1)binom(r+1,r)^(-1) + x^(r) theta^(1) = sum_(b_1=0)^(x/theta)[(b_1 theta )^(r) theta^(1)] = integral_(0)^(x) t^r dif t\

  x^(r+1)(r+1)^(-1) + x^(r) theta^(1) = sum_(b_1=0)^(x/theta)[(b_1 theta )^(r) theta^(1)] = integral_(0)^(x) t^r dif t\

  lim_(theta ->0^+)[x^(r) theta^(1)]=0 \

  x^(r+1)/(r+1) = sum_(b_1=0)^(x/theta)[(b_1 theta )^(r) theta^(1)] = integral_(0)^(x) t^r dif t\
$

== Discrete (a=1)
  $
    "let" a=1  "a should be a divisor of x", x in Z^+\
    x^r = sum_(b_1=1)^(x/1)[sum_(b_2=0)^(r-1)[binom(r,b_2)(x-b_1 1)^(b_2) 1^(r-b_2)]] + 0^r \
    x^r = sum_(b_1=1)^(x)[sum_(b_2=0)^(r-1)[binom(r,b_2)(x-b_1)^(b_2) ]] + 0^r \
    "reverse sum: x-1..=x-x -> x-x..=x-1" \
    x^r = sum_(b_1=0)^(x-1)[sum_(b_2=0)^(r-1)[binom(r,b_2)(b_1)^(b_2) ]] + 0^r \
    x^r = sum_(b_2=0)^(r-1)[binom(r,b_2)sum_(b_1=0)^(x-1)[(b_1)^(b_2)] ] + 0^r \
    "substitution to simplify:" "let" P_(l,u,r) = sum_(b=l)^(u)[b^r] \
    x^r = sum_(b_2=0)^(r-1)[binom(r,b_2)P_(0,x-1,b_2) ] + 0^r \
    "we want P_(0,b,r), the sum ust run and r>=1" \
    (x+1)^(r+1) = sum_(b_2=0)^(r)[binom(r+1,b_2)P_(0,x,b_2) ] \
    "for r>=1" \
    (x+1)^(r+1) = sum_(b_2=0)^(r-1)[binom(r+1,b_2)P_(0,x,b_2) ]+binom(r+1,r)P_(0,x,r) \
    (x+1)^(r+1) = sum_(b_2=0)^(r-1)[binom(r+1,b_2)P_(0,x,b_2) ]+(r+1)P_(0,x,r) \
  $
    the sum terms we dont want, we can use lower degrees (r), isolate their $P_(0,x,r)$ term scale it by the inverse of the sum terms and add it to strip away all sum terms

    $
      (x+1)^(r+1) = sum_(b_2=0)^(r-1)[binom(r+1,b_2)P_(0,x,b_2) ]+(r+1)P_(0,x,r) \
      (x+1)^(r) = sum_(b_2=0)^(r-2)[binom(r,b_2)P_(0,x,b_2) ]+(r)P_(0,x,r-1) \
      ... \
      (x+1)^(1) = (1)P_(0,x,0) \
    $
      staircase elimination, the last K of a row needs to account for the K's from the above rows in the same column.
    $
      sum_(b=1)^(r+1)[K_(r+1,b)(x+1)^b] = P_(0,x,r) \
    $ 

    $
      K_(r+1,r+1)(x+1)^(r+1) = K_(r+1,r+1)[binom(r+1,0)P_(0,x,0)+...+binom(r+1,r-1)P_(0,x,r-1) +(r+1)P_(0,x,r)]  \
      K_(r+1,r)(x+1)^(r) = K_(r+1,r)[binom(r,0)P_(0,x,0)+...+binom(r,r-2)P_(0,x,r-2) +(r)P_(0,x,r-1)]  \
      ... \
      K_(r+1,1)(x+1)^(1) = K_(r+1,1)[(1)P_(0,x,0)]  \
    $

    $
      [K_(r+1,r+1)(r+1)]P_(0,x,r) = P_(0,x,r) \
      [K_(r+1,r+1)binom(r+1,r-1) + K_(r+1,r)(r)]P_(0,x,r-1) =0 \
      [K_(r+1,r+1)binom(r+1,0)+ K_(r+1,r)binom(r,0)+ K_(r+1,1)binom(1,0)]P_(0,x,0) =0
    $
    $
      forall a<r \
      K_(r,a) = -sum_(b=a+1)^(r)[K_(r,b)binom(b,a-1)]binom(a,a-1)^(-1) \
      K_(r,r)=binom(r,r-1)^(-1)
    $

  