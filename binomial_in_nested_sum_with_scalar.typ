#set align(center)
$
  "let" G_(a,n,x) = overbrace(sum_(b_1=0)^(a-1)[binom(a,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)...sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)x^(b_n)]]],n "sums") \

     (x+a)^r = sum_(b_1=0)^(r)[binom(r,b_1)x^(b_1) a^(r-b_1)] \
     (x+1)^r = sum_(b_1=0)^(r-1)[binom(r,b_1)x^(b_1)] + x^r  \
     ((x'+1)+1)^r = sum_(b_1=0)^(r-1)[binom(r,b_1)(x'+1)^(b_1)] + (x'+1)^r  \
     ((x'+1)+1)^r = sum_(b_1=0)^(r-1)[binom(r,b_1)sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)(x')^(b_2)] + (x')^(b_2)] + (x'+1)^r \
     (x+n)^r = sum_(b_1=0)^(r-1)[binom(r,b_1)(x+(n-1))^(b_1)]+(x+(n-1))^(r) \
     (x+n)^r = sum_(b_1=0)^(r-1)[binom(r,b_1)  
       (sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)(x+(n-2))^(b_2)] + (x+(n-2))^(b_1))
     ] + (x+(n-1))^(r) \
     (x+n)^r = overbrace(sum_(b_1=0)^(r-1)[binom(r,b_1)  
       sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)
         ... sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)(x+(n-n))^(b_n)]+(x+(n-n))^(b_(n-1))
       ]+(x+(n-2))^(b_1)
     ]+(x+(n-1))^(r), n "sums") \

     (x+n)^r = overbrace(sum_(b_1=0)^(r-1)[binom(r,b_1)  
            sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)
              ... sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)(x+0)^(b_n)]+(x+0)^(b_(n-1))
            ]+(x+(n-2))^(b_1)
          ]+(x+(n-1))^(r), n "sums") \

     (x+n)^r = \
     overbrace(sum_(b_1=0)^(r-1)[binom(r,b_1)  
       sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)
         ... sum_(b_n=0)^(b_(n-1)-1)[binom(b_(n-1),b_n)(x+0)^(b_n)]
       ]
     ], n "sums")
     + \
     overbrace(sum_(b_1=0)^(r-1)[binom(r,b_1)  
       sum_(b_2=0)^(b_1-1)[binom(b_1,b_2)
         ... sum_(b_(n-1)=0)^(b_(n-2)-1)[binom(b_(n-2),b_(n-1))(x+0)^(b_(n-1))]
       ]
     ], n-1 "sums") 
     + ... + \
     overbrace(sum_(b_1=0)^(r-1)[binom(r,b_1)(x+(n-2))^(b_1)], 1 "sums") 
     + \
     (x+(n-1))^(r) \

     (x+n)^r = G_(r,n,x) + G_(r,n-1,x) + G_(r,n-2,x+1) + ... + G_(r,1,x+(n-2)) + (x+(n-1))^r \
     (x+n)^r = sum_(b=1)^(n-1)[G_(r,b,(x+(n-(b+1))))] + (x+(n-1))^r + G_(r,n,x) \

     ((x-n)+n)^r = x^r =  sum_(b=1)^(n-1)[G_(r,b,((x-n)+(n-(b+1))))] + ((x-n)+(n-1))^r + G_(r,n,(x-n)) \
     x^r =  sum_(b=1)^(n-1)[G_(r,b,((x-(b+1))))] + ((x-1))^r + G_(r,n,(x-n)) \
     

$

$
     "you can stop at any layer" \
    (x+n)^r = ((x+a)+(n-a))^r = \
    (x+n)^r = ((x+a)+(n-a))^r = sum_(b=1)^(n-1)[G_(r,b,(x+(n-(b+1))))] + (x+(n-1))^r + G_(r,n,x)  \
    ((x+a)+(n-a))^r =(x+n)^r  = sum_(b=1)^((n-a)-1)[G_(r,b,((x+a)+((n-a)-(b+1))))] + ((x+a)+((n-a)-1))^r + G_(r,n-a,x+a) \
    (x+n)^r  = sum_(b=1)^((n-a)-1)[G_(r,b,(x+(n-(b+1))))] + (x+(n-1))^r + G_(r,n-a,x+a) \
      (x+n)^r - (x+(n-1))^r = sum_(b=1)^(n-1)[G_(r,b,(x+(n-(b+1))))] + cancel((x+(n-1))^r) + G_(r,n,x) = sum_(b=1)^((n-a)-1)[G_(r,b,(x+(n-(b+1))))] + cancel((x+(n-1))^r) + G_(r,n-a,x+a) \
       (x+n)^r - (x+(n-1))^r = sum_(b=1)^(n-1)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n,x) = sum_(b=1)^((n-a)-1)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n-a,x+a) \
       "let" a=1 \

       (x+n)^r - (x+(n-1))^r = sum_(b=1)^(n-1)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n,x) = sum_(b=1)^(n-2)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n-1,x+1) \
       (x+n)^r - (x+(n-1))^r = sum_(b=1)^(n-2)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n-1,x) + G_(r,n,x) = sum_(b=1)^(n-2)[G_(r,b,(x+(n-(b+1))))]  + G_(r,n-1,x+1) \
      (x+n)^r - (x+(n-1))^r -sum_(b=1)^(n-2)[G_(r,b,(x+(n-(b+1))))] = G_(r,n-1,x) + G_(r,n,x) =  G_(r,n-1,x+1) \
      (x+n)^r - (x+(n-1))^r -sum_(b=1)^(n-2)[G_(r,b,(x+(n-(b+1))))] - G_(r,n-1,x) = G_(r,n,x) =  G_(r,n-1,x+1) -  G_(r,n-1,x)\
      "this is a similar recurrence to pascals identity" \
      G_(r,n,x) =  G_(r,n-1,x+1) -  G_(r,n-1,x)\
