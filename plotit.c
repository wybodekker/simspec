#include "SimSpec.h"
void plotit(int to_plotter) {
   extern float base_space,number,char_size,char_height;
   extern float xl,yl,yset,xlps;
   extern char *plot_id,*topleft;
   char plot_command[VLONG];
   extern char plot_name[];
   extern int portrait,colorprinter,colordraw,interactive,rescaled,y_flag;
   extern Menu P_menu;
   float dx,dy;
   base_space=3;
   colordraw=colorprinter;
   char_height=char_size*.6667;
   rescaled=TRUE;
   dx=(y_flag ? 5 : 2)*char_height;	// space needed for y-axis numbers
   dy=(topleft ? 2 : 8)*char_height; 	// space needed under the x-axis
   xl=xlps-dx;				// total width roughly 160 or 230 mm
   yl=yset ? yset : (portrait ? 230 : 160)-dy;

   if (number>0)
      sprintf(plot_id,"%g",number);
   else
      *plot_id=0;
   if (plget(PLOTTER)>0) {
      plmess("");
      xv_destroy(P_menu);
      plend();
   }
   plinit(portrait ? PDF : PDFL,plot_name,A4,dx,dy,"","");
   plset(HEIGHT,char_height);
   plset(DASHUNIT,.3);
   zoom(1/1.5);
   pldraw();
   zoom(1.5);
   plend();
   if (to_plotter) {
      strcpy(plot_command,"lpr ");
      strcat(plot_command,plot_name);
      strcat(plot_command,".pdf");
      system(plot_command);
   }
   if (interactive)
      init_X();
}
// $Id$
