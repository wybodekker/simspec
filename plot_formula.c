#include "SimSpec.h"

// plot structural and bruto formula + mol weight

// should be recoded as follows:

//  1. determine xmin, xmax and ymax for the structure
//  2. make dx the maximum of dx, plsize(lbl) and plsize(formstring)
//  3. find xpos of structure and strings as
//        xpos=char_height+dx/2+shift_stru/100*(xl-char_height*2-dx);
//        this keeps the bbox of structure+strings between
//        x=char_height and x=xl-char_height
//  4. find the initial ypos as
//        ypos=yl-char_height*2
//  5. plot the formstring there and lower ypos with char_height*2
//  6. if *lbl, then plot the lbl and lower ypos with char_height*2
//  7. center the structure on xpos: x+=xpos-(xmin+xmax)/2
//  8. make the structure's ymax =ypos: y+=ypos-ymax
//  9. plot structure, using plotm

#define BONDIS .3
void plot_formula() {
   float x1,y1,x2,y2;
   int i,j,k,plotbf=1;
   extern int nat,plot_stru,spectype;
   extern char formstring[],lbl[];
   extern float char_height;
   extern AT *atom;
   float dx,xpos,ypos;
   extern float xl,yl,shift_stru;
   float xmin,xmax,ymax;

   if (!plot_stru)
      return;

   // calculate superscript shifts
   FOR_ALL_ATOMS ATOM.dx_super=plsize(ATOM.sym)/2;

   //  1. determine xmin, xmax and ymax for the structure
   xmin=HUGE;
   xmax=ymax=-HUGE;
   FOR_ALL_ATOMS	{	// find extreme coordinates
      // visible atoms need extra space around
      // we take char_height, not half of it, because we don't reckon with
      // subscripts in the bruto formula
      dx=ATOM.visible ? char_height : 0;
      if (ATOM.x<xmin)
      xmin=ATOM.x-dx;
      if (ATOM.x>xmax)
         xmax=ATOM.x+dx;
         if (ATOM.y>ymax)
            ymax=ATOM.y+dx;
         }

         //  2. calculate width dx of the structure
         dx=MAX(xmax-xmin,plsize(formstring));
   dx=MAX(dx,plsize(lbl));

   //  3. find xpos of structure and strings as
   xpos=char_height+dx/2+shift_stru/100*(xl-char_height*2-dx);
   //        this keeps the bbox of structure+strings between
   //        x=char_height and x=xl-char_height
   // bruto formula adds two char_heights on top of bounding box:

   //  4. find the initial ypos as
   ypos=yl-char_height*2;


   //  5. plot the formstring there and lower ypos with char_height*2

   plset(OPAQUETEXT,FALSE);
   if (plotbf) {
      plum(xpos,ypos);
      plformat(0,.5,formstring);
      ypos-=char_height*2;
   }

   //  6. if *lbl, then plot the lbl and lower ypos with char_height*2

   if (*lbl) {
      plum(xpos,ypos);
      plformat(0,.5,lbl);
      ypos-=char_height*2;
   }

   //  7. center the structure on xpos: x+=xpos-(xmin+xmax)/2
   //  8. make the structure's ymax =ypos: y+=ypos-ymax

   FOR_ALL_ATOMS { ATOM.x+=xpos-(xmin+xmax)/2;
                   ATOM.y+=ypos-ymax;
                 }

   //  9. plot structure, using plotm

   plset(OPAQUETEXT,TRUE);
   FOR_ALL_ATOMS {               // plot bonds:
      x1=ATOM.x;
      y1=ATOM.y;
      plotm(x1,y1,UP);
      for (j=0;j<ATOM.ncon;j++) { // plot bonds:
      k=ATOM.con[j];
         x2=atom[k].x;
         y2=atom[k].y;
         if (k>i)		 // plot bonds only once
            pline(x1,y1,x2,y2,ATOM.order[j],BONDIS);
      }
   }
   FOR_ALL_ATOMS {               // plot atom symbol:
      x1=ATOM.x;
      y1=ATOM.y;
      plotm(x1,y1,UP);
      if (ATOM.visible) {
      plformat(0,0,"%s",ATOM.sym);
         if (! strchr("[]",*ATOM.sym)) {
            plotrm(ATOM.dx_super,char_height,UP);
            if (spectype==NMR) {
               if (plget(PLOTTER)!=X)
                  plset(HEIGHT,char_height*.67);
               plformat(0,0,"%d",i+1);
            }
         } else
            plotbf=0;
      } else {
         if (! strchr("[]",*ATOM.sym)) {
            if (spectype==NMR) {
               if (plget(PLOTTER)!=X)
                  plset(HEIGHT,char_height*.67);
               plformat(0,0,"%d",i+1);
            }
         }
      }
      plset(HEIGHT,char_height);

      if (ATOM.charge) {
      plotrm(ATOM.dx_super,char_height/2,UP);
         plset(OPAQUETEXT,FALSE);
         switch (ATOM.charge) {
            case  1:
               plformat(0.5,0.5,"+");
               break;
            case -1:
               plformat(0.5,0.5,"-");
               break;
            default:
               plformat(0.5,0.5,"%+d",ATOM.charge);
         }
         plset(OPAQUETEXT,TRUE);
      }
   }
   plset(OPAQUETEXT,FALSE);
}
// $Id$
