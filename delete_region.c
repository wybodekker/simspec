#include "SimSpec.h"
void delete_region(int n) {
   extern region reg[];
   extern int nreg;
   int i;
   for (i=n;i<nreg-1;i++)
      reg[i]=reg[i+1];
   nreg--;
   normalize();
}
// $Id$
