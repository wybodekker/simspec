#include "SimSpec.h"
void find_nearest_regions(float x)
/* find indices of the region just under x (ireg_lo),
                              around x (ireg_cur) and
                              just above x (ireg_hi)
*/
{ extern region reg[];	// array of regions (increasing x's!)
   extern int nreg;	// ireg_hi of regions
   extern int ireg_lo;	// index of nearest region under x
   extern int ireg_cur;	// index if region where x is in
   extern int ireg_hi;	// index of nearest region above x

   int ireg,i;
   i=xtoi(x);
   ireg_lo=ireg_cur=ireg_hi=-1;	// stands for not found
   for (ireg=0;ireg<nreg;ireg++)
      if (reg[ireg].ihi<i)
         ireg_lo=ireg;
      else {
         if (reg[ireg].ilo<i) {
            ireg_cur=ireg;
            if (ireg+1<nreg)
               ireg_hi=ireg+1;
         } else
            ireg_hi=ireg;
         break;
      }
}
// $Id$
