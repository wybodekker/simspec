#include "SimSpec.h"
void split_region(float x)
{ extern	int	nreg;
  extern	int	ireg_cur;
  extern	region	reg[];

  int i;

  find_nearest_regions(x);
  if (ireg_cur==-1)
  { plmess("Pointer must be in a region");
    return;
  }
  if (nreg==MAXREGIONS)
  { plmess("No space for more regions");
    return;
  }
  for (i=nreg;i>=ireg_cur;i--) reg[i+1]=reg[i];       /* insert region */
  nreg++;
  reg[ireg_cur].ihi=reg[ireg_cur+1].ilo=xtoi(x);     /* split */
  update_region(&reg[ireg_cur]);              /* update left region's data */
  update_region(&reg[ireg_cur+1]);            /* update right region's data */
  normalize();
  pldraw();
}
// $Id$
