#include "SimSpec.h"
void mode_integrate(void) {
   extern int mode;
   extern int nreg;
   extern float number,farea;
   if (number>0) {
      nreg=0;
      farea=1;
   }
   mode=INTEGRATE;
   pldraw();
   clear_number();
   plmess("drag around region");
}
// $Id$
