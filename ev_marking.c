#include "SimSpec.h"
int cmp_marker (label *a,label*b) {
   extern float xmin_sav,xmax_sav;
   return (a->x > b->x ? -1 : 1)*(xmin_sav>xmax_sav ? 1 : -1);
}

void ev_marking(float xpointer, float ypointer, int key) {
   extern	int	unsaved;
   extern	label	marker[];
   extern	char    numstring[100];		// numberstring as entered sofar
   static 	int 	current_marker;		// the marker we are moving
   extern 	int     numpos;			// next available pos in numstring
   static 	int     left_down=FALSE;	// left button is up
   extern	int	mode;
   extern	int	nmark;
   float 	d,dmin,x1,y1,h;
   int		i,j=0;

   switch(key) {
      case MouseLeftDown:
         left_down=TRUE;
         unsaved=TRUE;
         if (numpos) {				// if new marker was entered
            if (nmark>=MAXNMARK) {
               plmess("too many marker");
               return;
            }
            current_marker=nmark++;		// make it the current one
            strncpy(marker[current_marker].label,numstring,MAX_LABEL_LEN);	// get it
            *numstring=numpos=0;		// clear the source string
            plmess("Drag marker to position");
            marker[current_marker].x=xtoi(xpointer);	// move it to new position
            marker[current_marker].y=ypointer;
            plot_marker(current_marker);	// and plot it at the pointer
         } else	 {	// find nearest marker
            if (!nmark)
               return;	// do nothing if no markers
            x1=plget(XU2M);
            y1=plget(YU2M);
            h=4*plget(HEIGHT);
            for (dmin=MAXFLOAT,i=0;i<nmark;i++) {
               if ((d=hypot((itox(marker[i].x)-xpointer)*x1,
                            (marker[i].y-ypointer)*y1+h))<dmin) {	// h=balloon's rope
                  dmin=d;
                  j=i;
               }
            }
            current_marker=j;			// and make it current
            plot_marker(current_marker);	// clear it at old position
            marker[current_marker].x=xtoi(xpointer);	// move it to new position
            marker[current_marker].y=ypointer;
            plot_marker(current_marker);
         }
         break;
      case MouseDrag:
         if (!pointer_in_range(xpointer,ypointer))
            return;
         if (!left_down || !nmark)
            break;
         plot_marker(current_marker);			// clear marker
         marker[current_marker].x=xtoi(xpointer);	// move it to new position
         marker[current_marker].y=ypointer;
         plot_marker(current_marker);			// and replot it
         plmess("x=%g y=%g",xpointer,ypointer);
         break;
      case MouseLeftUp:
         left_down=FALSE;
         plmess("Enter new marker or move old one");
         break;
      case Escape:
         mode=NONE;
         plset(PLOTMODE,GXcopy);
         plmess("");
         qsort(marker,nmark,sizeof(marker[0]),cmp_marker);
         break;
      case Delete:
         if (numpos) {
            numstring[--numpos]=0;
            plmess("Current string: %s",numstring);
         }
         return;
      default:
         if (key>126 || key<32)
            return;			// isprint does not work at >255
         numstring[numpos++]=key;
         numstring[numpos]=0;
         plmess("Current string: %s",numstring);
   }
}

// $Id$
