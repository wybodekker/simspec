#include "SimSpec.h"
void setref(int iref,float x1,float x2) {
   extern double itox_coef[3][MAXPOLDEG];
   extern double xtoi_coef[3][MAXPOLDEG];
   extern float xref[MAXREF];           // will obtain datapoint nr of max between xref1/2
   extern float yref[MAXREF];           // will obtain datapoint nr of max between xref1/2
   extern float *y;
   extern int verbose;
   float s;
   int i,j;
   // find the datapoint number with maximum y between xref1 and xref2:
   for (s=0,i=xtoi(x1);i<=xtoi(x2);i++)
      if (y[i]>=s) {
         s=y[i];
         xref[iref]=i;
      }
   if (verbose)
      fprintf(stderr,"%d %g %g %g %g\n",iref,yref[iref],xref[iref],x1,x2);
   j=iref==1?1:0;
   polf(xref+1-j,yref+1-j,iref+j,itox_coef);
   polf(yref+1-j,xref+1-j,iref+j,xtoi_coef);
}
// $Id$
