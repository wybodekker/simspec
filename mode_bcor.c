#include "SimSpec.h"
void mode_bcor(void) {
   extern int mode;
   extern int	nbcor;
   extern float	*y;
   extern base_point	bcor[];
   float d,y1,y2;
   int i,j,i1,i2;

   check_phase();
   for (j=1;j<nbcor;j++) {	// restore any current baseline correction
      y1=bcor[j-1].y;
      y2=bcor[j].y;
      i1=bcor[j-1].i;
      i2=bcor[j].i;
      for (d=(y2-y1)/(i2-i1),i=i1;i<i2;i++)
         y[i]+=y1+(i-i1)*d;
   }
   nbcor=0;
   pldraw();
   nbcor=1;
   bcor[0].i=0;
   bcor[0].y=chop_mean(0);
   mode=BCOR;
   plmess("drag to correction position 1");
}
// $Id$
