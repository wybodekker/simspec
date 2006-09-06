#include "SimSpec.h"
void save_status(void)	// save regions/expansion/#H's/noise_factor/disfac/baseline
{
   extern	FILE	*out;
   extern	char	status[];
   extern	float	hcount;
   extern	float	peak_level;
   extern	float	phase[];
   extern	float	xmax_sav;
   extern	float	xmin_sav;
   extern        float  shift_stru;
   extern	float	ymax_sav;
   extern	float	ymin_sav;
   extern	float	yfacstat;
   extern	int	nbcor;
   extern	int	nreg;
   extern	int	nmark;
   extern	float	disfac;
   extern	int	alty;
   extern	int	area_dec;
   extern	int	bezier;
   extern	int	bw;
   extern	int	sm_range;
   extern      	int     unsaved;
   extern      	int     plot_both;
   extern 	int	nstruct,structure_nr[10];
   extern	int     top_flag,mark_flag,region_flag,win_flag,long_flag,y_flag,dotted_flag,grid_flag;
   extern	label   marker[];
   extern	region	reg[];
   extern	base_point	bcor[];
   extern float X0,Y0;
   extern float aX,bX,cX,aY,bY,cY;
   extern float	noise_factor;
   int i;
   if (!(out=fopen(status,"wt"))) {
      plmess("Could not open %s",status);
      return;
   }
   if (phase[0]!=0 || phase[1]!=0)
      fprintf(out,"phase\t%g\t%g\n",phase[0],phase[1]);
   if (alty)
      fprintf(out,"alty\n");
   if (yfacstat)
      fprintf(out,"yfac\t%g\n",yfacstat);
   fprintf(out,"expand\t%g\t%g\t%g\t%g\n",xmin_sav,ymin_sav,xmax_sav,ymax_sav);
   fprintf(out,"peakd\t%g\n",noise_factor);
   fprintf(out,"regiond\t%g\n",disfac);
   fprintf(out,"areadec\t%d\n",area_dec);
   fprintf(out,"pstruct\t%g\n",shift_stru);
   fprintf(out,"chop\t%d\n",bw);
   fprintf(out,"smrange\t%d\n",sm_range);
   fprintf(out,"negpks\t%d\n",plot_both);
   fprintf(out,"area\t%g\n",hcount);
   fprintf(out,"flags\t%x\n",
           top_flag*128+
           mark_flag*64+
           region_flag*32+
           win_flag*16+
           long_flag*8+
           y_flag*4+
           dotted_flag*2+
           grid_flag);
   if (peak_level>0)
      fprintf(out,"thresh\t%g\n",peak_level);

   if (nbcor) {
      fprintf(out,"pline\t%d\n",nbcor);
      for (i=0;i<nbcor;i++)
         fprintf(out,"%d\t%g\n",
                 bcor[i].i, bcor[i].y);
   }
   if (nstruct) {
      fprintf(out,"structs\t%d\t",nstruct);
      for (i=0;i<nstruct;i++)
         fprintf(out,"%d\t",structure_nr[i]);
      fprintf(out,"\n");
   }
   if (nreg) {
      fprintf(out,"regions\t%d\n",nreg);
      for (i=0;i<nreg;i++)
         fprintf(out,"%d\t%d\n",
                 reg[i].ilo, reg[i].ihi);
   }
   if (nmark) {
      fprintf(out,"markers\t%d\n",nmark);
      for (i=0;i<nmark;i++)
         fprintf(out,"%s\t%d\t%g\n",
                 marker[i].label, (int)(marker[i].x+.5), marker[i].y);
   }
   if (bezier)
      fprintf(out,"bezier\t%d\t%g %g %g %g %g %g %g %g\n",
              bezier,aX,bX,cX,X0,aY,bY,cY,Y0);

   fclose(out);
   unsaved=FALSE;
   plmess("Status saved");
}
// $Id$
