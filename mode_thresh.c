#include "SimSpec.h"
void mode_thresh(void) {
   extern int mode;
   extern float number;
   extern float peak_level;
   if (number!=0) {	// if number was typed set threshold to it
      peak_level=number;
      pldraw();
      clear_number();
   } else {
      mode=THRESH;
      plmess("drag peak detection threshold");
   }
}
// $Id$
