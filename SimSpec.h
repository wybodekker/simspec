#include <stdio.h>
#define linux 1
#include <simplot.h>

#define FOR_ALL_ATOMS   for (i=0;i<nat;i++)

/* string lengths */
#define SMALL 10
#define MEDIUM 25
#define LONG 50
#define VLONG 100

/* formats for reading the string lengths */
#define FSMALL	"%9[^\n]"
#define FMEDIUM	"%24[^\n]"
#define FLONG	"%49[^\n]"
#define FVLONG	"%99[^\n]"


#define MAXPEAKS        900
#define MAX_WIN         500
#define MAXREGIONS      100
#define MAXBCOR         100
#define MAXNMARK	100
#define MAX_LABEL_LEN	50
#define MAXPOLDEG	10
#define MAXREF		15

#define NONE            0       /* no mode is expected for MS_LEFT_RELEASED */
#define HSHIFT          1       /* value of atom label when marking with H-shifts */
#define CSHIFT          2       /* value of atom label when marking with C-shifts */
#define NUMBER          3       /* value of atom label when marking with atom number */
#define ATOM		atom[i]

#define MAXCON          6       /* connections per atom */
typedef char str8[8];
typedef char str16[16];
typedef struct {
	str8    sym;            /* symbols for atoms; longest is El_n */
	int	charge;		/* charge on the atom */
	float   x,y; 	        /* x,y for each atom */
	float	dx_super;	/* x-shift in mm for superscripts */
	int	nh;             /* no. of connected H's */
	int     selected;       /* flag for atoms being selected or not */
	int 	visible;	/* flag for atomic symbols visible or not */
	int 	CorH;		/* TRUE if it is a C or an H atom */
	int     ncon;           /* no. of connections per atom */
	int     con[MAXCON];    /* atom nrs where atoms are connected to */
	int     order[MAXCON];  /* bond orders of the connections */
	str16   proton;         /* proton chemical shifts */
	str8    other;          /* other (C, P, F...) chemical shifts */
} AT;
#define EXPANDING       1
#define EDITING         2	/* mode for region editing */
#define AREA            3	/* measure an area */
#define BCOR            4	/* do manual baseline correction */
#define THRESH          5	/* set peak picking threshold */
#define INTEGRATE       6	/* integrate manually */
#define DISTANCE	7	/* measure peak distances */
#define MARKING		8	/* marking mode */
#define BEZIER		9	/* bezier mode */
#define REFERENCE 	10	/* reference mode */

#define BW		32

#define	NMR	1	/* Nuclear Magnetic Resonance Spectrum */
#define	XRD	2	/* X-Ray Diffraction Spectrum */
#define	GC	3	/* Gas Chromatogram */
#define	XRF	4	/* X-Ray Fluorescence Spectrum */
#define	IR	5	/* Infrared Spectrum */
#define	MS	6	/* Mass Spectrum */
#define	CE	7	/* Capillary Electrophoresis */
#define	MPS	9	/* Mass Profile Spectrum */
#define DSC	10	/* Differential Scanning Calorimetry curve */
#define TGA	11	/* ThermoGravimetric Analysis Curve */
#define MAKEREGIONS	(spectype==NMR||spectype==GC||spectype==CE||spectype==TGA)

#ifndef MAX
#define MAX(a,b)  ((a>b) ? a : b)
#endif
#ifndef MIN
#define MIN(a,b)  ((a<b) ? a : b)
#endif
#ifndef TRUE
#define TRUE      1
#endif
#ifndef FALSE
#define FALSE     0
#endif

typedef struct {
  float r,i;
} complex;

typedef struct {
  char id[VLONG];	/* short identifier for the window (used for peak marking */
  float xlo,xhi;	/* range */
  int ilo,ihi;		/* datapoint range of the window */
  char ident[VLONG];	/* name of the peak if it falls in the window */
} xwindow;

typedef struct {
  float x;		/* position in user units */
  float y;		/* height */
  float ycor;		/* corrected height, calcd in find_regions */
  int i;		/* datapoint number (can be calcd from x) */
  char f;		/* flag; set by peak_mark; if FALSE: not marked */
  int sign; 		/* 1 for positive, -1 for negative peak */
  int iwin; 		/* window number where this peak is in */
} peak;

