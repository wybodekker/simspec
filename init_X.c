#include "SimSpec.h"
#define WX 350
#define WY 100

void sel_display(Panel_item item, Event *event) {
   extern int spectype,y_flag, mark_flag, region_flag, win_flag, long_flag,top_flag, dotted_flag, grid_flag;
   int i=xv_get(item,PANEL_VALUE),j=0;

   top_flag=     (i&(1<<j))>>j++;
   mark_flag=    (i&(1<<j))>>j++;
//   if (MAKEREGIONS)
      region_flag=  (i&(1<<j))>>j++;
   win_flag=     (i&(1<<j))>>j++;
   long_flag=    (i&(1<<j))>>j++;
   y_flag=       (i&(1<<j))>>j++;
   dotted_flag=  i&(1<<j++)?TRUE:FALSE;
   grid_flag=    i&(1<<j++)?TRUE:FALSE;
   pldraw();
}

void but_altname(void) {
   extern Panel_item altname_button;
   extern int alt;
   extern char xname[20];	// name of the x-axis unit
   extern char altname[10];	// name of the alternate x-axis unit
   alt=!alt;
   xv_set(altname_button,PANEL_LABEL_STRING,alt?xname:altname,NULL);
   pldraw();
}

void but_zoomout(void) {
   extern int plot_stru;
   if (!plot_stru)
      return;
   zoom(1/1.19);
   pldraw();
}

void but_structure(void) {
   extern Panel_item structure_button;
   extern Panel_item zoomin_button;
   extern Panel_item zoomout_button;
   extern int plot_stru;
   extern int nreg;
   nreg=0;
   plot_stru=!plot_stru;
   xv_set(structure_button,PANEL_LABEL_STRING,plot_stru ? "-" : "+",NULL);
   xv_set(zoomin_button,PANEL_LABEL_STRING,plot_stru ? ">" : " ",NULL);
   xv_set(zoomout_button,PANEL_LABEL_STRING,plot_stru ? "<" : " ",NULL);
   pldraw();
}

void but_w2r(void) { // transfer windows to regions
   extern xwindow xwin[];
   extern region reg[];
   extern int nwin,nreg;
   int i;
   for (i=0;i<nwin;i++) {
      reg[i].ilo=xwin[i].ilo;
      reg[i].ihi=xwin[i].ihi;
      update_region(&reg[i]);
   }
   nreg=nwin;
   pldraw();
}

void but_r2w(void) { // transfer regions to windows and rewrites win file
   extern xwindow xwin[];
   extern region reg[];
   extern int nwin,nreg;
   extern char win[];
   extern FILE *out;
   int i;
   out=fopen(win,"wt");
   for (i=0;i<nreg;i++) {
      xwin[i].ilo=reg[i].ilo;
      xwin[i].ihi=reg[i].ihi;
      xwin[i].xlo=reg[i].xlo;
      xwin[i].xhi=reg[i].xhi;
      strcpy(xwin[i].id,"?");
      strcpy(xwin[i].ident,"unknown");
      fprintf(out,"?\t%g\t%g\tunknown\n",xwin[i].xlo,xwin[i].xhi);
   }
   nwin=nreg;
   pldraw();
   plmess("rewrote %s",win);
}

void but_zoomin(void) {
   extern int plot_stru;
   if (!plot_stru)
      return;
   zoom(1.19);
   pldraw();
}

void but_areatype(void) {
   extern Panel_item area_button;
   extern int area_full;
   area_full=!area_full;
   xv_set(area_button,PANEL_LABEL_STRING,area_full?"Corr":"Full",NULL);
   pldraw();
}

void but_diff(void) {
   int i;
   extern int np,sm_range,interactive;
   extern float *y,*rorg;
   for (y[0]=0,i=1;i<np;i++)
      y[i]=rorg[i]-rorg[i-1];
   if (sm_range)
      plsmooth(y,np,sm_range);
   extrema();
   if (interactive)
      find_peaks();
   pldraw();
}

void but_ref(void) {
   extern float xref[MAXREF];	// will obtain datapoint nr of max between xref1/2
   extern float ymin_cur,ymax_cur;
   extern float xmin_sav,xmax_sav;
   extern float *x;
   extern int np,nref,mode;
   extern double itox_coef[3][MAXPOLDEG];
   extern double xtoi_coef[3][MAXPOLDEG];
   int i;
   nref=1;
   mode=REFERENCE;
   xref[0]=0;
   xref[1]=np;
   polf(xref,xref,2,itox_coef);
   polf(xref,xref,2,xtoi_coef);
   for (i=0;i<np;i++)
      x[i]=i;	// shifts for each datapoint
   xmin_sav=0;
   xmax_sav=np;
   expand(0,ymin_cur,np,ymax_cur);
   pldraw();
}

