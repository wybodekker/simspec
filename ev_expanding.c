#include "SimSpec.h"
#include "color.h"
void ev_expanding(float xpointer, float ypointer, int key) {
   extern int	mode;
   extern int	expanded;
   extern float	xmax_cur;
   extern float	xmin_cur;
   extern float	ymax_cur;
   extern float	ymin_cur;
   extern float xmax_sav;
   extern float xmin_sav;
   extern float ymax_sav;
   extern float ymin_sav;
   extern float	roundexp;
   extern	int	colordraw;

   switch(key) {
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plrect(xmin_cur,ymin_cur,xmax_cur,ymax_cur);	// replot previous rect, erasing it
         xmax_cur=xpointer;
         ymax_cur=ypointer;
         plrect(xmin_cur,ymin_cur,xmax_cur,ymax_cur);	// plot new rect
         break;
      case MouseLeftUp:
         if (xtoi(xmax_cur)-xtoi(xmin_cur)<1) {
            expand(xmin_sav,ymin_sav,xmax_sav,ymax_sav);
         } else
            expand(roundexp!=0 ? ROUND(xmin_cur/roundexp)*roundexp-roundexp*.001 : xmin_cur,ymin_cur,
                   roundexp!=0 ? ROUND(xmax_cur/roundexp)*roundexp+roundexp*.001 : xmax_cur,ymax_cur);
         mode=NONE;
         expanded=TRUE;
         plset(PLOTMODE,GXcopy);
         color(Normal_color);
         pldraw();
         break;
      default:
         bell(key);
   }
}
// $Id$