typedef struct {
  int ilo;       	/* datapoint number of left limit */
  int ihi;       	/* datapoint number of right limit */
  int ipk1;		/* peak number of first peak in this region */
  int ipkn;		/* peak number of last peak in this region */
  float xlo;    	/* lower limit of region in xunits */
  float ylo;    	/* mean y at xl */
  float xhi;    	/* high limit of region in xunits */
  float yhi;    	/* mean y at xr */
  float area;  		/* area over xl,0 to xr,0 */
  float acor;  		/* area over xl,yl to xr,yr */
} region;

typedef struct {
  char label[MAX_LABEL_LEN+1];
  int x;                // store x as datapoint nr, otherwise markers would shift on re-referencing
  float y;
} label;

typedef struct {
  int i;        	/* datapoint number of correction point */
  float y;     	/* mean y there */
} base_point;

void	bell(int key);
void	bezier_correct(int fac);
void	check_phase(void);
float	chop_mean(int i);
float	chop_range(int k);
void	clear_number(void);
int	cmp_peak(peak *a,peak *b);
int	cmp_region(region *a,region *b);
void	connect_nearest_regions(float x);
void	correct_base(void);
void	create_menu(void);
void	delete_current_region(float x);
void	delete_region(int n);
void	draw_part(float xmin,float xmax,float xlen,float offset);
void	ev_area(float xpointer,float ypointer,int key);
void	ev_bcor(float xpointer,float ypointer,int key);
void	ev_bezier(float xpointer,float ypointer,int key);
void	ev_distance(float xpointer,float ypointer,int key);
void	ev_editing(float xpointer,float ypointer,int key);
void	ev_expanding(float xpointer,float ypointer,int key);
void	ev_integrate(float xpointer,float ypointer,int key);
void	ev_reference(float xpointer,float ypointer,int key);
void	ev_marking(float xpointer,float ypointer,int key);
void	ev_thresh(float xpointer,float ypointer,int key);
void	expand(float xmi,float ymi,float xma,float yma);
void	extrema(void);
void	find_nearest_regions(float x);
void	find_peaks(void);
void	find_regions(void);
void	finish_base_corr(void);
void	init_X(void);
void	init_base_corr(void);
void	integrate(void);
void	integrate_clear(void);
float	itox(int i);
void	join_nearest_regions(float x);
void	list(void);
void	mode_area(void);
void	mode_bcor(void);
void	mode_bezier(void);
void	mode_distance(void);
void	mode_integrate(void);
void	mode_marking(void);
void	mode_thresh(void);
int	nearest_peak(float shift);
void	normalize(void);
int	peak_find(float (*p)(int fx));
void	peak_init(int ifirst,int lst,float rnoise,int ifact);
void	peak_mark(peak *pk,int n,int idel,float ydel);
float	peakfunc(int i);
void	pldraw(void);
void	plot_hairs(float xp, float yp,int hor,int vert);
void	plot_bezier(void);
void	plot_marker(int n);
void	plot_to_file(void);
void	plot_to_printer(void);
void	plotit(int to_plotter);
int	pointer_in_range(float xpointer, float ypointer);
void	polf(float *x,float *y,int n,double c[][MAXPOLDEG]);
float	polv(float x,double c[][MAXPOLDEG]);
void	print_peak(int i);
void	quit(void);
void	rephase(int iphase,int i1,int i2,float dphase,int sig);
void	save_expansion(void);
void	save_status(void);
void	scanpar(FILE *par);
void	sel_display(Panel_item item, Event *event);
void	setref(int i, float x1, float x2);
void	show_help(void);
void	smooth(void);
void	split_region(float x);
void	textblock(char *format,...);
void	toggle_yunits(void);
void	toggles(Panel_item item, Event *event);
void	trace(float xp,float yp);
void	undo_expansion(void);
void	unsave_expansion(void);
void	update_region(region *reg);
void	usage(char *message);
float	xtoa(float x);
int	xtoi(float x);
void	zoom(float factor);

void read_ctb(void);
void find_formula(void);
void center(void);
void pline(float x1, float y1, float x2, float y2, int n, float d);
int nearest_atom(float xx,float yy);
void plot_formula(void);
// $Id$
