#include "SimSpec.h"
void find_regions()
{
  extern	float	noise;
  extern	float	disfac;
  extern	int	bw,npk,np,nreg,region_flag,spectype;
  extern	int	verbose;
  extern	peak	pk[];
  extern	region	reg[];

   /* From the top of each peak down, left as well as right, find a
     chop of y-data of bw datapoints for which the product of slope
     and standard deviation is less than noise; save the two points
     in region and calculate from these the other region-data.
     Continue finding new regions starting with the next peak outside
     the region just defined. */

  float discriminator;                 /* sensitivity for end-of-peak detection */
  int i,kpeak,k,itop,removed,sig;
  float dtop,d;

  if (!MAKEREGIONS) return;
  discriminator=noise*disfac/10;
  // die 10 heb ik erin geschoven omdat R niet goed werkte bij /gc/889/1
  // maar nu moet R wel heel klein gezet worden: 0.1

  kpeak=nreg=removed=0;

  while(kpeak<npk)
  { itop=pk[kpeak].i;                   /* datapoint number of the peak */
    sig=pk[kpeak].sign;			/* sign of the peak, 1 or -1 */
    dtop=chop_range(itop);              /* range of y-values in the top */

    /* if, already in the top of the peak, range<discriminator, then
       this is not a real peak; probably the noise_factor was set too
       low; so remove the peak */

    if (fabs(dtop)<discriminator)
    { for (i=kpeak;i<npk-1;i++) pk[i]=pk[i+1]; 
      npk--; removed++;
      continue;                         /* peak removed, so dont find region */
    }
    
    /* look left */
    k=itop; d=dtop;                     /* start in the top */
    while (d>discriminator &&           /* while range>discriminator */
           k>bw)                        /* and eviting running out of data */
       d=chop_range(--k);               /* move data-chop down to the
                                           left and determine local
                                           data range */
    reg[nreg].ilo=k;                    /* save starting datapoint number */

    /* look right */
    k=itop; d=dtop;                     /* restart in the top */
    while (d>discriminator              /* while range>discriminator */
           && k<np-bw)                  /* and eviting running out of data */
      d=chop_range(++k);                /* move data-chop down to the
                                           right and determine local
                                           data range */
    reg[nreg].ihi=k;                    /* save ending datapoint number */

    update_region(&reg[nreg]);          /* calculate other region data, including
                                           ipk1 and ipkn */
    pk[kpeak].ycor=pk[kpeak].y-(reg[nreg].yhi+reg[nreg].ylo)/2;
        				/* calculate peak's corrected height */
    kpeak=reg[nreg].ipkn+1;		/* continue with next peak outside region */
    nreg++;
    
    if (nreg>=MAXREGIONS)
    { if (verbose) fprintf(stderr,"Too many regions. skipping the rest...\n");
      break;
    }
  }
  if (removed &&verbose) fprintf(stderr,"Removed %d noisy peaks\n",removed);

  normalize();
  region_flag=TRUE;
}
// $Id$
