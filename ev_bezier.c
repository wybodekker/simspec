#include "SimSpec.h"
#include "color.h"
void ev_bezier(float xpointer,float ypointer,int key) {
   extern int mode,bezier;
   extern float ymin_cur,ymax_cur;
   extern float X1,X2,Y1,Y2;
   extern	int	colordraw;
   float t;

   switch(key) {
      case MouseLeftDown:
         bezier=TRUE;	// set bezier only if user touches the curve
      case MouseDrag:
         plot_bezier();	// erase last bezier curve
         if (hypot(X1-xpointer,Y1-ypointer)<hypot(X2-xpointer,Y2-ypointer)) {
            X1=xpointer;
            Y1=ypointer;
         } else {
            X2=xpointer;
            Y2=ypointer;
         }
         plot_bezier();	// plot the new bezier curve
         return;
      case ArrowUp:
         plot_bezier();
         ymin_cur/=2;
         ymax_cur/=2;
         pldraw();
         plot_bezier();
         break;
      case ArrowDown:
         plot_bezier();
         ymin_cur*=2;
         ymax_cur*=2;
         pldraw();
         plot_bezier();
         break;
      case Escape:
         mode=NONE;
         plset(PENDIA,.1);
         color(Normal_color);
         if (bezier) {
            bezier_correct(-1);
            extrema();
            find_peaks();
            t=(ymin_cur+ymax_cur)/2;
            ymin_cur-=t;
            ymax_cur-=t;	// put zero in the middle
         }
         plset(PLOTMODE,GXcopy);
         pldraw();
         break;
   }
}
// $Id$
