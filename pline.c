#include "SimSpec.h"
#include <math.h>
void pline(float x1, float y1, float x2, float y2, int n, float d) {
   // plot n lines from x1,y1 to x2,y2
   // the distance betweeen the lines is d mm

   float sine,cosine,dist,xd,yd;
   int pen=DOWN;
   float width=.1;

   switch(n/10) {
      case 1:
         pen=1212;
         width=.5;
         break;	// bond is alpha (down): dash it
      case 2:
         width=1;
         break;	// bond is beta (up): draw fat
   }
   n%=10;
   if (!n)
      return;	// zero-order (no) bond
   plset(PENDIA,width);

   dist=hypot(x2-x1,y2-y1);
   if (dist<=MINDOUBLE)
      return;
   sine=(y2-y1)/dist;
   cosine=(x2-x1)/dist;
   xd=sine*d*(n-1);
   yd=cosine*d*(n-1);
   if (n!=2) {
      plotm(x1,y1,UP);
      plotm(x2,y2,n==7?1111:pen);
   }
   if (n==2||n==3) {
      plotm(x1-xd,y1+yd,UP);
      plotm(x2-xd,y2+yd,pen);
      plotm(x2+xd,y2-yd,UP);
      plotm(x1+xd,y1-yd,pen);
   }
}
// $Id$
