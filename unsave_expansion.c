#include <simplot.h>
void unsave_expansion(void) {
   extern        float  xmax_phy;
   extern        float  xmin_phy;
   extern        float  ymax_phy;
   extern        float  ymin_phy;
   extern        float  xmax_sav;
   extern        float  xmin_sav;
   extern        float  ymax_sav;
   extern        float  ymin_sav;
   xmin_sav=xmin_phy;
   ymin_sav=ymin_phy;
   xmax_sav=xmax_phy;
   ymax_sav=ymax_phy;
   plmess("unsaved expansion");
}
// $Id$
