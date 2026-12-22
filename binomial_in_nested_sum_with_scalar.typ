#set align(center)
$
  "let" G_(a,n,x) = overbrace(sum_(b_1=0)^(a-1)[binom(a,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)...sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)x^(b_n)]]],n "sums") \
  G_(a,n+1,x) = overbrace(sum_(b_1=0)^(a-1)[binom(a,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)...sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)sum_(b_(n+1)=0)^(b_(n)-1)[binom(b_(n),b_(n+1))x^(b_(n+1))]]]],n+1 "sums") \
  G_(a,n+1,x_1) - G_(a,n,x_2) = overbrace(sum_(b_1=0)^(a-1)[binom(a,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)...sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)[sum_(b_(n+1)=0)^(b_(n)-1)[binom(b_(n),b_(n+1))(x_1)^(b_(n+1))]-(x_2)^(b_n)]  ]]],n+1 "sums") \
$

$
  [sum_(b_(n+1)=0)^(b_(n)-1)[binom(b_(n),b_(n+1))(x_1)^(b_(n+1))]-(x_2)^(b_n)]
$
if we get this part equal to $x^(b_n)$ the entire sum will match $G_(a,n,x)$
more precisely we need to get this eaqul to $a^(b_n)$ whatever $a$ is.

this is where newtons binomial therom comes in handy, if mymemeory serves me correct we can just move the last term of newtons equation out of its sum and it will roughly match this

$
  (x_2+a)^(b_n)=sum_(b_(n+1)=0)^(b_n)[binom(b_n,b_(n+1))(x_2)^(b_(n+1))a^(b_n-b_(n+1))] \
  (x_2+a)^(b_n)=sum_(b_(n+1)=0)^(b_n-1)[binom(b_n,b_(n+1))(x_2)^(b_(n+1))a^(b_n-b_(n+1))] + (x_2)^(b_n) \
  (x_2+1)^(b_n)=sum_(b_(n+1)=0)^(b_n-1)[binom(b_n,b_(n+1))(x_2)^(b_(n+1))] + (x_2)^(b_n) \
  (x_1+1)^(b_n) - (x_1)^(b_n)  - (x_2)^(b_n)=sum_(b_(n+1)=0)^(b_n-1)[binom(b_n,b_(n+1))(x_1)^(b_(n+1))]  - (x_2)^(b_n)
$
not quite a single power
$
  G_(a,n+1,x_1) - G_(a,n,x_2) = overbrace(sum_(b_1=0)^(a-1)[binom(a,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)...sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)[(x_1+1)^(b_n) - (x_1)^(b_n)  - (x_2)^(b_n)] ]]],n "sums") \
  G_(a,n+1,x_1) - G_(a,n,x_2) = G_(a,n,(x_1+1)) - G_(a,n,x_2) - G_(a,n,x_1) \
  G_(a,n+1,x_1) = G_(a,n,(x_1+1)) - G_(a,n,x_1)  \
$

$
  G_(a,n,x_1) = G_(a,n-1,(x_1+1)) - G_(a,n-1,x_1) 
$
if i recall correctly pascals identity had a very similar recursion, some signs were flipped i think 

$
  binom(a,n) = binom(a-1,n-1) + binom(a-1,n) \
$

in my g indeity a never changes, only n and x_1 do, the diffrences beetwen their versions are 1, n-1..=n (1), x_1..=(x+1), i could either the a or n parts of pascals identity to try and match these. To lessen this mental load ill express G in what i need.
$
  "let" G_(a,n,x_1) = f_(n,x_1)
$

$
  f_(n,x_1) = f_(n-1,x_1+1) - f_(n-1,x_1)
$
     

$
  f_(n,x_1) = f_(n-1,x_1+1) - [ f_(n-2,x_1+1) - f_(n-2,x_1)] \
  f_(n,x_1) = f_(n-1,x_1+1) - [ f_(n-2,x_1+1) - [ f_(n-3,x_1+1) - [... - [ f_(n-n,x_1+1) - f_(n-n,x_1)] ]]
$

$
  f_(n,x_1) = sum_(b=1)^(n)[(-1)^(b-1)f_(n-b,x_1+1)] + (-1)^(n)f_(0,x_1) \ f_(n,x_1) = sum_(b=0)^(n-1)[(-1)^(n-1-b)f_(b,x_1+1)] + (-1)^(n)f_(0,x_1) \

  

  f_(n,x_1) = sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)f_(b_2,x_1+2)] + (-1)^(b_1)f_(0,x_1+1)]] + (-1)^(n)f_(0,x_1) \
$
expanding n times forces the inner most sum to have a max possible upper bound of n-n, this is a result of the falling upper bounds.
$
  f_(n,x_1) = sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[...\ [sum_(b_n=0)^(b_(n-1)-1)[(-1)^(b_(n-1)-1-b_n)f_(b_n,x_1+n)] + (-1)^(b_(n-1))f_(0,x_1+(n-1))]\ ]] + (-1)^(b_1)f_(0,x_1+1)]] + (-1)^(n)f_(0,x_1) \

  f_(n,x_1) =  (-1)^(n)f_(0,x_1) \
  + sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[(-1)^(b_1)]]f_(0,x_1+1) + ...  \
  + 
  sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[... sum_(b_(n-1)=0)^(b_(n-2)-1)[ (-1)^(b_(n-2)-1-b_(n-1))[(-1)^(b_(n-1))] ]] ]f_(0,x_1+(n-1))  \
  +
  sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[...[sum_(b_n=0)^(b_(n-1)-1)[(-1)^(b_(n-1)-1-b_n)]] ]] ]]f_(b_n,x_1+n) \
$
b_(n-1)-1 is 0, so b_n..=b_(n-1) runs only once at b_n=0, so subtracting b_n does nothing its zero, it can be removed
$
  f_(n,x_1) =  (-1)^(n)f_(0,x_1) \
  + sum_(b_1=0)^(n-1)[(-1)^(n-1)]f_(0,x_1+1) + ...  \
  + 
  overbrace( sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[... sum_(b_(n-1)=0)^(b_(n-2)-1)[ (-1)^(b_(n-2)-1) ]] ]]],n-1 "sums")f_(0,x_1+(n-1))  \
  +
  overbrace(sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[...[sum_(b_n=0)^(b_(n-1)-1)[(-1)^(b_(n-1)-1)]] ]] ]],n "sums")f_(b_n,x_1+n) \
$


i recall the expanded form of pascals identity is nested falling sums
$
  overbrace(sum_(b_1=0)^(a-1)[sum_(b_2=0)^(b_1-1)[...sum_(b_n=0)^(b_(n-1)-1)[1]]],n "sums") + binom(0,n) = binom(a,n)
$


this sum is really just a nested failing sum of 1 with a +- sign attached, if i can figure out the sign i can turn it into a binomial 


$
  "let" B_(n) = overbrace(sum_(b_1=0)^(n-1)[(-1)^(n-1-b_1)[sum_(b_2=0)^(b_1 -1)[(-1)^(b_1-1-b_2)[...[sum_(b_n=0)^(b_(n-1)-1)[(-1)^(b_(n-1)-1)]] ]] ]],n "sums") \
  B_(n) = overbrace(sum_(b_1=0)^(n-1)[sum_(b_2=0)^(b_1 -1)[...sum_(b_n=0)^(b_(n-1)-1)[(-1)^((b_(n-1)-1) + ... + (b_1-1-b_2) + (n-1-b_1) )]] ],n "sums")
$

