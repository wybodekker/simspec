#include "SimSpec.h"
#include "color.h"
void draw_sub(float xmin,float xmax,float xlen) {
   extern float *x,*y,peak_level,yl,xmin_cur,ymin_cur,ymax_cur,char_height,ymin_ax;
   extern int   alt, colordraw, dotted_flag, long_flag, mult[], multpos[], spectype,
	nmult, npk, peak_direction, prec, prec_alt, rescaled, sticked, top_flag, win_flag;
   extern	peak	pk[];
   extern	float	av_height;
   extern	xwindow	xwin[];
   int i,j,i1,imin=xtoi(xmin),imax=xtoi(xmax);
   int imult=0;	 	 // point to the first multiplier
   int f=1;		 // start with a multiplier = 1
   int n=multpos[imult]; // datapoint for next multiplier change
   int itop=0,ipktop=0,sign,iwin;
   float y1,xx,yy,dx,dy,dwx,dwy,xtop,ytop;
   char lbl[255]="";
   void (*pl)(float x, float y);
   int driver=(int)plget(PLOTTER);

   // mark peaktops

   plunclip();

   color(Peaktop_color);

   // for peak_mark, we need the width of the topmarker in datapoints
   // and the height in user units.
   // For X we will plot topmarkers horizontally, for PS vertically.
   // We also simplify by putting the number of digits of all topmarkers to 4.
   // In X: width=plsize("9999") millimeters
   //       total width is xlen millimeters
   //there are imax-imin datapoints in xlen, thus (imax-imin)/xlen points/mm
   //Therefore:
   //  idel=plsize("9999")*(imax-imin)/xlen datapoints.
   //  ydel=char_height/plget(YU2M) user units (of course)
   // In PS: width=char_height millimeters, so here
   //          idel=char_height*(imax-imin)/xlen datapoints.
   // the height is plsize("9999") millimeters, so
   //   ydel=plsize("9999")/plget(YU2M) user units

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
      if (driver!=X && spectype != XRF && ytop+plsize(lbl)/plget(YU2M)<ymax_cur) {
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
            //if (driver!=X && top_flag) pltext("           ");
            if (long_flag) {
               plformat(dwy*sign,
                        dwy*(sign-(strchr(xwin[iwin].ident,10) ? .5 : 0)), 
                        xwin[iwin].ident);
            } else { 
               plformat(dwx*sign,
                        dwy*(sign-(strchr(xwin[iwin].id,10) ? .5 : 0)), 
                        xwin[iwin].id);
            }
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
}

// $Id$
