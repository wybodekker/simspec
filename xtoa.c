#include "SimSpec.h"
#include <math.h>
float xtoa(float x) {
   extern	float	sf;
   extern	float	lambda;
   extern 	int	spectype;

   switch(spectype) {
      case NMR:
         return x*sf;		// to Herz
      case GC:
         return x/60;		// to seconds
      case IR:
         return 10000/x;	// to micrometers
      case XRD:
         return lambda*100/2/sin(x/2*M_PI/180);	// to picometers
         // lambda is in angstrom so must be multiplied by 100 to get pm
   }
   return 0;
}
// $Id$
