#include <stdio.h>
void bell(int key) {
   switch(key) {
      case 32516: // expose
      case 32520: // FocusIn
      case 32521: // FocusOut
      case 32549: // Shift
         return;
      default:
         fprintf(stderr,"%c%d\n",7,key);
   }
}
// $Id$
