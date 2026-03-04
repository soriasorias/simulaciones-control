CONTINUOUS SYSTEM castano

" Version:      1.0
" Abstract:
" Description:  Lorenz demo
" Revision:     1.0
" Author:       filtro
" Created:      1993-05-28

" Inputs and outputs:

" States, derivates and time:

STATE  x1  x2 x1s  x2s 
Der   dx1 dx2 dx1s dx2s

time t
     
k=2

xr=2

kp=1
kd=2


   u=-kp*(x1-xr)-kd*x2+sin(t)

       dx1=x2

       dx2=u/k

   y=x1

   ys=x1s
 
"observador

we=1.5

l1=2*we

l2=we*we


      dx1s=x2s-l1*(ys-y)
       
      dx2s=u/k-l2*(ys-y)
   


 x1:2

 x2:-3 

   END

