#include <simplot.h>
void save_expansion(void) {
   extern        float  xmax_cur;
   extern        float  xmin_cur;
   extern        float  ymax_cur;
   extern        float  ymin_cur;
   extern        float  xmax_sav;
   extern        float  xmin_sav;
   extern        float  ymax_sav;
   extern        float  ymin_sav;

   xmin_sav=xmin_cur;
   ymin_sav=ymin_cur;
   xmax_sav=xmax_cur;
   ymax_sav=ymax_cur;
   plmess("saved current expansion");
}
// $Id$
