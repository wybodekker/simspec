#include "SimSpec.h"
int cmp_peak(peak *a,peak *b) {
   if (a->i > b->i)
      return 1;
   if (a->i < b->i)
      return -1;
   return 0;
}
// $Id$
