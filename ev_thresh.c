#include "SimSpec.h"
void ev_thresh(float xpointer, float ypointer, int key) {
   extern	int	mode;
   extern	float	peak_level;
   extern	float	xmin_cur;
   extern	float	xmax_cur;
   static	float 	yold=0;
   switch(key) {
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plrect(xmin_cur,-yold,xmax_cur,yold);	// erase last rect
         plrect(xmin_cur,-ypointer,xmax_cur,ypointer);
         yold=ypointer;
         break;
      case MouseLeftUp:
         peak_level=fabs(ypointer);
         mode=NONE;
         pldraw();
         plmess("Threshold: %g",peak_level);
         yold=0;
         break;
      default:
         bell(key);
   }
}
// $Id$
