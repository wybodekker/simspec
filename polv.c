#include "SimSpec.h"
float polv(float x,double c[][MAXPOLDEG]) {
   extern int kref;
   int i;
   float d0=0,d1,g0=0,g1,s,s1;

   for (s1=c[2][0],d1=0,g1=i=1;i<=kref;i++) {
      s=i==1?0:c[1][i-2]*d0;
      d0=(x-c[0][i-1])*d1-s+g1;
      s=d0;
      d0=d1;
      d1=s;
      s=i==1?0:c[1][i-2]*g0;
      g0=(x-c[0][i-1])*g1-s;
      s=g0;
      g0=g1;
      g1=s;
      s1+=c[2][i]*g1;
   }
   return s1;
}
// $Id$
