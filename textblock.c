/* textblock: accumulate formatted data
   plot if format is empty
   in the latter case, the second parameter is 1, 0 or -1 and 
   is a multiplier for dx=.5 of plformat
   I did't make it dx itself as va_arg doesn't seem to work for
   floats and doubles
   */
#include </simplot/include/simplot.h>
#include <stdarg.h>
void textblock(char *format,...) {
   static char block[255],*p=block;
   int dx;
   va_list ap;
   va_start(ap,format);

   if (*format=='\0') {
      dx=va_arg(ap,int);
      va_end(ap);
      plformat(.5*dx,-.5,block);
      *(p=block)=0;
   } else {
      vsprintf(p,format,ap);
      p+=strlen(p);
      if (p-block>255) {
         fprintf(stderr,"array bound error in textblock\n");
         va_end(ap);
         exit(1);
      }
   }
}
// $Id$
