#include "SimSpec.h"
// look in ev_bcor where I stopped using this
// it may be better to calculate the normal mean?
float chop_mean(int i) {
   extern int np;
   extern float *x,*y;
   extern int bw;
   i=MIN(MAX(i,bw),np-bw-1);
   plpolf(x+i-bw,y+i-bw,bw+bw+1,2);
   return plpolv(*(x+i));
}

// $Id$
