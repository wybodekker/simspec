#include "SimSpec.h"
#include "color.h"
void ev_integrate(float xpointer, float ypointer, int key) {
   extern	int	nreg;
   extern	int	mode;
   extern	region	reg[];
   extern	region	temp;
   extern        float  ymin_cur;
   extern        float  ymax_cur;
   extern	int	colordraw;

   static float xstart,xold;
   static int i;
   switch(key) {
      case MouseLeftDown:
         fcolor(Hair_color);
         plset(RECTFILL,TRUE);
         plset(PLOTMODE,GXxor);
         temp.ilo=xtoi((xstart=xold=xpointer));
         plrect(xstart,ymin_cur,xpointer,ymax_cur);
         plmess("drag right");
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plrect(xstart,ymin_cur,xold,ymax_cur);	// replot to erase
         temp.ihi=xtoi((xold=xpointer));
         plrect(xstart,ymin_cur,xpointer,ymax_cur);
         break;
      case MouseLeftUp:
         if (temp.ihi<=temp.ilo)
            break;		// dragging must be left to right and >0
         for (i=0;i<nreg;i++) {	// make region limits equal if almost equal
            if (abs(temp.ihi-reg[i].ihi)<10)
               temp.ihi=reg[i].ihi;
            if (abs(temp.ilo-reg[i].ilo)<10)
               temp.ilo=reg[i].ilo;
         }
         update_region(&temp);
         reg[nreg++]=temp;
         plset(PLOTMODE,GXcopy);
         plset(RECTFILL,FALSE);
         break;
      case Escape:
         mode=NONE;
         qsort(reg,nreg,sizeof(reg[0]),cmp_region);
         normalize();
         pldraw();
         break;
      default:
         bell(key);
   }
}

// $Id$
