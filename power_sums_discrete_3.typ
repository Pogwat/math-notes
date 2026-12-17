
$
"from discrete_power_sums_1_alternative" \
"let" P_(x,r) = sum_(b=0)^(x)[b^r]  \
"let" sum_(b=1)^(r)[K_(r,r-b)x^b]= P_(x-1,r-1) \
$

$
"a property of" P_(r,x) \
P_(x,r) + (x+1)^r = P_(x+1,r)
$

$
  (x+1)^r = P_(x+1,r) - P_(x,r) \
  (x)^r = P_(x,r) - P_(x-1,r) \
  P_(x,r) = sum_(b=0)^(x)[b^r] \
  P_(x,r) = sum_(b=0)^(x)[P_(b,r) - P_(b-1,r) ] \
  P_(x,r) = P_(0,r) - P_(0-1,r) + P_(1,r) - P_(1-1,r) + ... + P_(x-1,r) - P_(x-2,r) +P_(x,r) - P_(x-1,r)

  
$