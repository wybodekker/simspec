#include "SimSpec.h"
void check_phase(void)
{ extern int rephased,np;
  if (rephased)         /* a subset of the data has been rephased */
  { rephase(0,0,np,0,0);      /* rephase all */
    rephased=FALSE;
  }
}
// $Id$
