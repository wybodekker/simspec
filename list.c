#include "SimSpec.h"
void list() {
   extern	char	*filename;
   extern	char	listing[];
   extern	float	farea;
   extern	float	hcount;
   extern	float	noise_factor;
   extern	float	peak_level;
   extern	int	peak_direction;
   extern	float	ymax_phy;
   extern	float	xmax_phy;
   extern	float	disfac;
   extern	int	npk;
   extern	int	nreg;
   extern	int	nwin;
   extern	region	reg[];
   extern	FILE	*out;
   extern	peak	pk[];
   extern 	xwindow xwin[];

   int i,j,k,flag;
   char *c,id[VLONG];
   float ar;
   int xdec=3-log10(xmax_phy); 	// decimals for x-values
   int adec=3-log10(hcount); 	// decimals for area-values

   if (xdec<0)
      xdec=0;
   if (adec<0)
      adec=0;

   if (!(out=fopen(listing,"wt"))) {
      plmess("Could not open %s",listing);
      return;
   }
   fprintf(out,
           "filename           %s\n"
           "peak threshold     %g\n"
           "peak sensitivity   %g\n"
           "region sensitivity %g\n"
           "total area         %g\n\n",
           filename,
           peak_level,
           noise_factor,
           disfac,
           hcount
          );
   if (nreg)
      fprintf(out,"-------- region -------- ");
   fprintf(out," -------- peak ----------");
   if (nwin>1)
      fprintf(out,"  |------------ windows ------------");
   fprintf(out,"\n");

   if (nreg)
      fprintf(out," nr   from     to   area ");
   fprintf(out," nr     at point#    size");
   if (nwin>1)
      fprintf(out,"  | nr id           description");
   fprintf(out,"\n");

   for (i=0;i<(nreg ? nreg : 1);i++) {
      if (nreg) {
         ar=farea*reg[i].area;
         fprintf(out,"%3d %6.*f %6.*f %6.*f ",
                 i+1,
                 xdec,reg[i].xlo,
                 xdec,reg[i].xhi,
                 adec,ar
                );
      }
      for (flag=' ',k=j=0;j<npk;j++) {
         if (nreg) {
            if (pk[j].x<reg[i].xlo)
               continue;
            if (pk[j].x>reg[i].xhi)
               break;
         }
         if (fabs(pk[j].y)>peak_level &&			// dont list below threshold
               (pk[j].y*pk[j].sign>0)==(peak_direction>0)	// dont list valleys
            ) {
            fprintf(out,"%*d %6.*f %6d %7.*f%c",
                    nreg && k++ ? 28 : 3, j+1,
                    xdec,pk[j].x,
                    pk[j].i,
                    xdec,pk[j].y*1e6/ymax_phy,
                    flag
                   );
            if (nreg)
               flag='^';
         }
         if (nwin>1) {
            strcpy(id,xwin[pk[j].iwin].id);
            while ((c=strstr(id,"\n")))
               *c='/';
            if (pk[j].iwin)
               fprintf(out," |%3d ",pk[j].iwin);
            else
               fprintf(out," |   ");
            fprintf(out,"%-12s %s", id, xwin[pk[j].iwin].ident);
         }
         fprintf(out,"\n");
      }
      if (!k)
         fprintf(out,"\n");
   }
   fclose(out);
   plmess("listing done\n");
}

// $Id$
