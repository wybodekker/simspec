#include "SimSpec.h"
#define BEZIERX(t) (((aX*t+bX)*t+cX)*t+X0)
#define BEZIERY(t) (((aY*t+bY)*t+cY)*t+Y0)
void bezier_correct(int fac) {
   // Apply bezier correction to current data.
   // If fac==-1 the bezier curve currently defined is subtracted
   // If fac==1 the bezier curve currently defined is added,
   // thus undoing the current correction

   extern float X0,Y0;
   extern float aX,bX,cX,aY,bY,cY;
   extern float *y;
   extern int np;
   float t,f=0,y1=0,y2;
   int i1=0,i2,i;

   for (t=0,
         i2=xtoi(BEZIERX(t)),
         y2=BEZIERY(t),
         i=0; i<np;i++) {
      if (i>=i2) {
         t+=.01;
         i1=i2;
         y1=y2;
         i2=xtoi(BEZIERX(t));
         y2=BEZIERY(t);
         f=(y2-y1)/(i2-i1);
      }
      y[i]+=fac*(y1+f*(i-i1));
   }
}
// $Id$
