void clear_number(void)
{ extern int numpos;                    /* next available pos in numstring */
  extern int noundo;                    /* allow expansion being undone */
  extern char numstring[100];           /* numberstring as entered sofar */
  extern float number;                 /* number as entered sofar */

  number=numpos=*numstring=noundo=0;
}
// $Id$
