#include "SimSpec.h"
int xtoi(float x) {
   extern double xtoi_coef[3][MAXPOLDEG];
   extern int spectype;
   int i=(int)(polv(x,xtoi_coef)+.5);
   float xx,xx1;

   if (spectype==MPS) {
      xx=itox(i);
      xx1=itox(i+1);
      i+=(int)((x-xx)/(xx1-xx));
   }
   return i;
}
// $Id$
