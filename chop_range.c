#include "SimSpec.h"
float chop_range(int k)        /* find range of y in a chop around k */
{ int i;
  extern float ymin_phy,ymax_phy,*y;
  extern int bw;
  float mx=ymin_phy,mn=ymax_phy;
  for (i=k-bw;i<k+bw;i++)
  { if (y[i]>mx) mx=y[i];       /* max in the chop */
    if (y[i]<mn) mn=y[i];       /* min in the chop */
  }
  return mx-mn;                 /* return range */
}

// $Id$
