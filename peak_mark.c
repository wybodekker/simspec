#include "SimSpec.h"
/* __________ peak_mark __________
   peak_mark marks peaktops to be marked with a number / text
   peaks are described by their position pk[k].i on the horizontal
   scale and their height pk[k].y is the peaknumber, npk is the number of
   peaks. pk[k].i might contain the datapoint number of the k-th peak in an
   equidistant dataset.
   The peaks must be sorted on their position pk[k].i  on the datapoint scale.
   A peak is flagged to be marked by setting the flag fpeak to FALSE if the marker
   would not overlap with other markers. the highest peaks are marked first.
   idel is the (horizontal) width of the marker, in datapoints,
   ydel is the height of the marker in the units of ypeak.
 
   algorithm used:
      find the tallest untreated peak (peak.f=UNTREATED)
      if no peak with peak.f=UNTREATED is found then return, else
      mark peak by making peak.f=LABELED
      protect all peaks pk around this peak for which
             peak.i-idel < pk[k].i < peak.i+idel    and
             peak.y-ydel < pk[k].y < peak.y+ydel
	     by setting pk.f=PROTECTED
      repeat algorithm
*/
#define UNTREATED 0
#define LABELED 1
#define PROTECTED 2
#define BETWEEN(a,b,c) (b>c?(a<b&&a>c):(a<c&&a>b))
void peak_mark(peak *pk,	// the peaks
               int npk,		// number of peaks
               int idel,	// width of the label in datapoints
               float ydel	// height of the label in user units
              ) {
   int k,kmax,sigtop=0,itop;
   float yy,ytop;
   for (k=0;k<npk;k++)
      pk[k].f=UNTREATED;	// mark all as UNTREATED
   while (1) {
      for (ytop=k=kmax=0;k<npk;k++)	// find tallest peak among those that are UNTREATED
         if (pk[k].f==UNTREATED) {
            yy=pk[k].y*pk[k].sign;
            if (yy>ytop) {
               ytop=yy;
               sigtop=pk[k].sign;
               itop=pk[k].i;
               kmax=k;
            }
         }

      if (ytop==0)
         break;		// if zero, no peak.f==UNTREATED was found)

      // mark this peak; protect peaks around
      pk[kmax].f=LABELED;

      for (k=0;k<npk;k++) {
         if (pk[k].f!=UNTREATED)
            continue;
         if (abs(itop-pk[k].i)>idel)
            continue;
         if (fabs(ytop-pk[k].y)>ydel)
            continue;
         pk[k].f=PROTECTED;
      }
   }
   for (k=0;k<npk;k++)
      pk[k].f=(pk[k].f==LABELED);
}


// $Id$
