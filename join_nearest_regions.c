#include "SimSpec.h"
void join_nearest_regions(float x)
{ extern	int	ireg_lo;
  extern	int	ireg_cur;
  extern	int	ireg_hi;
  extern	region	reg[];

  find_nearest_regions(x);
  if (ireg_cur>=0)                            /* if in a region */
  { if (reg[ireg_cur].xlo-x<x-reg[ireg_cur].xhi)
      ireg_hi=ireg_cur;
    else
      ireg_lo=ireg_cur;
  }
  if (ireg_lo==-1 || ireg_hi==-1)
  { plmess("No region to join with");
    return;
  }
  reg[ireg_lo].ihi=reg[ireg_hi].ihi;                /* join in left region */
  delete_region(ireg_hi);                    /* remove right region */
  update_region(&reg[ireg_lo]);              /* update region data */
  normalize();
  pldraw();
}
// $Id$
