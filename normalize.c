#include "SimSpec.h"
#include <math.h>
void normalize()	// calculate factor converting area to ireg_right of H's
{
   extern	float	farea;
   extern	float	hcount;
   extern	int	nreg;
   extern	region	reg[];
   extern	int 	spectype;
   int i;
   if (!nreg)
      return;	// ignore if no regions defined
   for (i=0,farea=0.;i<nreg;i++)
      farea+=fabs(reg[i].area);
   if (spectype==CE) {
      hcount=farea;
      farea=1;
   } else
      farea=hcount/farea;
}

// $Id$
