#include "SimSpec.h"
#include <stdlib.h>
#include <string.h>
void read_ctb()
{ FILE *in;
  int i,j,n;
  extern char lbl[],comment[],contab[];
  extern AT *atom;
  extern int nat;
  char wlnid[10];
  char *p;

  if (!(in=fopen(contab,"rt"))) {
    fprintf(stderr,"No connection table found for %s\n",contab);
    exit(1);
  } 
  if (fscanf(in,"%9s\n"		// wlnid
                "%d"		// nat
                "%*d\n"		// bondsize skipped for now
                "%*[^\n]"	// wln skipped
                "%*c"		// newline skipped
                "%[^\n]"	// comment (name of the compound, if any)
                "%*c",		// newline skipped
                wlnid,&nat,comment)==EOF)
		exit(0);
  if (!*lbl) strcpy(lbl,comment); /* only if no label on command line */

  if ((atom=(AT *)malloc(nat*sizeof(AT)))==NULL) 
  { fprintf(stderr,"Memory allocation error: too many atoms\n");
    exit(1);
  }

  FOR_ALL_ATOMS              /* read connections for each atom */
  { fscanf(in,"%s%d%d%f%f%d",ATOM.sym,&ATOM.nh,&ATOM.charge,&ATOM.x,&ATOM.y,&n);
    ATOM.x/=3000; ATOM.y/=3000;

    for (j=0;j<n;j++)
    { fscanf(in,"%d%d",&ATOM.con[j],&ATOM.order[j]);
      /* and for each connection:
         atom no. connected,
         bond order */
    }
    if (n>MAXCON) fprintf(stderr,"too many connections\n");
    ATOM.ncon=n;
    ATOM.selected=TRUE;   /* initially all atoms are selected for rotation */

    ATOM.CorH=(!strcmp(ATOM.sym,"C"))||(!strcmp(ATOM.sym,"H")&&!strcmp(atom[ATOM.con[0]].sym,"C"));
   /* ATOM.CorH=strstr("H_C",ATOM.sym)!=NULL;*/ 	/* remember if it is a C or a H */
       /* maybe some H's must be excluded here */
    ATOM.visible=!ATOM.CorH;		/* initially C's and H's are invisible */
  }

  FOR_ALL_ATOMS
  { p=strchr(ATOM.sym,'\0')+1;	/* point to first char after string delimiter */
    *p=0; /* new string delimiter in case orginal one is replaced by 'H' */
    if (ATOM.nh>1) sprintf(p,"_%d",ATOM.nh);
    
      /* for a CH2, for example, this changes "C" to "C\0_2".
         we can then toggle H's on by replacing \0 with H to give "CH_2" */
  }
}  
// $Id$
