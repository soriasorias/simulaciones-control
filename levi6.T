CONTINUOUS SYSTEM castano

" Version:      1.0
" Abstract:
" Description:  Lorenz demo
" Revision:     1.0
" Author:       filtro
" Created:      1993-05-28

" Inputs and outputs:

" States, derivates and time:

STATE  y1 y2 L   ys1  ys2 Ls  e1  e2  e3  e4  q1 q2 q3  Li  La q4
Der  dy1 dy2 dL dys1 dys2 dLs de1 de2 de3 de4 dq1 dq2 dq3 dLi dLa  dq4

time t
     



      
         


   

 ci=6.4/(1000)

  m=0.085


  R=2.5

  y0=0.01






      kk1=1/(2*ci*m)
        kk2=R/ci

  ub=Lb*y0*k2

 Lb=  sqrt(2*ci*m*g)

   k1=1
    k2=0.01

   wi=70
    L1=wi^4
     L2=4*wi^3
      L3=6*wi^2
           L4=4*wi

ep=0.5

    gii=t*3.14/(2*ep)

Sf= if t>ep then 1 else  sin(gii)^4 
   
  we=1.8
  kp1=3*we
   kp2=3*we^2
    kp3=we^3

      kpp=we^2
        kdd=2*we


     ua=(Uaa)*Sf

   "    uaa=-1*Sii/(abs(Sii)+ep)-Sii-kdd*q4-kpp*q2


      uaa=e4-(kp1*e1+kp2*e2+kp3*e3)


 Li:.1


     dLi=abs(Sii)-100*ep*Li




  Sii=e3+kdd*e2+kpp*ey 



  y1:0.01

  y2:.1

 ys1:.005

   Ls:1


   La:1

    dLa=5*(-La+Ls)

  L:1

   dy1=y2
    dy2=k1*L*L-g
     dL=-k2*(y0-y1)*L+u1


            Ft=-k2*(y0-y1)*L

                u1=v/(2*k1*L)+k2*L*(y0-y1)

                v=-kp1*(y1-yr)-kp2*(y2-vr)-kp3*(k1*L*L-g)


   kol=1/(2*k1*k2)


   dys1=ys2+0*kol*ua/(L)
    dys2=k1*Ls*Ls-g  

"   dys2=k1*Ls*Ls-g

       dLs=-k2*(y0-ys1)*Ls+u1+ ua/(2*k1*L)




  ey=ys1-y1


 de1=e2-L4*(e1-ey)
 de2=e3-L3*(e1-ey)
 de3=e4-L2*(e1-ey)+ua  
 de4=-L1*(e1-ey)


  hd=2*we  

   hp=we*we

    Ai=5
     yr=y0*sin(t/Ai)/2

      vr=y0*cos(t/Ai)/(2*Ai) 

   Wii=k1*L*L-g+hp*(y1-yr)+hd*(y2-vr)

   fii=Wii/(ep+abs(Wii))
   

   T11= g*hd/Ls-hd*k1*Ls+2*k1*k2*Ls*y0
   T22=-2*k1*k2*Ls*y1-hp*y2/Ls- fii/Ls -0.5*Wii/Ls
   Ter=T11+T22

   u11=Ter/(2*k1)

  "  u1=(-fii/L-.5*Wii)/(2*k1)    
 
   
     "et=ys1-y1

    

epp=1/1000 
      
   et=ys1-y1

      ett=sin(t)

     vt=cos(t)
      
     at=-sin(t)

      
   N=2
   lan=sqrt(N)
   alfa=1.2*N


          dq1=q2-lan*E11*(abs(q1-et))^(1/2)
 
          E11=(q1-et)/(abs(q1-et)+epp)

           dq2=-alfa*E11


            E22=(q3-q2)/(epp+abs(q3-q2))

            dq3=q4-alfa*E22*sqrt(abs(q3-q2))

             E33=(q3-dq2)/(abs(q3-dq2)+epp)

             dq4=-alfa*E22

    L33=1.25*N
    L22=1.5*sqrt(N)
    L11=1.5*N

    g=5

   END


 