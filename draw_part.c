#include "SimSpec.h"
#include "color.h"
void draw_part(float xmin,float xmax,float xlen,float offset) {
   extern float *y,farea,peak_level,yl,xmin_cur,xmax_cur,
      ymin_cur,ymax_cur, ymin_ax, char_height,irrad,irrad_db;
   extern int   colordraw,area_dec,area_full,hatch,
      mark_flag,win_flag,nmark,nreg,region_flag,spectype,nwin;
   extern	region	reg[];
   extern	xwindow	xwin[];
   extern	label	marker[];
   int i,j,i1,i2,imin,imax,driver=(int)plget(PLOTTER);
   float xlo,xhi,xcen;

   if (fabs(xlen)<.1)
      return;
   imin=xtoi(xmin);
   imax=xtoi(xmax);
   plmvorgm(offset,0);
   color(Normal_color);
   plaxes(xmin, //-(xmax-xmin)/1000,
          ymin_ax,
          xmax, //+(xmax-xmin)/1000,
          ymax_cur,
          xlen,-yl,"","","");
   plclip(xmin,ymin_ax,xmax,ymax_cur);

   // plot windows
   ///// plotting of the rectangles temporarily switched off for PS
   ///// but why? set it back
   // soms wil je wel identificeren via windows maar niet al die rechthoeken
   // zichtbaar maken. XRF bijvoorbeeld. Daar moet dus een schakelaar voor komen

   if (win_flag) {
      plcolor(Background_color);	// forces separation of joined windows
      ////if (driver==X)
      if (spectype != XRF)
         plset(RECTFILL,TRUE);
      for (i=1;i<nwin;i++) {
         if (xwin[i].xhi<xmin)
            continue;
         if (xwin[i].xlo>xmax)
            break;
         plfcolor(Window_color); // use plfcolor, not fcolor, as we want windows
         // always in color (=maybe gray); see
         // color.h
         if (spectype != XRF)
            plrect(xwin[i].xlo,ymin_cur,xwin[i].xhi,ymax_cur);
      }
      plset(RECTFILL,FALSE);
      plcolor(Normal_color);
      plrect(xmin, ymin_ax, xmax, ymax_cur);
   }

   // plot peak detection threshold
   if (peak_level!=0 && driver==X) {
      fcolor(Threshold_color);
      color(Threshold_color);
      plset(RECTFILL,TRUE);
      plrect(xmin_cur,-peak_level,xmax_cur, peak_level);
      plset(RECTFILL,FALSE);
      color(Normal_color);
   }

   // plot markers

   if (mark_flag) {
      if (driver!=X)
         plset(HEIGHT,char_height*.7);
      color(Marker_color);
      for (i=0;i<nmark;i++) {
         i1=marker[i].x;
         if (between(i1,imin,imax))
            plot_marker(i);
      }
      plset(HEIGHT,char_height);
   }

   // plot regions

   if (driver!=X)
      plset(HEIGHT,char_height*.7);
   if (region_flag) {
      color(Region_color);
      plu(xmin_cur,ymin_ax);
      for (i=0;i<nreg;i++) {
         i1=reg[i].ilo;
         i2=reg[i].ihi;

         if (i1<imin||i2>imax)
            continue; // should not be needed because of clipping
         // and even though we have repaired that, it is needed because
         // somehow extreme clippings give problems in PostScript?
         // When I had that problem I did a continue in this for-loop

         // if i1<imin||i2>imax

         // So to restore the problem try to plot ALL regions of 664/h
         // while expanding 6.5 to 4.5 ppm
         xlo=reg[i].xlo;
         xhi=reg[i].xhi;
         xcen=(xlo+xhi)/2;
         plu(xlo,reg[i].ylo);
         if (area_full) {
            pld(xlo,0);
            pld(xhi,0);
         }
         pld(xhi,reg[i].yhi);
         plu(xcen,ymin_ax);

         plformat(0,1,"%.*f",
                   area_dec,
		   area_full?reg[i].area*farea:reg[i].acor*farea
	 );

         // corrected areas are calculated relative to the total area;
         // thus after setting the display to show corrected areas the
         // sum of the displayed areas is'nt hcount anymore; it
         // should'nt be either, because we normally only want to see
         // the corrected area of small peaks on the sides of larger
         // ones

         if (hatch) { // hatch regions
            for (j=reg[i].ilo; j<reg[i].ihi; j++) {
               plu(itox(j),0);
               pld(itox(j),y[j]);
            }
         } else { // plot arrows
            plu(xlo,ymin_ax);
            plotrm(0,plget(HEIGHT)*2,UP);
            plarrow(xhi-xlo,0,.5,20,45,1,0,1,0,"");
         }
      }
      color(Normal_color);
   }

   draw_sub(xmin,xmax,xlen);

   if (irrad) {	// plot irradiation position
      color(Marker_color);
      plu(irrad,y[xtoi(irrad)]);
      plotrm(0,20,UP);
      plformat(0,1,"%g",irrad_db);
      plarrow(0,-10/plget(YU2M),5,20,30,0,0,1,0,"");
      color(Normal_color);
   }
   plmvorgm(-offset,0);
   plunclip();
   plset(RECTFILL,FALSE);
}
// $Id$
