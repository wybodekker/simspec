#include "SimSpec.h"
int nearest_peak(float x)	// find number of the peak nearest to x
{
   extern	int	npk;
   extern	peak	pk[];
   int i,ipk;
   i=xtoi(x);
   for (ipk=0;ipk<npk;ipk++)
      if (pk[ipk].i>i) {
         if (!ipk)
            return 0;
         return i-pk[ipk-1].i<pk[ipk].i-i ? ipk-1 : ipk;
      }
   return npk;
}

// $Id$
