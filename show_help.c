#include "SimSpec.h"
void show_help(void) {
   extern int help;
   extern float yl;
   extern Panel_item help_button;
   float xshift=70;

   plpage();
   xv_set(help_button,PANEL_LABEL_STRING,help?"Help":"Draw",0);
   if (!(help=!help)) {
      pldraw();
      return;
   }
   plum(0,yl-5);
   plset(LINESKIP,1.2);
   plformat(.5,-.5,
            "## stands for current number\n"
            "escape: quit special mode\n"
            "\n===phasing===\n"
            "F5 : phase 0+=#\n"
            "F6 : phase 0-=#\n"
            "F7 : phase 1+=#\n"
            "F8 : phase 1-=#\n"
            "\n===scaling/expansion===\n"
            "MS1-drag : expand\n"
            "MS3 : unexpand\n"
            "Up  : blow   #%% (100)\n"
            "Dwn : shrink #%% (100)\n"
            "Lft : left   #%% (100)\n"
            "Rgt : right  #%% (100)\n"
            "r   : round to # xunits\n"
           );
   plum(xshift,yl-5);
   plformat(.5,-.5,
            "===region editing===\n"
            "MS2 : tracking with:\n"
            "d : delete region\n"
            "j : join regions\n"
            "c : connect regions\n"
            "s : split region\n"
            "t : print current x and y(x)\n"
            "SPACE : display ms spectrum\n"
            "\n===toggles=== \n"
            "A : alt xunits\n"
            "Y : alt yunits\n"
            "e : negative peaks\n"

           );
   plotm(xshift*2,yl-5,UP);
   plformat(.5,-.5,
            "===data handling===\n"
            "C : polyline correction\n"
            "c : bezier correction\n"
            "R : find regions discr=# (40)\n"
            "I : integrate manually; #>0: clear\n"
            "m : enter marking mode\n"
            "f : #-point smooth\n"
            "\n===measurement===\n"
            "a : area\n"
            "d : distance\n"
            "\n===settings===\n"
            "B : baseline chop width # points\n"
            "D : display # decimals in regions\n"
            "i : plot every #-th point (#=0)\n"
            "H : nr of hydrogens=#\n"
            "b : baseline space #mm\n"
            "n : noise-factor=#\n"
            "t : peak threshold=# (0: drag it)\n"
            "F : set structure shift to # percent\n"
            "h : set symbol height to #\n"
           );
   plotm(xshift*3,yl-5,UP);
   plformat(.5,-.5,
            "===plot/list===\n"
            "p : plot to plot#\n"
            "P : plot to plot#+plotter\n"
            "l : list\n"
            "z : zoom in\n"
            "\n===saving===\n"
            "S : save status\n"
            "s : save expansion\n"
            "u : unsave expansion\n"
            "<-: undo expansion\n"
            "q : quit\n"
           );
   plset(LINESKIP,2);
}

// $Id$
