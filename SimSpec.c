#include "SimSpec.h"
// __________ spec __________
// plot nmr/xrd/gc/ce/xrf/ms spectra
// no fft: start with transformed data
// nog oplossen:
// 0-expansie annuleren
// als door rounding 0-expansie, omliggende roundings gebruiken
// regiongrenzen reiken soms niet tot spectrum
// na verandering noise_factor andere peakmarking pas na expansie e.d. te zien

#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <malloc.h>
#include <math.h>
#include <values.h>
#include <stdarg.h>

AT      *atom;
float   xsize,ysize;            // size of window
int     nat=0;                  // no. of atoms
float   ms_weight;              // molweight for mass spectra

char    formstring[80];
float   shift_stru=0;           // percent shift of x of structure: 0=left 100=right
float   shift_stru_com=-1;       // same, command line value

FILE *in;
FILE *out;
Menu display_menu,export_menu;
Panel_item altname_button;
Panel_item diff_button;
Panel_item zoomin_button;
Panel_item ref_button;
Panel_item w2r_button;
Panel_item r2w_button;
Panel_item structure_button;
Panel_item zoomout_button;
Panel_item area_button;
Panel_item display_button,export_button;
Panel_item help_button;
base_point bcor[MAXBCOR];
char *filename;
char *topleft=NULL;		// if non-empty, plot it doublesized top left, no bottom texts
char *plot_id;          	// see at initialization of plot_name
char altname[LONG];     	// name of the alternate x-axis unit
char column[VLONG];    		// lc/gc column desriptor
char eluent[VLONG];    		// lc eluent desriptor
char rettime[MEDIUM];   	// gc retention time
char dat[LONG]="";    		// date read from parameterfile
char datatype[LONG];    	// something like "400 MHz ^1^H-NMR spectrum"
char imag[LONG];      		// filename for imaginary data part
char instrument[VLONG]; 	// e.g. "Bruker ARX400"
char contab[MEDIUM]="/ctb/";  	// filename of the connection table
char ionmode[MEDIUM]="";	// something like "FAB", "EI", "CI-(NH_3_)" or "ES"
char listing[LONG];     	// filename for region/peak listing
char numstring[VLONG]="";     	// used for receiving numbers from the keyboard
char para[LONG];      		// filename for parameters
char global[LONG];      	// filename for global parameters ../global.par
char program[MEDIUM];   	// temperature program like 70(4)-5>250(10) which means:
//  4 minutes at 70C, with 5C/min to 250C and 10 minutes hold
char plot_name[VLONG];		// name of the plot file, no extension (added by simplot)
char pulprog[SMALL];    	// pulse program, like "apt"
char real[LONG];      		// filename for real data part
char solvent[VLONG];
char status[LONG];    		// filename for status data
char win[LONG];       		// filename for window data
char text[LONG];        	// for plaxes; is like: ser533 in CDCl3
char title[VLONG];
char version[SMALL]="";
char xname[LONG];       	// name of the x-axis unit
char yname[MEDIUM]="";  	// name of the y-axis unit
char lbl[80]="";        	// label taken from non-option parameters
char comment[80];       	// comment taken from connection table
float *iorg=0;          	// original imaginary data; used for phasing
float *rorg;            	// original real data; saved for phasing and to restore y
float *x;               	// shifts of the datapoints
float *y;               	// phased data
float X0=0,X1=0,X2=0,X3=0,Y0=0,Y1=0,Y2=0,Y3=0; 	// bezier points
float aX=0,bX=0,cX=0,aY=0,bY=0,cY=0;	// bezier coefficients
float acq_time;         	// acquisition time
float av_height=0;      	// average height of visible /marked peaks
float char_height;      	// current symbol height; different for X and PS
float char_size=3;      	// initital symbol height for X
float base_space=7;     	// space under the baseline in mm
float disfac=5;         	// region discriminator
float dphase=10;        	// initial phase increment
float lastx;            	// most right xunits of full data
float f;			//
float farea=1;          	// conversion factor area -> # of H's
float hcount=0;  	     	// total corrected absolute area of all peaks
float irrad=0,irrad_db; 	// irradiation chemical shift and decibels
float lambda;           	// X-ray source wavelength
float lb,gb;            	// line- and gaussian broadening
float noise;
float noise_factor=0;	  	// peak detection sensitivity
float number=0;         	// current value of numstring
float peak_level=0;     	// threshold for peak detection
float phase[2]={0,0};   	// zeroth and first order phases
float rate;             	// heating rate TGA/DSC
float mass=0;           	// sample mass TGA/DSC
float reprate;          	// seconds per datapoint
float roundexp=0;          	// no expansion rounding
float sf;               	// spectrometer frequency
float start;            	// remembers start of marking for freq meas
float xl=0,yl;            	// lengths of the axes in mm
float xlps;			// xl for postscript/pdf; see -X option
float xmin_cur,ymin_cur,xmax_cur,ymax_cur; 	// current limits of the expansion
float xp,yp;            	// used to save pointer position
float xunitspp;         	// number of xunits per datapoint
float yfac=1;           	// scaling factor for incoming y-data
float yoff=0;           	// offset for incoming y-data
float yfacstat;         	// same as yfac, but read from stat to replace yfac from par file
float yset=0;        		// if >0, user sets yl
float ymin_ax;          	// ymin of axes; includes base_space; set in pldraw
float ymin_old,ymax_old,xmin_old,xmax_old; 	// old limits: used for undo
float ymin_phy,ymax_phy,xmin_phy,xmax_phy; 	// maximum limits: physical limits
float ymin_sav,ymax_sav,xmin_sav,xmax_sav; 	// saved limits: replace physical limits
int *iy;                	// just for reading integer data
int alt=FALSE;          	// true: mark peaks with alternate units
int alty=FALSE;         	// true: use alternate y-units
int area_dec=1;         	// ireg_right of significant digits for printing area's
int area_full=TRUE;     	// areas calcd to the baseline
int back=0;             	// background podition for gc-ms
int bezier=FALSE;       	// true if bezier-corrected
int button_bar=1;       	// if true, a button bar is generated
int bw=8;               	// baseline chop width
int colordraw=TRUE;     	// set to false for ps-output unless colorprinter selected on commandline
int colorprinter=FALSE; 	// can be set to TRUE on commandline with -c
int expanded=FALSE;
int hatch=FALSE;        	// if TRUE, hatch regions instead of plotting arrows
int help=FALSE;         	// true if helpscreen being shown
int imin_cur,imax_cur;  	// most left/right visible datapoint
int interactive=TRUE;
int ireg_cur;           	// region where pointer is in
int ireg_hi;            	// nearest region at right of pointer
int ireg_lo;            	// nearest region at left of pointer
int last_noise=100;     	// noise will be measured in the 100 point up to here
int mode=NONE;          	// remembers what we are doing with the mouse
int nbcor;              	// number of baseline correction points
int nmark=0;
int noundo;             	// if TRUE, expansion can't be undone anymore
int np;                 	// number of datapoints
int npk;                	// number of peaks
int nr_scans;           	// ireg_right of scans
int nreg;               	// number of regions
int nstruct=0;          	// number of structures in in structure_nr
int numpos=0;           	// first free position in numstring
int nwin=1;             	// nr of windows
int peak_direction=1;   	// -1 if peaks are normally negative
int plot_both=FALSE;    	// dont plot both positive and negative peakmarks
int plot_stru=1;        	// plot the structural formula
int portrait=FALSE;		// 1: postscript in portrait, default: landscape
int prec=2;             	// precision for peak markers
int prec_alt=3;         	// precision for peak markers in alternate units
int verbose=FALSE;		// if TRUE, be verbose
int rephased=FALSE;     	// if TRUE, dataset is incompletely phased
int rescaled=TRUE;      	// if true peak_mark has to be rerun
int show_righttext=TRUE;	// under the axes
int sm_range=0;         	// smoothing range
int spectype;           	// XRD || NMR || ...
int split=0;
int sticked=FALSE;      	// if TRUE datapoints will plotted as sticks (for MS)
int structure_nr[10];   	// structure nrs supposed to be in the sample
int unsaved=FALSE;      	// TRUE if markers have been added or moved
int dotted_flag=FALSE;  	// if TRUE datapoints will not be connected
int grid_flag=FALSE;    	// if TRUE plaxes will plot a grid
int long_flag=FALSE;    	// if TRUE plot long names in windows
int mark_flag=FALSE;    	// if TRUE plot markers
int region_flag=FALSE;  	// if TRUE plot region areas
int top_flag=FALSE;     	// if TRUE pldraw shifts/frequencies on peaktops
int win_flag=FALSE;  		// if TRUE plot windows
int y_flag=FALSE;       	// if TRUE plot y-axis
label marker[MAXNMARK]; 	// marker strings to be placed in the spectrum
peak pk[MAXPEAKS];
region reg[MAXREGIONS];
region temp;            	// used temporarily for area measurement
xwindow empwin={"",0,0,0,0,""};
xwindow xwin[MAX_WIN];

