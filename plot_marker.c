#include "SimSpec.h"
#include "color.h"
#include <string.h>
void plot_marker(int n)	// plot the n-th marker
{
   extern float char_height,ymin_ax,ymax_cur;
   extern int *iy;
   extern label marker[];

   float x=itox(marker[n].x),y=marker[n].y,w;
   int sig=marker[n].y>0?1:-1;
   y*=iy[marker[n].x];

   if (!strncmp("bar",marker[n].label,3)) {
      w=y/2;
      plset(RECTFILL,TRUE);
      plset(RECTSTROKE,FALSE);
      plfcolor(Bar_color);
      plrect(x-w,ymin_ax,x+w,ymax_cur);
      plset(RECTFILL,FALSE);
      plset(RECTSTROKE,TRUE);
   } else {
      plu(x,y);
      plotrm(0,sig*2*char_height,UP);
      plframe(-1,0);
      plformat(0,0,marker[n].label);
      plframe(char_height/4,1);
   }
}
// $Id$
