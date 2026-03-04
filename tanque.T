CONTINUOUS SYSTEM castano

" Version:      1.0
" Abstract:
" Description:  Lorenz demo
" Revision:     1.0
" Author:       filtro
" Created:      1993-05-28

" Inputs and outputs:

" States, derivates and time:

STATE  h1 h2   
Der   dh1 dh2

time t
     

    s1 = 0.05
 s2 = 0.05 
A = 1
h2b = 0.5
h1b = ((s1/s2)^2 + 1) *h2b


  ub=s1*sqrt(2*g*(h1b-h2b))
g=9

 we=1

 k1= -0.15* sqrt(g) + 2* we


 k2=0.1* (g - 20*sqrt(g)*we + 200*we^2)/sqrt(g)


  ud=-k1*(h1-h1b)-k2*(h2-h2b)

   u=ud+ub
 



   dh1=u/A-(s1/A)*sqrt(2*g*(h1-h2))

    
   dh2=(s1/A)*sqrt(2*g*(h1-h2))-(s2/A)*sqrt(2*g*h2)





 h1:0.5

 h2:0.2






 

   uu1=ud+ub

    

  
 

   END

