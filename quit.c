#include <simplot.h>
void quit(void) {
   extern int help;
   extern int unsaved;
   if (unsaved) {
      plpage();
      plmess("Unsaved changes! Type q aqain to quit, or click in the spectrum to stay");
      help=TRUE;
      unsaved=FALSE;
      return;
   }
   plend();
   fprintf(stderr,"\n");
   exit(0);
}
// $Id$