// for polynomial relation between datapoint nr and x-value:
float firstx=MAXFLOAT;  	// x values of first and last datapoint
float xref1[MAXREF];    	// lower limits of ranges where ref-peaks are searched in
float xref2[MAXREF];    	// upper limits of ranges where ref-peaks are searched in
float xref[MAXREF];     	// will obtain datapoint nr of max between xref1/2
float yref[MAXREF];     	// this will be the target x-value for that point
float ycom_min=HUGE;
float ycom_max=HUGE;    	// commandline overriding values for ymin_cur, ymax_cur
float xcom_min=HUGE;
float xcom_max=HUGE;    	// commandline overriding values for xmin_cur, xmax_cur
int kref=0;             	// degree of the polynomial
int nref=0;             	// nr of reference points
double itox_coef[3][MAXPOLDEG];
double xtoi_coef[3][MAXPOLDEG];
int nmult=0;			// number of multipliers
int mult[10];			// multiplier
int multpos[10]; 		// position where multiplying starts; entered in
// integer seconds/minutes/Dalton, converted to
// datapoint numbers below

int main(int argc, char **argv) {
   int i,j,k,argptr=1,read_status=TRUE,differentiate=FALSE,iref;
   char optstr[20],*p;
   int dotted_set=FALSE;   // if TRUE, the corresponding flag was set on the cmdline
   int grid_set=FALSE;     // if TRUE, the corresponding flag was set on the cmdline
   int long_set=FALSE;     // if TRUE, the corresponding flag was set on the cmdline
   int mark_set=FALSE;     // if TRUE, the corresponding flag was set on the cmdline
   int region_set=FALSE;   // if TRUE, the corresponding flag was set on the cmdline
   int top_set=FALSE;      // if TRUE, the corresponding flag was set on the cmdline
   int win_set=FALSE;      // if TRUE, the corresponding flag was set on the cmdline
   int y_set=FALSE;        // if TRUE, the corresponding flag was set on the cmdline
   unsigned int c;
   char basename[MEDIUM],winname[MEDIUM]="win",keyword[8];
   extern double P_pola[], P_polb[], P_polc[];

   int nextint(int minval,int maxval) { // kan ik hier eigenlijk niet nextfloat voor gebruiken?
      int i;
      i=atoi(argv[++argptr]);
      argc--;
      if (between(i,minval,maxval)) return(i);
      fprintf(stderr,"Illegal %s option (must be an integer between %d and %d, but is %s)\n",
                      optstr,minval,maxval,argv[argptr]);
      exit(1);
   }

   float nextfloat(float minval,float maxval) {
      float f;
      f=atof(argv[++argptr]);
      argc--;
      if (between(f,minval,maxval)) return(f);
      fprintf(stderr,"Illegal %s option (must be a float between %f and %f but is %s)\n",
                     optstr,minval,maxval,argv[argptr]);
      exit(1);
   }

   if (argc==1)
      usage(argv[0]);

   while (argv[argptr][0]=='-') {// read options
      strcpy(optstr,argv[argptr]+1);
      while(*optstr) {
         switch(*optstr) {
            case 'b':
               button_bar=FALSE;
               break;
            case 'c':
               colorprinter=TRUE;
               break;
            case 'C':
               char_size = nextfloat(1,10);
               break;
            case 'd':
               differentiate=TRUE;
               break;
            case 'e':
               xcom_min=nextfloat(-HUGE,HUGE);
               xcom_max=nextfloat(-HUGE,HUGE);
               break;
            case 'E':
               xcom_min=nextfloat(-HUGE,HUGE);
               ycom_min=nextfloat(-HUGE,HUGE);
               xcom_max=nextfloat(-HUGE,HUGE);
               ycom_max=nextfloat(-HUGE,HUGE);
               break;
            case 'f':
               sm_range=nextint(6,1000);
               break;
            case 'h':
               hatch=TRUE;
               break;
            case 'H':
               hcount=nextint(0,1e6);
               break;
            case 'i':
               interactive=FALSE;
               break;
            case 'n':
               noise_factor=nextfloat(1e-4,1e4);
               break;
            case 'p':
               portrait=TRUE;
               break;
            case 'r':
               disfac=nextfloat(1e-4,1e4);
               break;
            case 'S':
               shift_stru_com=nextint(0,100);
               break;
            case 's':
               read_status=FALSE;
               break;
            case 't':
               topleft=argv[++argptr];
               argc--;
               break;
            case 'l':
               peak_level=nextfloat(-HUGE,HUGE);
               break;
            case 'v':
               verbose=!verbose;
               break;
            case 'w':
               strcpy(winname,argv[++argptr]);
               argc--;
               break;

               // using flag twice leaves them unset, but remembers them to have been set:
            case 'D':
               dotted_set=TRUE;
               dotted_flag=!dotted_flag;
               break;
            case 'G':
               grid_set=  TRUE;
               grid_flag=  !grid_flag;
               break;
            case 'L':
               long_set=  TRUE;
               long_flag=  !long_flag;
               break;
            case 'M':
               mark_set=  TRUE;
               mark_flag=  !mark_flag;
               break;
            case 'R':
               region_set=TRUE;
               region_flag=!region_flag;
               break;
            case 'T':
               top_set=   TRUE;
               top_flag=   !top_flag;
               break;
            case 'W':
               win_set=   TRUE;
               win_flag=   !win_flag;
               break;
            case 'Y':
               y_set=     TRUE;
               y_flag=     !y_flag;
               break;
               // all flags at once
            case 'F':
               sscanf(argv[++argptr],"%x",&c);
               argc--;
               grid_flag=(c&1)>0;
               dotted_flag=(c&2)>0;
               y_flag=(c&4)>0;
               long_flag=(c&8)>0;
               win_flag=(c&16)>0;
               region_flag=(c&32)>0;
               mark_flag=(c&64)>0;
               top_flag=(c&128)>0;
               grid_set=dotted_set=y_set=long_set=
                                            win_set=region_set=mark_set=top_set=TRUE;
               break;
            case 'X':
               if (nmult==10) {
                  fprintf(stderr,"can't handle more than 10 multipliers\n");
                  exit(1);
               }
               multpos[nmult]=nextfloat(1e-6,1e6)*1000;
               mult[nmult]=nextint(0,10000);
               nmult++;
               break;
            case 'x':
               xl=nextfloat(10,1000);
               break;
            case 'y':
               yset=nextint(10,1000);
               break;
            default:
               usage(argv[0]);
               exit(1);
         }
         strcpy(optstr,optstr+1);
      }
      argc--;
      argptr++;
   }
   xlps=xl>0 ? xl : portrait ? 160 : 230;

   // an extra parameter like 1, or 2, or QQ...
   // replaces "data" with data1, or data2, or dataQQ...
   // and      "stat" with stat1, or stat2, or statQQ...
   // etcetera

   if (argc==3)
      strcpy(version,argv[argptr+1]);

   // make filenames
   p=strrchr(argv[0],'/'); // remove path info
   if (p==NULL)
      p=argv[0];
   *basename='/';
   strcpy(basename+1,p);
   filename=argv[argptr];

   sprintf(para,        "%s/%s/par%s",    basename,filename,version);
   if (!(in=fopen(para,"rt"))) {
      strcpy(basename,".");
      sprintf(para,"%s/%s/par%s",basename,filename,version);
      if (!(in=fopen(para,"rt"))) {
         fprintf(stderr,"Parameter file %s not found\n",para);
         exit(1);
      }
   }
   strcpy(global,para);
   strcpy(strrchr(global,'/'),"/../global.par");
   sprintf(real,        "%s/%s/data%s",        basename,filename,version);
   sprintf(imag,        "%s/%s/idata%s",       basename,filename,version);
   sprintf(status,      "%s/%s/stat%s",        basename,filename,version);
   sprintf(listing,     "%s/%s/list%s",        basename,filename,version);
   sprintf(win,         "%s/%s/%s",            basename,filename,winname);
   sprintf(plot_name,   "%s/%s/plot%s",        basename,filename,version);

   plot_id=strchr(plot_name,0); // an id (normally a number) may be copied
   // o id, giving something like
   // "plot /nmr/582/1/plot12"
   scanpar(in);

   // register the spectral type - determined by the name the program was called with
   p=strrchr(argv[0],'/');
   p=p?p+1:argv[0];
   if (!strcmp(p,"nmr"))
      spectype=NMR;
   else
      if (!strcmp(p,"xrd"))
         spectype=XRD;
      else
         if (!strcmp(p,"gc"))
            spectype=GC;
         else
            if (!strcmp(p,"ce"))
               spectype=CE;
            else
               if (!strcmp(p,"ir"))
                  spectype=IR;
               else
                  if (!strcmp(p,"tga"))
                     spectype=TGA;
                  else
                     if (!strcmp(p,"dsc"))
                        spectype=DSC;
                     else
                        if (!strcmp(p,"ms"))
                           spectype=strcmp(datatype,"Mass Spectrum") ? MPS : MS;
                        else
                           if (!strcmp(p,"xrf"))
                              spectype=XRF;

   switch(spectype) {
      case NMR:
         if (!*xname)
            strcpy(xname,"ppm");
         strcpy(altname,"Hz");
         yfac=1e-7;
         bw=32;
         if (!strcmp(pulprog,"apt"))
            plot_both=TRUE;
         break;
      case XRD:
         if (!*xname)
            strcpy(xname,"2@Q");
         strcpy(altname,"pm");
         prec_alt=1;
         break;
      case IR:
         if (!*xname)
            strcpy(xname,"cm^-1");
         strcpy(altname,"@u@m");
         strcpy(yname,"Transmittance");
         prec=0;
         bw=32;
         peak_direction=-1;
         break;
      case GC:
         strcpy(altname,"min");
         prec=*xname=='s' ? 1 : 2; // seconds?
         prec_alt=3-prec;
         break;
      case XRF:
         if (!*xname)
            strcpy(xname,"keV");
         strcpy(altname,"min");
         break;
      case MS:
         sticked=TRUE;
         if (np>MAXPEAKS) {
            fprintf(stderr,"Too many datapoints in MS spectrum. Update MAXPEAKS\n");
            exit(1);
         }
         npk=np; // data contains only non-zero's;
                 // every non-zero will be made a peaktop
                 // better change that laterD */
         np=(int)lastx+10;
         firstx=0;
         lastx=np;
         prec=0;
         bw=4;
         break;
      case MPS: // voor de relatie datapuntnr vs m/e zie archief 5101
         prec=3;
   }

   sprintf(text,"%s %s",filename,solvent);

   if (!(in=fopen(real,spectype==MS || spectype==MPS ? "rt" : "rb"))) {
      fprintf(stderr,"File %s not found\n",real);
      exit(1);
   }

   if (!(spectype==MS || spectype==MPS)) {
      fseek(in,0,SEEK_END);
      np=ftell(in)/sizeof(int);
      fseek(in,0,SEEK_SET);                 // rewind
      if (verbose) {
         fprintf(stderr,"%s...%dnp ",filename,np);
         fflush(stderr);
      }
   }

   switch(spectype) {
      case XRF:
         last_noise=np/2;
         break;
      case MPS:
      case XRD:
         last_noise=np;
   }

   // read data

   y=(float *)malloc(np*sizeof(float));          // y data
   rorg=(float *)malloc(np*sizeof(float));       // save copy for restore
   x=(float *)malloc(np*sizeof(float));          // ri for each datapoint

   iy=(int *)malloc(np*sizeof(int));		// just for reading int data
   // or multiplier for chrom/ms data
   if (spectype==MPS)
      for (i=0;i<np;i++)
         fscanf(in,"%g%d",x+i,iy+i);
   else if (spectype==MS) {
      for (i=0;i<np;i++)
         iy[i]=0;
      rescaled=TRUE; // because find_peaks won't be called
      for (i=0;i<npk;i++) {
         float k;
         fscanf(in,"%d%g",&j,&k);
         pk[i].x=pk[i].i=j;
         pk[i].sign=1;
         pk[i].y=k;
         iy[j]=k;
      }
   } else
      fread(iy,sizeof(int),np,in);

   // check IR datarange: must be between 0 and 1

   // however, this may become a problem if there are regions where
   // there is no light at all, which are therefore very noisy. The
   // negative noise peaks would then also be lifted above 0. See,
   // for example ser685/1.  So for the moment, let's trust the
   // spectrometer.

   // transmittancies >1 can manually be corrected by adjusting yfac in 
   // the par-file

   // spike detection - for now only in real GC data - and very inefficient:
   if (spectype==GC)
      for (i=2;i<np-2;i++) {
         float ymm,ym,y1=iy[i-2],y2=iy[i-1],y3=iy[i],y4=iy[i+1],y5=iy[i+2];
         ym=(y1+y2+y4+y5)/4;
         ymm=MAX(2,abs(y1-y2)+abs(y4-y5));
         if (abs(y3-ym)/ymm>5) {
            iy[i]=ym;
         }
      }

   // y-scale the data and save a backup

   for (i=0;i<np;i++) {
      y[i]=rorg[i]=((float)iy[i])*yfac+yoff;
   }

   // read imaginary data, if any

   if ((in=fopen(imag,"rb"))) {          // if imaginary data are available
      iorg=(float *)malloc(np*sizeof(float));
      fread(iy,sizeof(int),np,in);
      for (i=0;i<np;i++)
         iorg[i]=((float)iy[i])*yfac+yoff;
      if (spectype==IR) { // idata used to subtract air; so check range and
                          //  to absorbance
         for (i=j=0;i<np;i++)
            if (iy[i]<j)
               j=iy[i];
         if (j)
            for (i=0;i<np;i++)
               iy[i]-=j;
         for (i=0;i<np;i++)
            iorg[i]=-log10(((float)iy[i])*yfac+yoff);
      }
   }

   // filter before any x axis referencing.
   // there is a problem here: this happens only in non-interactive runs
   // Should interactive smoothing always be followed by rereferencing?

   if (differentiate)
      for (y[0]=0,i=1;i<np;i++)
         y[i]=rorg[i]-rorg[i-1];
   if (sm_range)
      plsmooth(y,np,sm_range);

   // x-axis referencing
   // for ms spectra, the i-to-x conversion is calcd from the input x-data.
   // For other spectra 4 types of referencing may be applied, depending on
   // what the par file says:
   // 1) The par file has an opol entry (orthogonal polynomial). This means that 
   //    kref and itox_coef have already been set by scanpar.
   //    The orthogonal coefficients will have to be calculated using the xyplot 
   //    utility, with datapointnrs on the x-axis and final x-units on the y-axis
   //    (for the itox-coef values) and vice versa (for the xtoi_coef values).
   // 2) The par file gives firstx and lastx. The x-axis will show the first datapoint 
   //    at x=firstx and the last datapoint at x=lastx.
   // 3) The par file contains ref, followed by the number of reference points nref
   //    In this case the next nref lines in the par file will contain 3 x-values each.
   //    The x-axis will be scaled nref times: at the nth time the maximum peak will be
   //    searched between the second and third x-value using the scaling calculated the
   //    (n-1)th time and the scaling is corrected using a n-1 degree polynomial.
   //    The initial scaling wil be represented by the datapoint number, so the 
   //    second and third x-values on the first line will be datapoint numbers between
   //    which the maximum is to be searched.
   // 1) No referencing. The par file contains neither firstx/lastx nor ref
   //    The x-axis shows the datapoint numbers.
   ///

   // mass profile spectrum: use x-values just read:
   if (spectype==MPS) {
      plpolf((float *)NULL,x,np,6);
      for (i=0;i<=6;i++) {
         itox_coef[0][i]=P_pola[i];
         itox_coef[1][i]=P_polb[i];
         itox_coef[2][i]=P_polc[i];
      }
      kref=6;
      plpolf(x,(float *)NULL,np,6);
      for (i=0;i<=6;i++) {
         xtoi_coef[0][i]=P_pola[i];
         xtoi_coef[1][i]=P_polb[i];
         xtoi_coef[2][i]=P_polc[i];
      }
   } else if (!kref) { // default x-axis scaling is datapoints 0-np, unless
                       // orthogonal polynomials have been read from par:
      xref[0]=0;
      xref[1]=np;
      polf(xref,xref,2,itox_coef);
      polf(xref,xref,2,xtoi_coef);
   }

   if (firstx!=MAXFLOAT) { // firstx/lastx given: these are at the ends of the scale
      if (nref) {
         fprintf(stderr,"Both ref and firstx in par file\n");
         exit(1);
      }
      yref[0]=firstx;
      yref[1]=lastx;
      polf(xref,yref,2,itox_coef);
      polf(yref,xref,2,xtoi_coef);
   } else if (nref) {
      for (iref=1;iref<=nref;iref++)
         setref(iref,xref1[iref],xref2[iref]);
   }

   // peak identification windows

   xwin[0]=empwin;
   if ((in = fopen(win,"rt")) != NULL) {
      while (fscanf(in,"%99[^\t]%f\t%f\t"FVLONG"%*c",
                    xwin[nwin].id,
		    &xwin[nwin].xlo,
		    &xwin[nwin].xhi,
		    xwin[nwin].ident
	 )!=EOF) {
         while ((p=strstr(xwin[nwin].id,"\\n"))) {
            strcpy(p,p+1);
            *p='\n';
         }
         i=xtoi(xwin[nwin].xlo);
         j=xtoi(xwin[nwin].xhi);
         if (i>j) {
            k=i;
            i=j;
            j=k;
         }
         xwin[nwin].ilo=i;
         xwin[nwin].ihi=j;
         if (nwin==MAX_WIN)
            fprintf(stderr,"Too many windows defined\n");
         else
            nwin++;
      }
      fclose(in);
   }

   for (i=0;i<np;i++)
      x[i]=itox(i);     // shifts for each datapoint
   extrema();
   xmin_sav=xmin_phy=itox(0);
   xmax_sav=xmax_phy=itox(np);

   if (spectype==IR)
      ymin_sav=0;

   for (i=0;i<nmult;i++) {
      multpos[i]=xtoi(multpos[i]*.001);
   }

   // read status file

   if (read_status)
      if ((in=fopen(status,"rt"))) {
         i=0;
         while(fscanf(in,"%s\t",keyword)==1) {
            i++;
            if (!strcmp("phase",keyword)) {                                   // phase
               fscanf(in,"%g%g",&phase[0],&phase[1]);
               if (iorg && !nbcor)
                  rephase(0,0,np,0,0);
            } else if (!strcmp("expand",keyword)) {                           // expand
               fscanf(in,"%g%g%g%g",&xmin_sav,&ymin_sav,&xmax_sav,&ymax_sav);
            } else if (!strcmp("thresh",keyword)) {                           // thresh
               fscanf(in,"%g",&peak_level);
            } else if (!strcmp("peakd",keyword))  {                           // peakd
               fscanf(in,noise_factor==0 ? "%g" : "%*g",&noise_factor);
            } else if (!strcmp("negpks",keyword)) {                           // negative peaks
               fscanf(in,"%d",&plot_both);
            } else if (!strcmp("chop",keyword)) {                             // chop
               fscanf(in,"%d",&bw);
            } else if (!strcmp("smrange",keyword)) {                          // smoothing range
               fscanf(in,"%d",&sm_range);
            } else if (!strcmp("pstruct",keyword)) {                          // pstruct
               fscanf(in,"%g",&shift_stru);
            } else if (!strcmp("regiond",keyword)) {                          // regiond
               fscanf(in,"%g",&disfac);
	    } else if (!strcmp("areadec",keyword)) {			      // area decimals
		fscanf(in,"%d",&area_dec);
            } else if (!strcmp("area",keyword)) {                             // area
               fscanf(in,hcount==0 ? "%g" : "%*g",&hcount);
            } else if (!strcmp("pline",keyword)) {                            // pline
               fscanf(in,"%d",&nbcor);
               for (i=0;i<nbcor;i++)
                  fscanf(in,"%d%g",&bcor[i].i,&bcor[i].y);
            } else if (!strcmp("structs",keyword)) {                          // structs
               fscanf(in,"%d",&nstruct);
               for (i=0;i<nstruct;i++)
                  fscanf(in,"%d",structure_nr+i);
            } else if (!strcmp("regions",keyword)) {                          // regions
               fscanf(in,"%d",&nreg);
               for (i=0;i<nreg;i++)
                  fscanf(in,"%d%d",&reg[i].ilo,&reg[i].ihi);
            } else if (!strcmp("markers",keyword)) {                          // markers
               fscanf(in,"%d",&nmark);
               for (i=0;i<nmark;i++) {
                  fscanf(in,"%*c%[^\t]%g%g",marker[i].label,&xp,&marker[i].y);
                  if ((int)xp!=xp)
                     xp=xtoi(xp);
                  marker[i].x=xp+.5;
               }
            } else if (!strcmp("bezier",keyword)) {                           // bezier
               fscanf(in,"%d%g%g%g%g%g%g%g%g",
                      &bezier,&aX,&bX,&cX,&X0,&aY,&bY,&cY,&Y0);
            } else if (!strcmp("alty",keyword)) {                             // alt yunits
               toggle_yunits();
            } else if (!strcmp("yfac",keyword)) {                             // yfac from stat
               fscanf(in,"%g",&yfac);
               yfacstat=yfac;
            } else if (!strcmp("flags",keyword)) {                            // flags
               fscanf(in,"%x",&c);
               if (!grid_set)
                  grid_flag=(c&1)>0;
               if (!dotted_set)
                  dotted_flag=(c&2)>0;
               if (!y_set)
                  y_flag=(c&4)>0;
               if (!long_set)
                  long_flag=(c&8)>0;
               if (!win_set)
                  win_flag=(c&16)>0;
               if (!region_set)
                  region_flag=(c&32)>0;
               if (!mark_set)
                  mark_flag=(c&64)>0;
               if (!top_set)
                  top_flag=(c&128)>0;
            } else
               fprintf(stderr,"\nerror reading stat-file on line %d; keyword was: %s\n",i,keyword);
         }
      }
   if (hcount==0)
      hcount=100;
   if (noise_factor==0)
      noise_factor=10;

   // do all corrections and settings

   xmin_cur=xmin_old=xcom_min==HUGE ? xmin_sav : xcom_min;
   xmax_cur=xmax_old=xcom_max==HUGE ? xmax_sav : xcom_max;
   ymin_cur=ymin_old=ycom_min==HUGE ? ymin_sav : ycom_min;
   ymax_cur=ymax_old=ycom_min==HUGE ? ymax_sav : ycom_max;
   if (shift_stru_com>0) shift_stru=shift_stru_com; // command line overrules
   expand(xmin_cur,ymin_cur,xmax_cur,ymax_cur);

   correct_base();
   if (bezier)
      bezier_correct(-1);
   if (sm_range) plsmooth(y,np,sm_range);
   if (spectype!=MS)
      find_peaks(); // in MS every non-zero is a peak
   if (nreg) {
      for (i=0;i<nreg;i++)
         update_region(&reg[i]);
      normalize();
   }

   if (*(contab+5)) {
      read_ctb();
      find_formula();
   }

   if (!interactive) {
      list();
      plotit(0);
      exit(0);
   }
   init_X();
   exit(0);
}
// $Id$
