#include "SimSpec.h"
int cmp_region(region *a,region *b) {
   if (a->ilo > b->ilo)
      return 1;
   if (a->ilo < b->ilo)
      return -1;
   return 0;
}

// $Id$
