#include <values.h>
void extrema()	// determine extrema
{
   extern	float	*y;
   extern	float	ymax_sav;
   extern	float	ymin_sav;
   extern	float	ymax_phy;
   extern	float	ymin_phy;
   extern	int	np;
   int i;
   float pp;
   for (ymin_phy=MAXFLOAT,ymax_phy=-MAXFLOAT,i=0;i<np;i++) {
      pp=y[i];
      if (pp<ymin_phy)
         ymin_phy=pp;
      if (pp>ymax_phy)
         ymax_phy=pp;
   }
   ymin_sav=ymin_phy;
   ymax_sav=ymax_phy;
}
// $Id$
