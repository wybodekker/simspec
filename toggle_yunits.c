#include "SimSpec.h"
void toggle_yunits(void)
{ extern int spectype, peak_direction;
  extern        float *rorg;           /* original real data; saved for phasing and to restore y */
  extern        float  *y;
  extern        float  xmax_sav;
  extern        float  xmin_sav;
  extern        float  ymax_sav;
  extern        float  ymin_sav;
  extern	char	yname[];
  extern        int     np;
  extern        int     peak_direction;
  extern	int alty;
  int i;
  switch(spectype)
  { case IR:                /* toggle absorbance mode */
      if (!alty)
      { /* cutoff at absorbance = 3 */
        for (i=0;i<np;i++) y[i] = y[i]<.001 ? 3 : -log10(y[i]);
  	    /* printout of absorbances: */
        /* for (i=0;i<np;i++) printf("%f\t%f\n",itox(i),y[i]); */
        strcpy(yname,"Absorbance");
      } else
      { for (i=0;i<np;i++) y[i]=rorg[i];
        strcpy(yname,"Transmittance");
      }
      alty=!alty;
      peak_direction=-peak_direction;
      ymin_sav=ymin_sav<.001 ? 3 : -log10(ymin_sav);
      ymax_sav=-log10(ymax_sav);
      expand(xmin_sav,ymin_sav,xmax_sav,ymax_sav);
      find_peaks();
      break;
  }
}
// $Id$
