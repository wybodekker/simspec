#include "SimSpec.h"
void expand(float xmi,float ymi,float xma,float yma) {
   extern	float	xmin_cur;
   extern	float	xmax_cur;
   extern	float	ymin_cur;
   extern	float	ymax_cur;
   extern	int	imax_cur;
   extern	int	imin_cur;
   extern	int	np;
   extern	int	rescaled;

   check_phase();
   imin_cur=MAX(1,xtoi((xmin_cur=xmi)));
   imax_cur=MIN(np,xtoi((xmax_cur=xma)));
   ymax_cur=yma;
   ymin_cur=ymi;

   if (imax_cur>=np) {
      imin_cur-=imax_cur-np;
      imax_cur=np;
      if (imin_cur<0)
         imin_cur=0;
   }
   if (imin_cur<0) {
      imax_cur-=imin_cur;
      imin_cur=0;
      if (imax_cur>np)
         imax_cur=np;
   }
   xmin_cur=itox(imin_cur);
   xmax_cur=itox(imax_cur);
   rescaled=TRUE;	// rerun peak_mark
}
// $Id$
