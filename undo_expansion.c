#include "SimSpec.h"
void undo_expansion(void)
{ extern int noundo;
  extern float xmax_old;
  extern float xmin_old;
  extern float ymax_old;
  extern float ymin_old;
  if (!noundo)                       /* undo expansion */
  { expand(xmin_old,ymin_old,xmax_old,ymax_old);
    pldraw();
  }
}
// $Id$
