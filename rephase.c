#include "SimSpec.h"
void rephase(int iphase,	/* phase to adjust, 0 or 1 */
             int i1,int i2,	/* datapoints between which to do that */
             float dph,		/* adjust phase with dph degrees */
             int sig		/* sign of the adjustment, 1 or -1 */
            )
{
  extern	float	*rorg;
  extern	float	*iorg;
  extern	float	*y;
  extern	float	phase[];
  extern	float	dphase;
  extern	int	nbcor;
  extern	int	np;
  extern	int	rephased;
  extern	int	rescaled;
  extern	int	spectype;
  float fase;
  int i;
  if (!iorg) 
  { plmess("^Gno rephasing permitted; no imaginary data available");
    return;
  }
  if (nbcor)
  { plmess("no rephasing permitted; baseline was corrected");
    return;
  }
  if (dph!=0) dphase=dph;		/* use old delta unless a new one is offered */
  phase[iphase]=fmod(phase[iphase]+dphase*sig,360); 
  if (fabs(phase[iphase])<1e-10) phase[iphase]=0; /* prevent rounding errors to show up */
  if (spectype==NMR)
  { for (i=i1;i<i2;i++)
    { fase=(phase[0]+((float)i/(float)np*phase[1]))*M_PI/180.;
      y[i]=cos(fase)*rorg[i]+sin(fase)*iorg[i];
      /*
      printf("%d\t%g\t%g\t%g\t%g\t%g\t%g\n",i,fase,cos(fase),sin(fase),rorg[i],iorg[i],y[i]);
      */
    }
  } else
  { for (i=i1;i<i2;i++) y[i]=pow(10,log10(rorg[i])-phase[0]*iorg[i]);
  }
  if (i1 || i2-np) rephased=TRUE;        /* remember to do the other points later on */
  else extrema();
  rescaled=TRUE;
  if (sig) pldraw();
}
// $Id$
