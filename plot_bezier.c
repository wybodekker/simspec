#include "SimSpec.h"
void plot_bezier(void) {
   extern float X0,X1,X2,X3,Y0,Y1,Y2,Y3;
   extern float aX,bX,cX,aY,bY,cY;
   float t;
   int pen;

   pldot(X0,Y0,5);
   pldot(X1,Y1,5);
   pldot(X2,Y2,5);
   pldot(X3,Y3,5);
   cX=(X1-X0)*3;
   bX=(X2-X1)*3-cX;
   aX=X3-X0-cX-bX;
   cY=(Y1-Y0)*3;
   bY=(Y2-Y1)*3-cY;
   aY=Y3-Y0-cY-bY;
   for (t=0,pen=UP;t<1;t+=.02,pen=DOWN)
      plot((((aX*t+bX)*t)+cX)*t+X0,
           (((aY*t+bY)*t)+cY)*t+Y0,pen);
}
// $Id$
