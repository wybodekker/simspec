#include "SimSpec.h"
#include "color.h"
void ev_bcor(float xpointer, float ypointer, int key) {
   extern	base_point	bcor[];
   extern	int	np;
   extern	int	nbcor;
   extern	int	mode;
   extern	int	colordraw;
   extern	float	*y;
   extern	int	bw;
   extern	int	verbose;
   extern	float	xmin_cur,ymin_cur,xmax_cur,ymax_cur;
   int i,i1,i2;
   float d;
   switch(key) {
      case MouseLeftDown:
         plhairs(xpointer,ypointer,FALSE,TRUE);
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plhairs(xpointer,ypointer,FALSE,TRUE);
         break;
      case MouseLeftUp:
         plhairs(xpointer,ypointer,FALSE,FALSE);
         i2=bcor[nbcor].i=xtoi(xpointer);
         i1=bcor[nbcor-1].i;
         if (i2<=i1)
            break;	// correction points must increase
         if (i2>=np)
            break;	// and be in range
         for (bcor[nbcor].y=0,i=i2-bw; i<=i2+bw;i++) {
            if (verbose)
               fprintf(stderr,"%g\t",y[i]);
            bcor[nbcor].y+=y[i];
         }
         bcor[nbcor].y/=bw+bw+1;
         if (verbose)
            fprintf(stderr,"%g\n",bcor[nbcor].y);
         plu(itox(bcor[nbcor-1].i),bcor[nbcor-1].y);
         pld(xpointer,bcor[nbcor].y);
         plmess("drag to point %d (escape to exit)",++nbcor);
         break;
      case Delete:
         --nbcor;
         plu(itox(bcor[nbcor].i),bcor[nbcor].y);
         pld(itox(bcor[nbcor-1].i),bcor[nbcor-1].y);
         break;
      case Escape:
         finish_base_corr();
         mode=NONE;
         color(Normal_color);
         pldraw();
         break;
      case ArrowLeft:	// shift left number % of the range
         d=(xmin_cur-xmax_cur);
         expand(xmin_cur-d,ymin_cur,xmax_cur-d,ymax_cur);
         pldraw();
         break;
      default:
         bell(key);
   }
}
// $Id$
