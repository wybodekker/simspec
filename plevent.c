#include "SimSpec.h"
#include "color.h"
#define ZR  number=numpos=noundo=0;              return;
#define ZDR number=numpos=noundo=0; pldraw(); return;
#define DR                          pldraw(); return;
void plevent(float xpointer,float ypointer,int key) {
   extern        float  base_space;
   extern        float  hcount;
   extern        float  shift_stru;
   extern        float  noise;
   extern        float  roundexp;
   extern        float  start;
   extern        float  xmax_cur;
   extern        float  xmin_cur;
   extern        float  ymax_cur;
   extern        float  ymin_cur;
   extern        float  xmax_old;
   extern        float  xmin_old;
   extern        float  ymax_old;
   extern        float  ymin_old;
   extern        float  disfac;
   extern        float  char_size;
   extern        int     bw;
   extern        int     imax_cur;
   extern        int     alt;
   extern	int	colordraw;
   extern        int     imin_cur;
   extern        int     mode;
   extern        float  noise_factor;
   extern        int     area_dec;
   extern        int     plot_both;
   extern        int     rescaled;
   extern        int     noundo;
   extern        int     verbose;
   extern int numpos;		// next available pos in numstring
   extern char numstring[100];	// numberstring as entered sofar
   extern float number;		// number as entered sofar
   static float lrfac=100;	// left/right shift in percent
   static float zfac=100;	// zoom factor in percent
   static float udfac=10;	// up/down factor for intensity
   float d;

   if (!plget(EVENT_BUTTON))
      if (key<0)
         return;

   switch(mode) {
      case MARKING:
         ev_marking(xpointer,ypointer,key);
         return;
      case THRESH:
         ev_thresh(xpointer,ypointer,key);
         return;
      case BCOR:
         ev_bcor(xpointer,ypointer,key);
         return;
      case AREA:
         ev_area(xpointer,ypointer,key);
         return;
      case INTEGRATE:
         ev_integrate(xpointer,ypointer,key);
         return;
      case EXPANDING:
         ev_expanding(xpointer,ypointer,key);
         return;
      case EDITING:
         ev_editing(xpointer,ypointer,key);
         return;
      case DISTANCE:
         ev_distance(xpointer,ypointer,key);
         return;
      case BEZIER:
         ev_bezier(xpointer,ypointer,key);
         return;
      case REFERENCE:
         ev_reference(xpointer,ypointer,key);
         return;
   }

   switch(key) {
      case F5:
         rephase(0,imin_cur,imax_cur,number,1);
         ZDR
      case F7:
         rephase(1,imin_cur,imax_cur,number,1);
         ZDR
      case F6:
         rephase(0,imin_cur,imax_cur,number,-1);
         ZDR
      case F8:
         rephase(1,imin_cur,imax_cur,number,-1);
         ZDR

      case '0':
      case '1':
      case '2':
      case '3':
      case '4':
      case '5':
      case '6':
      case '7':
      case '8':
      case '9':
      case '-':
      case '.':
         numstring[numpos++]=key;
         numstring[numpos]=0;
         sscanf(numstring,"%g",&number);
         plmess("current number: %g",number);
         return;
      case Delete:
         if (numpos) {
            numstring[--numpos]=0;
            plmess("current number: %s",numstring);
            sscanf(numstring,"%g",&number);
            noundo=TRUE;	// prevent expansion undo if string eaten
         } else
            undo_expansion();
         return;
      case 'A':			// toggle display in alternate units
         alt=!alt;
         ZDR
      case 'a':
         mode_area();
         break;
      case 'B':			// baseline chop width
         bw=(int)number;
         plmess("baseline chop %d points",bw);
         ZR
      case 'b':			// baseline space in mm
         base_space=number;
         expand(xmin_cur,ymin_cur,xmax_cur,ymax_cur);
         ZDR
      case 'c':
         mode_bezier();
         plset(PLOTMODE,GXxor);
         break;			// start bezier correction
      case 'C':
         mode_bcor();
         color(Hair_color);
         break;
      case 'd':
         mode_distance();
         break;
      case 'D':
         area_dec=(int)number;
         ZDR
      case 'e':			// toggle negative peak marking
         plot_both=!plot_both;
         find_peaks();
         pldraw();
         break;
      case 'f':
         smooth((int)number);
         break;
      case 'F':			// set percent horizontal shift of structure
         shift_stru=number;
         ZDR
      case 'h':
         char_size=number;
         plset(HEIGHT,number);
         ZDR
      case 'H':			// set ireg_right of hydrogens
         hcount=number;
         normalize();
         pldraw();
         plmess("Total area %g",hcount);
         ZR
      case 'I':
         mode_integrate();
         return;
      case 'l':
         list();
         break;
      case 'L':
         plset(YLOG,TRUE);
         break;
      case 'm':
         mode_marking();
         return;
      case 'n':			// set noisefactor to number
         noise_factor=number==0?10:number;	// (default: 10)
         if (verbose) {
            fprintf(stderr,"%gn ",noise_factor);
            fflush(stderr);
         }
         find_peaks();
         ZDR
      case 'P':
         plot_to_printer();
         ZR
      case 'p':
         plot_to_file();
         ZR
      case 'q':
         quit();
         break;			// break because quit does not necessarily quit!
      case 'R':			// find regions
         disfac=number==0?5:number;	// set region discriminator
         plmess("finding regions...");
         printf("noise=%g disfac=%g noise_factor=%g chop=%d\n",noise,disfac,noise_factor,bw);
         find_regions();
         ZDR
      case 'r':			// set expansion rounding position
         roundexp=xmin_cur<xmax_cur?number:-number;	// round expansions to number units
         plmess("Rounding to %g xunits",fabs(roundexp));
         ZR
      case 'S':		// save regions/expansion/#H's/noise_factor/disfac/baseline
         save_status();
         return;
      case 's':
         save_expansion();
         return;
      case 't':
         mode_thresh();
         return;
      case 'u':
         unsave_expansion();
         return;
      case 'Y':			// toggle alternat y-units
         toggle_yunits();
         DR
      case 'z':			// zoom in
         if (number>0)
            zfac=number;
         d=(xmax_cur-xmin_cur)*zfac/100/2;
         expand(xmin_cur-d,ymin_cur,xmax_cur+d,ymax_cur);
         ZDR
      case MouseLeftDown:
         plset(PLOTMODE,GXxor);
         plmess("expanding");
         xmin_old=xmin_cur;	// save for undo
         xmax_old=xmax_cur;
         ymin_old=ymin_cur;
         ymax_old=ymax_cur;
         mode=EXPANDING;

         // xmin_cur=xtoi(xpointer)>=0?xpointer:xmin_phy;
         xmin_cur=xpointer;

         imin_cur=xtoi(xmin_cur);

         // ymin_cur=ypointer>ymin_phy?ypointer:ymin_phy;
         ymin_cur=ypointer;

         xmax_cur=xmin_cur;
         ymax_cur=ymin_cur;
         imax_cur=xtoi(xmax_cur);
         color(Hair_color);
         return;
      case MouseMiddleDown:
         start=xpointer;
         color(Hair_color);
         plhairs(xpointer,ypointer,TRUE,TRUE);
         mode=EDITING;
         return;
      case ArrowUp:	// increase vertical scale
         if (number!=0)
            udfac=number;
         ymax_cur/=1+udfac/100;
         ymin_cur/=1+udfac/100;
         rescaled=TRUE;
         ZDR
      case ArrowDown:	// decrease vertical scale
         if (number!=0)
            udfac=number;
         ymax_cur*=1+udfac/100;
         ymin_cur*=1+udfac/100;
         rescaled=TRUE;
         ZDR
      case ArrowLeft:	// shift left number % of the range
         if (number>0)
            lrfac=number;
         d=(xmin_cur-xmax_cur)*lrfac/100;
         expand(xmin_cur-d,ymin_cur,xmax_cur-d,ymax_cur);
         ZDR
      case ArrowRight:	// right left number % of the range
         if (number>0)
            lrfac=number;
         d=(xmin_cur-xmax_cur)*lrfac/100;
         expand(xmin_cur+d,ymin_cur,xmax_cur+d,ymax_cur);
         ZDR
      default:
         bell(key);
   }
}
// $Id$
