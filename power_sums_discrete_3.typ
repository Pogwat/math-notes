
$
"from discrete_power_sums_1_alternative" \
"let" P_(x,r) = sum_(b=0)^(x)[b^r]  \
"let" sum_(b=1)^(r)[K_(r,r-b)x^b]= P_(x-1,r-1) \
$

$
"a property of" P_(r,x) \
P_(r,x) + (x+1)^r = P_(r,x+1)
$

$
  (x+1)^r = P_(r,x+1) - P_(r,x) \

 x^r = P_(r,x) - P_(r,x-1) \

 P_(x,r) = sum_(b=0)^(x)[b^r] \
 P_(x,r) = sum_(b=0)^(x)[P_(r,b) - P_(r,b-1)] \
 P_(x,r) = sum_(b=0)^(x-1)[P_(r,b) - P_(r,b-1)] + P_(r,x) - P_(r,x-1) \
  P_(x,r) - P_(r,x) + P_(r,x-1) = sum_(b=0)^(x-1)[P_(r,b) - P_(r,b-1)]  \
 

 
$