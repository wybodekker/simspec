#include "SimSpec.h"
int pointer_in_range(float xpointer, float ypointer) {
   extern int imin_cur,np;

   if (xtoi(xpointer)<imin_cur)
      return FALSE;
   if (xtoi(xpointer)>=np)
      return FALSE;
   return TRUE;
}
// $Id$
