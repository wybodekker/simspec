#include "SimSpec.h"
void list() {
   extern	char	*filename;
   extern	char	xname[];
   extern	char	title[];
   extern	char	altname[];
   extern	char	listing[];
   extern	float	farea;
   extern	float	hcount;
   extern	float	noise_factor;
   extern	float	peak_level;
   extern	int	peak_direction;
   extern	float	ymax_phy;
   extern	float	disfac;
   extern	int	npk;
   extern	int	nreg;
   extern	int	nwin;
   extern	int	prec;
   extern	int	prec_alt;
   extern	region	reg[];
   extern	FILE	*out;
   extern	peak	pk[];
   extern 	xwindow xwin[];

   int i,j,k;
   char *c,id[VLONG];
   float ar;
   int adec=3-log10(hcount); 	// decimals for area-values

   if (adec<0)
      adec=0;

   if (!(out=fopen(listing,"wt"))) {
      plmess("Could not open %s",listing);
      return;
   }
   fprintf(out,
           "title              %s\n"
           "filename           %s\n"
           "peak threshold     %g\n"
           "peak sensitivity   %g\n"
           "region sensitivity %g\n"
           "total area         %g\n\n",
           title,
           filename,
           peak_level,
           noise_factor,
           disfac,
           hcount
   );

   // formatting needs corrections 
   // test after changes with 
   // /gc/cfz/202
   // /nmr/724/h
   // /ms/956/1

   if (nreg)
      fprintf(out,"----------- region ---------- ");
   fprintf(out,"---------------------- peak --------------------");
   if (nwin>1)
      fprintf(out,"  |------------ windows ------------");
   fprintf(out,"\n");

   if (nreg)
      fprintf(out," nr    from      to      area ");
      fprintf(out,"  nr point#    size  %6s    %7s    delta",xname,altname);
   if (nwin>1)
      fprintf(out,"  | nr id           description");
   fprintf(out,"\n");

   for (i=0;i<(nreg ? nreg : 1);i++) {
      if (nreg) {
         ar=farea*reg[i].area;
         fprintf(out,"%3d %7.*f %7.*f %9.*f ",
                 i+1,
                 prec,reg[i].xlo,
                 prec,reg[i].xhi,
                 adec+2,ar
                );
      }
      for (k=j=0;j<npk;j++) {
         if (nreg) {
            if (! between(pk[j].x,reg[i].xlo,reg[i].xhi)) continue;
         }
         if (fabs(pk[j].y)>peak_level &&			// dont list below threshold
               (pk[j].y*pk[j].sign>0)==(peak_direction>0)	// dont list valleys
            ) {
            fprintf(out,"%*d %6d %7.0f %8.*f %10.*f %8.*f ",
                    nreg && k++ ? 34 : 4, j+1,
                    pk[j].i,
                    pk[j].y*1e6/ymax_phy,
                    prec,pk[j].x,
                    prec_alt,xtoa(pk[j].x),
                    prec_alt,j==0 ? 0. : fabs(xtoa(pk[j].x)-xtoa(pk[j-1].x))
                   );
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
