#include "SimSpec.h"
#include <stdlib.h>
#include <string.h>
#define FALSE 0
#define TRUE 1

int cmp(char *a,char *b)
{
  if (strstr("C",a)) return -1;
  if (strstr("C",b)) return 1;
  return strcmp(a,b);
}

void find_formula(void)
{ int i,j,found,nel; 
  char *p;
  struct  brufo {char sym[3]; int count; } formula[20];
  extern float ms_weight;
  extern int nat;
  extern AT *atom;
  extern char formstring[];
#include <elements.h>           /* 3-char element symbolstrings, chemical
                                   at_weight and ms at_weight
                                   placed in elements */                    

  // We won't find H's in the connection table, just H-counter for each atom
  // so we first create an entry for H, which will be incremented with those counters
  // We start with "C " for the symbol, which will sort it right after "C" and we replace 
  // "C " with H after the sort
  nel=1;
  strcpy(formula[0].sym,"C ");
  formula[0].count=0;
  ms_weight=0;
  FOR_ALL_ATOMS /* for each atom */
  { found=FALSE;
    formula[0].count+=ATOM.nh;
    for (j=0;j<nel;j++)         /* look if its symbol is in the formula */
    { if (!strcmp(ATOM.sym,formula[j].sym))
      { formula[j].count++;   /* if so, increment count */
        found=TRUE;             /* and remember it was there */
        break;
      } 
    }
    if (!found)                 /* not found: add an extra element */
    { ++nel;
      strcpy(formula[nel-1].sym,ATOM.sym);        /* and fill in the symbol */
      formula[nel-1].count=1;   /* and initialize its count */
    }
  }

  qsort(formula,nel,sizeof(struct brufo),cmp);

  for (p=formstring,j=0;j<nel;j++)      /* generate bruto formula string */
    if (formula[j].count)		/* because no of H's may be 0 */
  { // put H back in place of "C ":
    if (!strcmp(formula[j].sym,"C ")) strcpy(formula[j].sym,"H");
    sprintf(p,"%s",formula[j].sym);     /* place symbol */
    p=strchr(p,0);
    i=formula[j].count;
    if (i>1)                            /* show count only if >1 */
    { strcat(p++,"_");                  /* subscript */
      sprintf(p,"%d",i);                /* place count */
      p=strchr(p,0);
      strcat(p++,"_");                  /* back to normal */
    }
  }
  for (i=0;i<nel;i++) {                 /* find mol weight */
    j=1; while (strcmp(formula[i].sym,elements[j].symbol)) j++;
     ms_weight+=elements[j].msweight  *formula[i].count;
  }
  sprintf(p," = %.2f (MS)",ms_weight);
  FOR_ALL_ATOMS if (ATOM.nh) ATOM.sym[strlen(ATOM.sym)]='H';
}
// $Id$
