#include "SimSpec.h"
#include "color.h"

void pldraw() {
   extern
      Display *P_display;
   extern	int	colordraw;
   extern float
      xl,yl,base_space,mass,rate,ymin_ax,hcount;
   extern float
      xmin_cur,xmax_cur,ymin_cur,ymax_cur,xl,yl,base_space,
      rate,ymin_ax,hcount,farea,gb,lb,peak_level,phase[],
      disfac,noise_factor;
   extern char
      rettime[],eluent[],column[],program[],dat[],datatype[],ionmode[],instrument[],solvent[],
      title[],xname[],yname[],altname[],*filename,contab[],*topleft;
   extern int
      alt,split,nbcor,bezier,rescaled,grid_flag,sm_range,region_flag,nstruct,
      structure_nr[10],spectype,y_flag,show_righttext;
   char
   parms[255]="",*p;
   int
   i,screen=plget(PLOTTER)==X;
   float
   d,h=plget(HEIGHT);

   if (region_flag)
      ymin_ax=ymax_cur-yl*(ymax_cur-ymin_cur)/(yl-base_space);
   // for axes: gives some space for regionmarkers under the baseline
   else
      // if ymin=0, we'll need some white space to lift the baseline
      ymin_ax=ymin_cur-(ymin_cur==0 ? (ymax_cur-ymin_cur)/100 : 0);

   if (screen) plpage();

   if (colordraw) {
      // fill the background
      plset(RECTFILL,TRUE);
      fcolor(Background_color);
      plrectm(0,0,xl,yl);
      plset(RECTFILL,FALSE);
   }

   // first plot the y-axis with its grid

   plset(XGRID,FALSE);
   plset(YGRID,grid_flag);
   plaxes(xmin_cur, ymin_ax,
          xmax_cur, ymax_cur,
          -xl, y_flag ? yl : -yl,
          "","","");
   if (!y_flag) {
      plum(0,yl);
      plformat(.5,.6,"%.4g %s",ymax_cur,yname);
      plum(0,0);
      plformat(.5,.6,"%.4g %s",ymin_cur,yname);
   }
   plset(YGRID,FALSE);
   fcolor(Background_color);
   plrectm(0,0,xl,yl);

   // then the, perhaps two, x-axes

   plset(XGRID,grid_flag);
   switch(spectype) {
      case IR:
         if (plget(PLOTTER)==PS)
            if (xmin_cur>2000&&xmax_cur<2000) {
               d=xl*(xmin_cur-2000)/(6000-4*xmax_cur+xmin_cur);
               draw_part(xmin_cur,2000,d,0);
               rescaled=TRUE;
               draw_part(2000,xmax_cur,xl-d,d);
               break;
            }
      default:
         draw_part(xmin_cur,xmax_cur,xl,0);
   }
   if (nstruct) {
      sprintf(parms,"Structure");
      p=parms+strlen(parms);
      for (i=0;i<nstruct;i++) {
         sprintf(p," %d",structure_nr[i]);
         p=parms+strlen(parms);
      }
      plum(1,yl);
      plformat(.5,-1,parms);
   }

   if (topleft) {
      plset(HEIGHT,h*1.3);
      plum(1,yl-1);
      plformat(.5,-.5,topleft);
      plset(HEIGHT,h);
   } else {
      // left text .......... ..........

      plum(0,-2.5*h);
      textblock("File: %s ",filename);
      if (*solvent)
         textblock("in %s ",solvent);
      if (mass)
         textblock("sample weight %g mg",mass);
      if (*rettime)
         textblock("Retention time: %s ", rettime);
      if (*title)
         textblock("\n%s ",title);
      if (*column)
         textblock("\nColumn: %s ", column);
      if (*eluent)
         textblock("\nEluent: %s ", eluent);
      if (*program)
         textblock("Program: %s ",program);
      if (split)
         textblock("Split 1:%d",split);
      textblock("",1);

      // .......... middle text ..........

      plum(xl/2,-2.5*h);
      textblock(xname);
      if (alt)
         textblock(" (Peaks marked in %s)",altname);
      if (region_flag)
         textblock("\nIntegrated area: %.3g -> %g",hcount/farea,hcount);
      if (spectype==DSC || spectype==TGA)
         textblock("\nHeating rate %g ^o^C/minute",rate);
      textblock("",0);

      // .......... .......... right text

      if (show_righttext) {
         plum(xl,-2.5*h);
         textblock("%s %s %s\n",instrument,ionmode,datatype);
         if (*dat)
            textblock("Date=%s ",dat);
         textblock("rd=%g ",disfac);
         textblock("pd=%g ",noise_factor);
         if (lb!=0)
            textblock("lb=%g ",lb);
         if (gb!=0)
            textblock("gb=%g ",gb);
         if (peak_level>0)
            textblock("pt=%g ",peak_level);
         if (phase[0]!=0)
            textblock("p0=%g ",phase[0]);
         if (phase[1]!=0)
            textblock("p1=%g ",phase[1]);
         if (sm_range)
            textblock("SM %d ",sm_range);
         if (bezier)
            textblock(" bc");
         if (nbcor)
            textblock(" pc");
         textblock("",-1);
      }
   }

   if (*(contab+5))
      plot_formula();

   if (screen==X)
      XFlush(P_display);
}

// $Id$
