#set align(center)
suppose you want to count the ways to partition a set into subsets

partition a into b, min c

let $p(a,b,c)$ = ways to partitions a elements into b subsets with a minimum of c elements per subset.

$
  "let" B_1,B_2,...B_b "be our subsets"
  "lets denote their ranges"
  B_1 = {c..=a-((b-1)c)} \
  B_2 = {c..=a-((b-2)c)-B_1} \
  B_3 = {c..=a-((b-3)c)-B_1-B_2} \
  ...
  B_(b-1) = {c..=a-((b-(b-1))c)-B_1-B_2-...-B_(b-2)} \
  "B_b is fixed by the previous B's"
  B_(b) = a-B_1-B_2-...-B_(b-1) \
$

$
  p_(a,b,c) = sum_(b_1=c)^(a-((b-1)c))[sum_(b_2=c)^(a-((b-2)c)-b_1)[sum_(b_3=c)^(a-((b-3)c)-b_1-b_2)[...sum_(b_(b-1)=c)^(a-((b-(b-1))c)-b_1-b_2-...-b_(b-2))[1]]]]
$

we can probably simplify these falling sums into a binomial, we need each sum's upper bound to have the form (previous incremeter)-1 and each lower bound to be 0


lower bound to 0
$
  sum_(b_1=c)^(m)[f(b_1)] = sum_(b_1=0)^(m-c)[f(b_1+c)] \

  p_(a,b,c) = sum_(b_1=0)^(a-((b-1)c)-c)[sum_(b_2=c)^(a-((b-2)c)-(b_1+c))[sum_(b_3=c)^(a-((b-3)c)-(b_1+c)-b_2)[...sum_(b_(b-1)=c)^(a-((b-(b-1))c)-(b_1+c)-b_2-...-b_(b-2))[1]]]] \

  p_(a,b,c) = 
  sum_(b_1=0)^(a-((b-1)c)-c)[
    sum_(b_2=0)^(a-((b-2)c)-(b_1+c)-c)[
      sum_(b_3=0)^(a-((b-3)c)-(b_1+c)-(b_2+c)-c)[
        ...sum_(b_(b-1)=0)^(a-((b-(b-1))c)-(b_1+c)-(b_2+c)-...-(b_(b-2)+c)-c)
        [1]
      ]
    ]
  ] \

  p_(a,b,c) = 
  sum_(b_1=0)^(a-((b-1)c)-1c)[
    sum_(b_2=0)^(a-((b-2)c)-(b_1)-2c)[
      sum_(b_3=0)^(a-((b-3)c)-(b_1)-(b_2)-3c)[
        ...sum_(b_(b-1)=0)^(a-((b-(b-1))c)-(b_1)-(b_2)-...-(b_(b-2))-c(b-1))
        [1]
      ]
    ]
  ] \

  p_(a,b,c) = 
  sum_(b_1=0)^(a-(b-1+1)c)[
    sum_(b_2=0)^(a-(b-2+2)c-(b_1))[
      sum_(b_3=0)^(a-(b-3+3)c-(b_1)-(b_2))[
        ...sum_(b_(b-1)=0)^(a-(b-(b-1)+(b-1))c-(b_1)-(b_2)-...-(b_(b-2)))
        [1]
      ]
    ]
  ] \

  p_(a,b,c) = 
  sum_(b_1=0)^(a-b c)[
    sum_(b_2=0)^(a-b c -b_1)[
      sum_(b_3=0)^(a- b c -b_1-b_2)[
        ...sum_(b_(b-1)=0)^(a- b c -b_1-b_2-...-b_(b-2))
        [1]
      ]
    ]
  ]
$

$
  sum_(b_1=0)^(m)[f(m-b_1)] = sum_(b_1=0)^(m)[f(b_1)] 
$

$
  p_(a,b,c) = 
  sum_(b_1=0)^(a-b c)[
    sum_(b_2=0)^(b_1)[
      sum_(b_3=0)^(a- b c -b_1-b_2)[
        ...sum_(b_(b-1)=0)^(a- b c -b_1-b_2-...-b_(b-2))
        [1]
      ]
    ]
  ] \
  "the 2nd sums upper bound is eqauivlent to" a-b c -b_1 \
  "let this be our new m" \
  "the third sums is just m minus b_2" \
  "so we can apply the idneitty to it too, and so on" \
  a-b c -b_1 = m \
  sum_(b_2=0)^(m)[sum_(b_3=0)^(m-b_2)[...]] = 
    sum_(b_2=0)^(m)[sum_(b_3=0)^(b_2)[...]] \
    m "also eaquls" b_1 \
    sum_(b_2=0)^(b_1)[sum_(b_3=0)^(b_2)[...]] \

    p_(a,b,c) = 
    sum_(b_1=0)^(a-b c)[
      sum_(b_2=0)^(b_1)[
        sum_(b_3=0)^(b_2)[
          ...sum_(b_(b-1)=0)^(b_(b-2))
          [1]
        ]
      ]
    ]
$


  since $sum^(-1)$ just dosent run 
  $
    sum_(b_1=0)^(a-b c)[sum_(b_2=0)^(b_1)[f(b_2)]] = sum_(b_1=0)^(a-b c+1)[sum_(b_2=0)^(b_1-1)[f(b_2)]] \
  $


$
  p_(a,b,c) = overbrace(
  sum_(b_1=0)^(a-b c+(b-2))[
    sum_(b_2=0)^(b_1-1)[
      sum_(b_3=0)^(b_2-1)[
        ...sum_(b_(b-1)=0)^(b_(b-2)-1)
        [1]
      ]
    ]
  ],b-1 "sums")
$

at b=1, the sums dont run, and there is only 1 possible way to parition a element, min c into 1 set, that is the same set that is being paritioned, so you can add a algebraic switch that produces 1 at b=1 and 0 otherwise. binom(0,b-1), 0^(b-1) all work. now the identity is a perfect match for binom_hockey_recurssion.

binom_hockey_recurssion 
$
   "for all" n in ZZ_>=0 \
   binom(a,n) = overbrace(sum_(b=0)^(a-1)[   
     sum_(c=0)^(b-1)[...sum_(n_n=0)^(n_(n-1)-1)[1] ...] ],n "sums") + binom(0,n) \
 $

 
 $
   p_(a,b,c) = binom(a-b c+(b-2)+1,b-1) = binom(a-b c+b-1,b-1)
 $






