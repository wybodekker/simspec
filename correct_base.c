#include "SimSpec.h"
void correct_base(void) {
   extern 	int	nbcor;
   extern	base_point	bcor[];
   extern	float	*y;

   int i,j,i1,i2;
   float y1,y2,d;

   for (j=1;j<nbcor;j++) {
      y1=bcor[j-1].y;
      y2=bcor[j].y;
      i1=bcor[j-1].i;
      i2=bcor[j].i;
      for (d=(y2-y1)/(i2-i1),i=i1;i<i2;i++)
         y[i]-=y1+(i-i1)*d;
   }
}
// $Id$
