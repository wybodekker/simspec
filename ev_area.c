#include "SimSpec.h"
void ev_area(float xpointer, float ypointer, int key) {
   extern	int	mode;
   extern	region	temp;
   extern	float	ymin_cur;
   extern	float	ymax_cur;
   extern	float	farea;
   extern	float	*y;
   static float xleft,xright;
   static float xp;
   switch(key) {
      case MouseLeftDown:
         temp.ilo=xtoi((xp=xpointer));
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         temp.ihi=xtoi((xp=xpointer));
         plhairs(xp,0,FALSE,TRUE);	// plot right hair
         break;
      case MouseLeftUp:
         plrect(xleft,ymin_cur,xright,ymax_cur);	// erase last rect
         temp.ihi=xtoi(xpointer);
         update_region(&temp);

         // plot baseline for point-to-point area: the baseline is drawn
         // between the first and last point where we point at
         plu(temp.xlo,y[temp.ilo]);
         plformat(0,0,"p");
         pld(temp.xhi,y[temp.ihi]);
         plformat(0,0,"p");

         // plot baseline for corrected area: the baseline is drawn
         // between the baseline averages around the first and last
         // point where we point at
         plu(temp.xlo,temp.ylo);
         plformat(0,0,"c");
         pld(temp.xhi,temp.yhi);
         plformat(0,0,"c");

         // plot the real zero baseline
         plu(temp.xhi,0);
         pld(temp.xlo,0);

         plmess("area between %g and %g: %g (corr) %g (full) %g (p-p)\n",
                temp.xlo,temp.xhi,
                farea*temp.acor,
                farea*temp.area,
                farea*(temp.area-(temp.ihi-temp.ilo)*(y[temp.ihi]+y[temp.ilo])/2)
               );
         break;
      case Escape:
         mode=NONE;
         plset(PRINT,FALSE);
         pldraw();
         return;
      default:
         bell(key);
   }
}

// $Id$
