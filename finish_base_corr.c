#include "SimSpec.h"
void finish_base_corr(void) {
   extern	int	nbcor;
   extern	int	np;
   extern	float	xp,yp;
   extern	float	*y;
   extern	base_point	bcor[];
   float d,y1,y2;
   int i,j,i1,i2;

   plhairs(xp,yp,FALSE,TRUE);
   if (nbcor==1)
      nbcor=0;	// if no points were clicked, this clears the correction
   else {
      bcor[nbcor].i=np;
      bcor[nbcor++].y=chop_mean(np);
      for (j=1;j<nbcor;j++) {
         y1=bcor[j-1].y;
         y2=bcor[j].y;
         i1=bcor[j-1].i;
         i2=bcor[j].i;
         for (d=(y2-y1)/(i2-i1),i=i1;i<i2;i++)
            y[i]-=y1+(i-i1)*d;
      }
   }
   extrema();
   find_peaks(); // peaks may shift a little and their top positions change
   pldraw();
}
// $Id$
