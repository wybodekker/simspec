#include "SimSpec.h"
#include <math.h>
void zoom(float factor) {
   int i;
   extern int nat;
   extern AT *atom;
   FOR_ALL_ATOMS {
      ATOM.x*=factor;
      ATOM.y*=factor;
   }
}
// $Id$
