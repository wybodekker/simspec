#include "SimSpec.h"
void connect_nearest_regions(float x)
{ extern	int	ireg_lo;
  extern	int	ireg_cur;
  extern	int	ireg_hi;
  extern	region	reg[];

  find_nearest_regions(x);
  if (ireg_cur>=0)                            	/* if in a region */
  { if (reg[ireg_cur].xlo-x<x-reg[ireg_cur].xhi)
      ireg_hi=ireg_cur;
    else
      ireg_lo=ireg_cur;
  }
  if (ireg_lo==-1 || ireg_hi==-1)
  { plmess("Pointer must be between regions");
    return;
  }
  reg[ireg_lo].ihi=reg[ireg_hi].ilo=xtoi(x);
  update_region(&reg[ireg_lo]);		/* update left region's data */
  update_region(&reg[ireg_hi]);              /* update right region's data */
  normalize();
  pldraw();
}
// $Id$
