#include "SimSpec.h"
float itox(int i) {
   extern double itox_coef[3][MAXPOLDEG];
   return polv(i,itox_coef);
}
// $Id$