$

$
  "if we solve the relation we can solve for" G_(r,n,x) \
  "goal" f(a,b) "in terms of" f(0,0) \
  f(a,b) = f(a-1,b+1) - f(a-1,b) 
  "recursviley expad rhs" \
  f(a,b) = f(a-1,b+1) - [f((a-1)-1,b+1) - f((a-1)-1,b) ] \
  f(a,b) = f(a-1,b+1) - [f(a-2,b+1) - f(a-2,b) ] \
  f(a,b) = f(a-1,b+1) - [f(a-2,b+1) - [f(a-3,b+1) - f(a-3,b) ] ] \
  f(a,b) = sum_(m=0)^(a-1)[(-1)^((a-1)-m) f(m,b+1) ] + (-1)^(1+(a-1)) f(a-a,b) \
  f(a,b) = sum_(m=0)^(a-1)[(-1)^((a-1)-m) f(m,b+1) ] + (-1)^(a) f(0,b) \

  f(a,b) = sum_(m=0)^(a-1)[(-1)^((a-1)-m) [sum_(m_1=0)^(m-1)[(-1)^((m-1)-m_1)  f(m_1,b+2) ] + (-1)^(m) f(0,b+1)] ] + (-1)^(a) f(0,b) \

  f(a,b) = sum_(m_1=0)^(a-1)[(-1)^((a-1)-m_1) [sum_(m_2=0)^(m_1-1 )[(-1)^((m_1-1)-m_2)  ...[sum_(m_k=0)^(m_(k-1)-1)[(-1)^((m_(k-1)-1)-m_k) \ f(m_k,b+k) ] + (-1)^(m_(k-1)) f(0,b+(k-1))] ... ] + (-1)^(m_1) f(0,b+1)] ] + (-1)^(a) f(0,b)  \

    f(a,b) = 
    sum_(m_1=0)^(a-1)[ 
      [ (-1)^((a-1)-m_1) 
        sum_(m_2=0)^(m_1-1 )[ 
          (-1)^((m_1-1)-m_2)  ... [  \
            sum_(m_k=0)^(m_(k-1)-1)[
              (-1)^((m_(k-1)-1)-m_k)  f(m_k,b+k) 
            ] + (-1)^(m_(k-1)) f(0,b+(k-1))
          ] ... 
        ] + (-1)^((a-1)-m_1)(-1)^(m_1) f(0,b+1)
      ] 
    ] + (-1)^(a) f(0,b) 

    f(a,b) = 
    sum_(m_1=0)^(a-1)[ 
      [
        sum_(m_2=0)^(m_1-1 )[ 
            ... [  \
            sum_(m_k=0)^(m_(k-1)-1)[
              (-1)^((a-1)-m_1)
              (-1)^((m_1-1)-m_2)
              ...
              (-1)^((m_(k-1)-1)-m_k)  
                f(m_k,b+k) 
            ] +               
            (-1)^((a-1)-m_1)
            (-1)^((m_1-1)-m_2)
            ...
            (-1)^(m_(k-1)) f(0,b+(k-1))
          ] ... 
        ] + (-1)^((a-1)-m_1)(-1)^(m_1) f(0,b+1)
      ] 
    ] + (-1)^(a) f(0,b) 

    f(m_0,b) = 
    sum_(m_1=0)^(m_0-1)[ 
      [
        sum_(m_2=0)^(m_1-1 )[ 
            ... [  \
            sum_(m_k=0)^(m_(k-1)-1)[
              (-1)^([(m_0-1)-m_1] + [(m_1-1)-m_2] + ... +[(m_(k-1)-1)-m_k]) 
                f(m_k,b+k) 
            ] +               
            (-1)^([(m_0-1)-m_1] + [(m_1-1)-m_2] + ... + m_(k-1)) f(0,b+(k-1))
          ] ... 
        ] + (-1)^((m_0-1)-m_1)(-1)^(m_1) f(0,b+1)
      ] 
    ] + (-1)^(m_0) f(0,b) 

    f(m_0,b) = 
    sum_(m_1=0)^(m_0-1)[ 
      [
        sum_(m_2=0)^(m_1-1 )[ 
            ... [  \
            sum_(m_k=0)^(m_(k-1)-1)[
              (-1)^(
                sum_(l=0)^(k-1)[m_l -1]
                -sum_(l=1)^(k)[m_l]
              ) 
                f(m_k,b+k) 
            ] +               
            (-1)^(
              [(m_0-1)-m_1] + [(m_1-1)-m_2] + ... + m_(k-1)) f(0,b+(k-1)
              
            )
          ] ... 
        ] + (-1)^((m_0-1)-m_1)(-1)^(m_1) f(0,b+1)
      ] 
    ] + (-1)^(m_0) f(0,b) 

    


    
$

     

     



