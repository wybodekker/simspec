#include "SimSpec.h"
void update_region(region *reg) {
   extern	float	*y;
   extern	float	peak_level;
   extern	int	npk;
   extern	peak	pk[];
   int exact=1; // !!!!! temporary solution to the problem of undersampled
   // !!!!! chromatograms. Set to 0 to get back to previous
   // !!!!! behaviour

   // from the datapoint numbers il and ir of the left and right limits
   // of the n-th region, calculate its other parameter
   int i,in_region;
   reg->xlo=itox(reg->ilo);
   reg->xhi=itox(reg->ihi);
   reg->ylo=exact ? y[reg->ilo] : chop_mean(reg->ilo);
   reg->yhi=exact ? y[reg->ihi] : chop_mean(reg->ihi);
   for (reg->area=0,i=reg->ilo;i<reg->ihi;i++)
      reg->area+=y[i];
   reg->acor=reg->area-(reg->ihi-reg->ilo)*(reg->yhi+reg->ylo)/2;

   // find out which peaks are in this region

   for (in_region=FALSE,i=0;i<npk;i++)
      if (fabs(pk[i].y)>peak_level) {
         if (pk[i].i<reg->ilo)
            continue;
         if (pk[i].i>reg->ihi)
            break;
         pk[i].ycor=pk[i].y-(reg->yhi+reg->ylo)/2;
         if (!in_region)
            reg->ipk1=i;
         in_region=TRUE;
         reg->ipkn=i;
      }
}
// $Id$
