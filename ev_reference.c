#include "SimSpec.h"
#include "color.h"
void ev_reference(float xpointer, float ypointer, int key) {
   extern	int	mode;
   extern	int	nref;
   extern	int	np;
   extern        float  ymin_cur,ymax_cur;
   extern        float  xmin_sav,xmax_sav;
   extern        float  xmin_phy,xmax_phy;
   extern float number;			// number as entered sofar
   extern float yref[MAXREF];           // this will be the target x-value for that point
   extern        int     noundo;
   extern int numpos;			// next available pos in numstring
   extern char numstring[100];		// numberstring as entered sofar
   extern float *x;
   extern	int	colordraw;

   static float xstart,xold;
   int i;
   switch(key) {
      case MouseLeftDown:
         yref[nref]=number;
         number=numpos=noundo=0;
         fcolor(Hair_color);
         plset(RECTFILL,TRUE);
         plset(PLOTMODE,GXxor);
         xstart=xold=xpointer;
         plrect(xstart,ymin_cur,xpointer,ymax_cur);
         plmess("drag right");
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         plrect(xstart,ymin_cur,xold,ymax_cur);	// replot to erase
         xold=xpointer;
         plrect(xstart,ymin_cur,xpointer,ymax_cur);
         break;
      case MouseLeftUp:
         if (xtoi(xstart)==xtoi(xold))
            break;			// dragging must be left to right and >0
         setref(nref++,xstart,xpointer);
         for (i=0;i<np;i++)
            x[i]=itox(i);     		// new shifts for each datapoint
         xmin_sav=xmin_phy=itox(0);
         xmax_sav=xmax_phy=itox(np);
         plset(PLOTMODE,GXcopy);
         plset(RECTFILL,FALSE);
         pldraw();
         break;
      case Escape:
         mode=NONE;
         pldraw();
         break;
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
         }
         return;
      default:
         bell(key);
   }
}

// $Id$
