#include "SimSpec.h"
#include "color.h"
void mode_marking(void) {
   extern int mode;
   extern	int	colordraw;
   mode=MARKING;
   clear_number();
   plmess("Enter a marker");
   plset(PLOTMODE,GXxor);
   color(Hair_color);
}
// $Id$
