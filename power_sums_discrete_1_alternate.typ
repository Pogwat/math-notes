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

x^r has a max power term of $P_(x-1,r-1)$, $x^(r-1)$ max: $P_(x-1,r-2)$, $x^(r-(r-1))$ max: $P_(x-1,r-(r-1)-1)$, $x^(0)$ max: N/A sum dosent run $0-1=-1$.

if you go down by one degree, all the higher degrees poewr terms overlap excpet the last one, the second to last term of the lower degree can be used to remove the 2nd to last power term in the higher degree. Repeat this process for all lower powers and account for overlap and the goal will be reached.
$
  x^r =sum_(b=0)^(r-1)[binom(r,b)P_(x-1,b)] +0^r\
  x^(r-1) =sum_(b=0)^(r-2)[binom(r-1,b)P_(x-1,b)] +0^(r-1)\
  x^(r-(r-1)) =sum_(b=0)^(r-(r-1)-1)[binom(r-(r-1),b)P_(x-1,b)] +0^(r-(r-1))\ x^0 = 0^0\
  sum_(b=1)^(r)[x^b]= 
    [overbrace(binom(r,r-1)P_(x-1,r-1),x^r)]+ [overbrace(binom(r,r-2)P_(x-1,r-2),x^r)+overbrace(binom(r-1,r-2)P_(x-1,r-2),x^(r-1))]+ ...+ [overbrace(binom(r,0)P_(x-1,0),x^r)+overbrace(binom(r-1,0)P_(x-1,0),x^(r-1))+...+overbrace(binom(1,0)P_(x-1,0),x^1)] \
  "let" sum_(b=1)^(r)[K_(r,r-b)x^b]= P_(x-1,r-1)\
  sum_(b=1)^(r)[K_(r,r-b)x^b]= 
    [overbrace(K_(r,0)binom(r,r-1)P_(x-1,r-1),x^r)]
    + \ [overbrace(K_(r,0)binom(r,r-2)P_(x-1,r-2),x^r)+overbrace(K_(r,1)binom(r-1,r-2)P_(x-1,r-2),x^(r-1))]
    + ...+\ [overbrace(K_(r,0)binom(r,0)P_(x-1,0),x^r)+overbrace(K_(r,1)binom(r-1,0)P_(x-1,0),x^(r-1))+...+overbrace(K_(r,r-1)binom(1,0)P_(x-1,0),x^1)] \
  "to isolate P_(x-1,r-1) all lower p's must be removed by the K's" \
  [overbrace(K_(r,0)binom(r,r-1),x^r)]P_(x-1,r-1) = P_(x-1,r-1)
   \ [overbrace(K_(r,0)binom(r,r-2),x^r)+overbrace(K_(r,1)binom(r-1,r-2),x^(r-1))]P_(x-1,r-2) = 0
  \ ...\ [overbrace(K_(r,0)binom(r,0),x^r)+overbrace(K_(r,1)binom(r-1,0),x^(r-1))+...+overbrace(K_(r,r-1)binom(1,0),x^1)]P_(x-1,0) =0 \
  
  forall (r-1)>=a>=1 | a in ZZ^+ \
  sum_(b=a)^(r)[K_(r,r-b)binom(b,a-1)] = 0,
  sum_(b=r)^(r)[K_(r,r-b)binom(b,r-1)] = 1 \
  sum_(b=a+1)^(r)[K_(r,r-b)binom(b,a-1)]+K_(r,r-a)binom(a,a-1) = 0 \
  -1 sum_(b=a+1)^(r)[K_(r,r-b)binom(b,a-1)]binom(a,a-1)^(-1) = K_(r,r-a) \
$
$  
  "let" a=r-c \
  forall c | c in ZZ^+ | c>=1 |c<=(r-1) \
  -1 sum_(b=(r-c)+1)^(r)[K_(r,r-b)binom(b,(r-c)-1)]binom((r-c),(r-c)-1)^(-1) = K_(r,c) \
  -(r-c)^(-1) sum_(b=(r-c)+1)^(r)[K_(r,r-b)binom(b,(r-c)-1)] = K_(r,c) \
  "also" \ 
  sum_(b=r)^(r)[K_(r,r-b)binom(b,r-1)] = 1 =>
  K_(r,0)= binom(r,r-1)^(-1)
$
Simplify the sum
$
  b in ZZ^+ : m =sum_(c=a-b)^(a)[f(a-c)f(c,a-b)] = \
  m = sum_(c=0)^(a-(a-b))[f(a-(c+(a-b)))f((c+(a-b)),a-b)] = \
  m = sum_(c=0)^(b)[f(b-c)f((c+a-b),a-b)] = \
  m = sum_(c=0)^(b)[f(c)f(a-c,a-b)] \
$

$
-(r-c)^(-1) sum_(b=0)^(r-(r-c+1))[K_(r,r-(b+(r-c+1)))binom((b+(r-c+1)),(r-c)-1)] = K_(r,c) \
-(r-c)^(-1) sum_(b=0)^(c-1)[K_(r,r-(b+(r-c+1)))binom((b+(r-c+1)),(r-c)-1)] = K_(r,c) \
"reverse the sum" \
-(r-c)^(-1) sum_(b=0)^(c-1)[K_(r,r-(b+r))binom((b+r),(r-c)-1)] = K_(r,c) \
-(r-c)^(-1) sum_(b=0)^(c-1)[K_(r,b)binom((b+r),(r-c)-1)] = K_(r,c) \
   

$


  


