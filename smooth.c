#include "SimSpec.h"
void smooth(void) {
   int i;
   extern int np,sm_range,nbcor,interactive,bezier;
   extern float *y,*rorg,number;
   sm_range=(int)number;
   if (sm_range)
      if (sm_range<5 || !(sm_range%2)) {
         plmess("Smoothing range must be odd and >=5");
         return;
      }
   for (i=0;i<np;i++)
      y[i]=rorg[i];
   if (nbcor)
      correct_base();
   if (bezier)
      bezier_correct(-1);
   if (sm_range)
      plsmooth(y,np,sm_range);
   if (interactive)
      find_peaks();
   clear_number();
   pldraw();
}
// $Id$
