#include "SimSpec.h"
void delete_current_region(float x) {
   extern	int	ireg_cur;

   find_nearest_regions(x);
   if (ireg_cur>=0) {
      delete_region(ireg_cur);
      pldraw();
   } else
      plmess("Pointer not in a region");
}
// $Id$