void init_X() {
   extern Panel P_panel;
   extern Panel_item altname_button;
   extern Panel_item diff_button;
   extern Panel_item area_button;
   extern Panel_item zoomin_button;
   extern Panel_item ref_button;
   extern Panel_item w2r_button;
   extern Panel_item r2w_button;
   extern Panel_item structure_button;
   extern Panel_item zoomout_button;
   extern Panel_item help_button;
   extern char altname[10];
   extern char *filename;
   extern float xl,yl,xmin_cur,ymin_cur,xmax_cur,ymax_cur,char_size,char_height;

   // extern Canvas P_canvas;
   // extern Menu P_menu;

   extern int plot_stru,spectype;
   extern int y_flag,top_flag,region_flag,win_flag,long_flag,mark_flag,dotted_flag,grid_flag;
   extern int button_bar;
   extern float base_space,yset;
   extern int colordraw,nat,topleft;
   float dx,dy;
   base_space=6;
   colordraw=TRUE;
   char_height=char_size;
   dx=4*char_height;      		// space needed for y-axis numbers
   xl=WX-dx;                            // total width roughly 160 or 230 mm
   dy=(topleft ? 2 : 7)*char_height; 	// space needed under the x-axis
   yl=yset ? yset : WY-dy;

   plinit(X,filename,
          xl+dx+char_height+1,yl+dy+char_height+1, // char_height+1 for numbers protruding to right
          // and for numbers above top
          dx,dy,
          "",""
         );
   plset(HEIGHT,char_height);
   plset(LINESKIP,char_height/2);
   plset(DASHUNIT,.6);

   expand(xmin_cur,ymin_cur,xmax_cur,ymax_cur);

   if (button_bar) {
      help_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"Help",
                   PANEL_NOTIFY_PROC,show_help,
                   NULL);

//      if (MAKEREGIONS)
         xv_create(P_panel,PANEL_TOGGLE,
                   PANEL_CHOICE_STRINGS,   "Top","Mark","Reg","Win", "LongId", "Y-axis", "Dotted", "Grid", NULL,
                   PANEL_NOTIFY_PROC,      sel_display,
                   PANEL_VALUE,    top_flag+
                   mark_flag*2+
                   region_flag*4+
                   win_flag*8+
                   long_flag*16+
                   y_flag*32+
                   dotted_flag*64+
                   grid_flag*128,
                   NULL);
//      else
//         xv_create(P_panel,PANEL_TOGGLE,
//                   PANEL_CHOICE_STRINGS,   "Top","Mark","Win","LongId","Y-axis", "Dotted", "Grid", NULL,
//                   PANEL_NOTIFY_PROC,      sel_display,
//                   PANEL_VALUE,    top_flag+
//                   mark_flag*2+
//                   win_flag*8+
//                   long_flag*16+
//                   y_flag*32+
//                   dotted_flag*64+
//                   grid_flag*128,
//                   NULL);
//
      area_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"Corr",
                   PANEL_NOTIFY_PROC,but_areatype,
                   NULL);

      altname_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,altname,
                   PANEL_NOTIFY_PROC,but_altname,
                   NULL);

      diff_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"Diff",
                   PANEL_NOTIFY_PROC,but_diff,
                   NULL);

      ref_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"Reference",
                   PANEL_NOTIFY_PROC,but_ref,
                   NULL);

      if (nat) {
         zoomout_button=
            xv_create(P_panel,PANEL_BUTTON,
                      PANEL_LABEL_STRING,"<",
                      PANEL_NOTIFY_PROC,but_zoomout,
                      NULL);

         structure_button=
            xv_create(P_panel,PANEL_BUTTON,
                      PANEL_LABEL_STRING,plot_stru ? "-" : "+",
                      PANEL_NOTIFY_PROC,but_structure,
                      NULL);

         zoomin_button=
            xv_create(P_panel,PANEL_BUTTON,
                      PANEL_LABEL_STRING,">",
                      PANEL_NOTIFY_PROC,but_zoomin,
                      NULL);
      }

      w2r_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"W->R",
                   PANEL_NOTIFY_PROC,but_w2r,
                   NULL);

      r2w_button=
         xv_create(P_panel,PANEL_BUTTON,
                   PANEL_LABEL_STRING,"R->W",
                   PANEL_NOTIFY_PROC,but_r2w,
                   NULL);


      // create_menu();
      // als je dit laat lopen zie je geen menu, en na herhaald plotten volgt een segfault
      // xv_set(canvas_paint_window(P_canvas),
      // WIN_CLIENT_DATA, P_menu,
      // NULL);
   }

   plloop();
}
// $Id$
