#include "SimSpec.h"
void mode_area(void) {
   extern int mode;
   mode=AREA;
   plmess("select range");
   plset(PRINT,TRUE);
}
// $Id$
