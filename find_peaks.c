#include "SimSpec.h"
void find_peaks() {
   extern	float	*x;
   extern	float	*y;
   extern	float	noise;
   extern	float	noise_factor;
   extern	int	imin_cur;
   extern	int	imax_cur;
   extern	int	npk;
   extern	int	np;
   extern	int	plot_both;
   extern	int	peak_direction;
   extern	int	rescaled;
   extern	int	nwin;
   extern	int	bw;
   extern	int	verbose;
   extern	peak	pk[];
   extern 	xwindow xwin[];
   float yold,xlo,xhi,xx,d,diff;
   int i,j,itop;
   rescaled=TRUE;	// peak_mark will have to be called

   // doe hier maar geen poging een beperkt aantal punten voor noise berekening te gebruiken...
   for (i=0,yold=y[0],noise=0;i<np;i++) {
      noise+=fabs(y[i]-yold);
      yold=y[i];
   }
   noise/=np;
   fflush(stderr);

   // do the peak-detection
try_doubled:
   peak_init(
      imin_cur, //+bw*2, // veroorzaakte probleem als aantal na de top geplotte punten
      imax_cur, //-bw*2, // kleiner dan 2bw was
      noise*noise_factor,
      peak_direction
   );
   npk=0;
   while ((itop=peak_find(peakfunc))) {
      pk[npk].x=x[itop];
      pk[npk].y=y[itop];
      pk[npk].i=itop;
      pk[npk].sign=1;
      if (++npk==MAXPEAKS) {
         fflush(stderr);
         noise_factor*=1.2;
         if (verbose)
            fprintf(stderr,"%gn ",noise_factor);
         goto try_doubled;
      }
   }
   if (plot_both) {
      peak_init(
         imin_cur, //+bw*2,
         imax_cur, //-bw*2,
         noise*noise_factor,
         -peak_direction
      );
      while ((itop=peak_find(peakfunc))) {
         pk[npk].x=x[itop];
         pk[npk].y=y[itop];
         pk[npk].i=itop;
         pk[npk].sign=-1;
         if (++npk==MAXPEAKS) {
            if (verbose)
               fprintf(stderr,"Found too many peaks; noise_factor doubled\n");
            noise_factor*=2;
            goto try_doubled;
         }
      }
   }
   if (nwin)
      for (j=0;j<npk;j++) {
         pk[j].iwin=0;
         diff = 1e20;
         xx = pk[j].x;
         for (i=1;i<nwin;i++) {		// for each window (xwin[0] is the empty one)
            xlo = xwin[i].xlo;
            xhi = xwin[i].xhi;
            if (xx>=xlo && xx<=xhi) {	// peak in window?
               d = fabs((xlo+xhi)/2-xx); // distance to the middle of the window
               if (d<diff) {		// if smaller than previous diff
                  pk[j].iwin=i;		// yes, save window nr
                  diff = d;
               }
            }
         }
      }

   qsort(pk,npk,sizeof(pk[0]),cmp_peak);
   if (verbose)
      fprintf(stderr,"%dnpk ",npk);
   fflush(stderr);
}
// $Id$
