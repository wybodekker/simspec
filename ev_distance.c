#include "SimSpec.h"
void ev_distance(float xpointer, float ypointer, int key) {
   extern peak pk[];
   extern int mode;
   extern char xname[20];
   extern char altname[10];
   extern int prec,prec_alt;

   static float	source,source_alt;
   float current;

   switch(key) {
      case MouseLeftDown:
         source=pk[nearest_peak(xpointer)].x;	// sourcepeak position
         source_alt=xtoa(source);		// sourcepeak position in alternate units
         break;
      case MouseLeftUp:
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         current=pk[nearest_peak(xpointer)].x;
         plmess("Distance to %g ppm: %0.*f %s %0.*f %s",source,prec,current-source,xname,
                prec_alt,xtoa(current)-source_alt,altname);
         break;
      case Escape:
         plmess("");
         mode=NONE;
         pldraw();
         break;
      default:
         bell(key);
   }
}
// $Id$
