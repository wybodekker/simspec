#include "SimSpec.h"
#include "color.h"
void draw_part(float xmin,float xmax,float xlen,float offset) {
   extern float *x,*y,farea,peak_level,yl,xmin_cur,xmax_cur,
      ymin_cur,ymax_cur, ymin_ax, char_height;
   extern int   colordraw,area_dec,area_full,alt,dotted_flag,sticked,hatch,
      mark_flag,win_flag,nmark,npk,nreg,peak_direction,
      long_flag,region_flag,rescaled,spectype,top_flag,nwin,prec,prec_alt;
   extern	peak	pk[];
   extern	region	reg[];
   extern	xwindow	xwin[];
   extern	label	marker[];
   extern	float	irrad,irrad_db,av_height;
   extern int nmult,mult[],multpos[];

   void (*pl)(float x, float y);


   int imult=0;	 	 // point to the first multiplier
   int f=1;		 // start with a multiplier = 1
   int n=multpos[imult]; // datapoint for next multiplier change
   int i,j,i1,i2,itop=0,ipktop=0,imin,imax,sign,iwin;
   int driver=(int)plget(PLOTTER);
   float y1,xx,yy,dx,dy,dwx,dwy,xlo,xhi,xcen,xtop,ytop;
   char lbl[255]="";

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
         if (i1>imin && i1<imax)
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
            continue; /* should not be needed because of clipping*/
         /* and even though we have repaired that, it is needed because
            somehow extreme clippings give problems in PostScript?
            When I had that problem I did a continue in this for-loop

            if i1<imin||i2>imax 

            So to restore the problem try to plot ALL regions of 664/h
            while expanding 6.5 to 4.5 ppm */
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

         plformat(0,1,"%.*g",
                  area_dec,area_full?reg[i].area*farea:reg[i].acor*farea);

         /* corrected areas are calculated relative to the total area;
            thus after setting the display to show corrected areas the
            sum of the displayed areas is'nt hcount anymore; it
            should'nt be either, because we normally only want to see
            the corrected area of small peaks on the sides of larger
            ones */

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


   // mark peaktops

   plunclip();

   color(Peaktop_color);

   /* for peak_mark, we need the width of the topmarker in datapoints
      and the height in user units. 
      For X we will plot topmarkers horizontally, for PS vertically.
      We also simplify by putting the number of digits of all topmarkers to 4.
      In X: width=plsize("9999") millimeters
            total width is xlen millimeters
     there are imax-imin datapoints in xlen, thus (imax-imin)/xlen points/mm
     Therefore:
       idel=plsize("9999")*(imax-imin)/xlen datapoints.
       ydel=char_height/plget(YU2M) user units (of course)
      In PS: width=char_height millimeters, so here
               idel=char_height*(imax-imin)/xlen datapoints.
      the height is plsize("9999") millimeters, so 
        ydel=plsize("9999")/plget(YU2M) user units
    
   */
   dx=plsize("9999");
   if (rescaled) {
      find_peaks();
      peak_mark(pk,npk, (int)((driver==X  ? dx : char_height)*(imax-imin)/xlen),
                (driver==PS ? dx : char_height)/plget(YU2M)
               );
   }
   rescaled=FALSE;
   for (av_height=i1=i=0;i<npk;i++) {	// for each peak
      itop=pk[i].i;
      for (f=1,j=0;j<nmult;j++)
         if (itop>multpos[j])
            f=mult[j];
      xtop=pk[i].x;
      ytop=pk[i].y*f;
      sign=pk[i].sign*peak_direction;
      iwin=pk[i].iwin;
      if (itop<imin || ytop*pk[i].sign<peak_level)
         continue;
      if (itop>imax)
         break;
      plu(xtop,MIN(ytop,ymax_cur));

      // find length of labels if plotted vertically:
      *lbl='\0';
      if (top_flag && pk[i].f)
         sprintf(lbl,"%.*f ",alt?prec_alt:prec,alt?xtoa(xtop):xtop);
      if (win_flag)
         if (iwin>=0)
            strcat(lbl,long_flag ? xwin[iwin].ident : xwin[iwin].id);

      // in X, or if the topmarker goes over ymax_cur, label horizontally
      if (driver==PS && ytop+plsize(lbl)/plget(YU2M)<ymax_cur) {
         plset(ANGLE,90);
         dx=.5;
         dwx=.5; // this writes over the peak marker.. should be corrected!!
         dy=dwy=0;
      } else {
         plset(ANGLE,0);
         dx=dwx=0;
         dy=.5;
         dwy=.5+top_flag*1.5;
      }

      if (top_flag && pk[i].f) {// peaks are marked and this one is flagged
         color(Peaktop_color);
         plformat(dx*sign,
                  dy*sign,
                  "%.*f",
                  alt?prec_alt:prec,
                  alt?xtoa(xtop):xtop);
         av_height+=ytop;	// for reporting av height in ev_editing
         i1++;
      }
      if (win_flag)
         if (iwin>=0) {		// id's are plotted even on unflagged peaks
            color(Id_color);
            if (driver==PS && top_flag)
               pltext("           ");
            plformat(dwx*sign,dwy*sign,long_flag ? xwin[iwin].ident : xwin[iwin].id);
         }
   }
   av_height/=i1;
   plset(ANGLE,0);
   if (driver!=X)
      plset(HEIGHT,char_height);

   // plot spectrum

   plclip(xmin,ymin_cur-(ymin_cur-ymin_ax)/10,xmax,ymax_cur);
   // ^^^^^^^^^^^^^^^^^^^^^^^
   // allow 10% overshoot to prevent clipping of
   // baseline points that are (almost) 0D */
   for (i=0;i<npk;i++)
      if (pk[i].i>=imin) {
         itop=pk[i].i;
         ipktop=i;	// first peak in the plot range
         break;
      }

   color(Normal_color);
   pldot(xmin_cur,ymin_cur,.1); // move here to have ref. point for future use
   //  in over-plotting several spectra by editing
   // plotfiles
   plpscomt("start-of-trace");

   plu(x[imin],y[imin]);
   pl=pld;
   for (f=1,i=imin;i<imax;i++) {
      xx=x[i];
      yy=y[i]*f;
      if (i==n) {
         color(Id_color);
         plu(xx,ymin_cur);
         plotrm(0,yl*.7,DOWN);
         sprintf(lbl,"x%d",mult[imult]);
         plarrowm(15,0,3,20,30,0,0,1,0,lbl);
         plu(xx,ymin_cur);
         color(Normal_color);
         f=mult[imult];	  	// multiplier for the following points
         n=multpos[++imult]; 	// position of the following multiplier
      }
      if (i==itop) {		// if near a top, plot to its maximum
         y1=pk[ipktop++].y*f;
         if (dotted_flag) {
            pldot(xx,y1,1);
         } else {
            if (sticked)
               plu(xx,0);
            if (y1<ymax_cur)
               pl=pld;
            pl(xx,y1);
            if (y1>ymax_cur)
               pl=plu;
         }
         itop=ipktop>=npk?imax:pk[ipktop].i;
         while(itop<=i)
            itop++;
      } else {
         if (dotted_flag) {
            pldot(xx,yy,1);
         } else {
            if (sticked)
               plu(xx,0);
            if (yy<ymax_cur)
               pl=pld;
            pl(xx,yy);
            if (yy>ymax_cur)
               pl=plu;
         }
      }
   }
   plu(xmin_cur,ymin_cur);
   pldot(xmin_cur,ymin_cur,.1);	// force back to start for same reason
   plset(PENDIA,.1);
   plpscomt("end-of-trace");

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
