#include "SimSpec.h"
void polf(float *x,float *y,int n,double c[][MAXPOLDEG]) {
   int i,i1,i3,j;
   float g0,g1,s,s0,s1,xs,ys;
   extern int kref;

   for (kref=n-1,i3=1;i3<=n;i3++) {
      for (i=i3-1,xs=ys=s0=s1=0,j=1;j<=n;j++) {
         for (g0=0,g1=1,i1=1;i1<=i;i1++) {
            s=i1==1?0:c[1][i1-2]*g0;
            g0=(x[j-1]-c[0][i1-1])*g1-s;
            s=g0;
            g0=g1;
            g1=s;
         }
         s1+=g1*g1;
         ys+=g1*y[j-1];
         if (i!=kref) {
            s0+=g0*g0;
            xs+=g1*g1*x[j-1];
         }
      }
      if (i!=kref) {
         c[0][i]=xs/s1;
         if (i!=0)
            c[1][i-1]=s1/s0;
      }
      c[2][i]=ys/s1;
   }
}
// $Id$
