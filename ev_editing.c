#include "SimSpec.h"
#include "color.h"
#define DR                          pldraw(); return;
void ev_editing(float xpointer, float ypointer, int key) {
   extern int np,alty,mode,spectype;
   extern float *y,start,yfac,yfacstat,av_height;
   extern char xname[],altname[];
   extern xwindow xwin[];
   extern int nwin;
   extern	int	colordraw;
   int i,iwin;
   extern peak pk[MAXPEAKS];
   extern int npk;
   extern int back;
   char com[20];
   switch(key) {
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plhairs(xpointer,ypointer,TRUE,TRUE);
         color(Normal_color);
         for (i=iwin=0;i<nwin;i++) {
            if (xwin[i].xhi<xpointer)
               continue;
            if (xwin[i].xlo>xpointer)
               break;
            iwin=i;
         }
         plmess("x=%g y=%g y(x)=%g i=%d d=%.4g %s=%g %s %s=%s avheight=%g",
                xpointer,ypointer,y[xtoi(xpointer)],xtoi(xpointer),
                xpointer-start,xname,
                xtoa(xpointer)-xtoa(start),altname,
                xwin[iwin].id,xwin[iwin].ident,
                av_height
               );
         color(Hair_color);
         break;
      case MouseMiddleUp:
         plhairs(xpointer,ypointer,FALSE,FALSE);
         color(Normal_color);
         plmess("");
         mode=NONE;
         break;
      case 'c':
         connect_nearest_regions(xpointer);
         break;
      case 'd':
         delete_current_region(xpointer);
         break;
      case 'j':
         join_nearest_regions(xpointer);
         break;
      case 'k': 		// kill nearest peak
         for (npk--,i=nearest_peak(xpointer);i<npk; i++) {
            pk[i]=pk[i+1];
         }
         DR
      case 's':
         split_region(xpointer);
         break;
      case 't':
         printf("%g %g\n",xpointer,y[xtoi(xpointer)]);
         break;
      case '1':			// for IR: put current cursor position at 100%T
         if (spectype==IR && !alty) {
            yfacstat=yfac/ypointer;
            for (i=0;i<np;i++)
               y[i]*=yfacstat/yfac;
            yfac=yfacstat;	// will be saved in stat file
            extrema();
            pldraw();
            break;
         }
      case 'b':			// set background position
         if (spectype==GC) {
            back=xtoi(xpointer);
            plmess("subtracting: point no %d (%.2f seconds)",back,xpointer);
         }
         break;
      case ' ':			// show ms-spectrum at cursor
         if (spectype==GC) {
            sprintf(com,"dms --write %d %d",xtoi(xpointer), back ? back : xtoi(xpointer)+5);
            system(com);
         }
         break;
      default:
         bell(key);
   }
}
// $Id$
