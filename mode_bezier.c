#include "SimSpec.h"
#include "color.h"
void mode_bezier(void) {
   extern int mode;
   extern float X0,X1,X2,X3,Y0,Y1,Y2,Y3;
   extern int np,nbcor,bezier;
   extern float	*y,noise,xmin_phy,xmax_phy;
   extern base_point	bcor[];
   extern	int	colordraw;
   float d,y1,y2;
   int i,j,i1,i2;

   // restore any current polynomial correction (PC)
   check_phase();
   for (j=1;j<nbcor;j++) {
      y1=bcor[j-1].y;
      y2=bcor[j].y;
      i1=bcor[j-1].i;
      i2=bcor[j].i;
      for (d=(y2-y1)/(i2-i1),i=i1;i<i2;i++)
         y[i]+=y1+(i-i1)*d;
   }
   nbcor=0;

   // restore any current bezier correction (BC)
   if (bezier)
      bezier_correct(1);

   y1=chop_mean(BW);
   y2=chop_mean(np-BW);
   if (y1>y2) {
      d=y1;
      y1=y2;
      y2=d;
   }
   y1-=noise*10;
   y2+=noise*10;
   expand(xmin_phy,y1,xmax_phy,y2);
   X0=xmin_phy;
   X3=xmax_phy;
   X1=X0+(X3-X0)/3;
   X2=X3-X1+X0;
   Y0=chop_mean(0);
   Y3=chop_mean(np);
   Y1=chop_mean(np/3);
   Y2=chop_mean((np*2)/3);
   pldraw();
   color(Bezier_color);
   plset(PENDIA,1);
   plot_bezier();
   mode=BEZIER;
   bezier=FALSE; 	// will be set if user actually touches the bezier-curve;
   // if he does not, previous correction will be undoneD */
   plmess("adjust baseline, then escape");
}
// $Id$
