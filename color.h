/* colors */
#ifdef PRIMARY

#define	color plcolor
#define fcolor plfcolor
#define Normal_color        Black
#define Background_color    White
#define Window_color        Yellow
#define Id_color	    Red
#define Marker_color        Red
#define Threshold_color     LightCyan
#define Region_color        Green
#define Peaktop_color       Cyan
#define Hair_color          Magenta
#define Bezier_color        Black
#define Bar_color           Gray80

#else

#define	color if (colordraw) plcolor
#define fcolor if (colordraw) plfcolor
#define Normal_color        Black
#define Background_color    LightYellow
#define Window_color        Pink
#define Id_color	    Red
#define Marker_color        Blue
#define Threshold_color     PaleTurquoise
#define Region_color        DarkGreen
#define Peaktop_color       Blue
#define Hair_color          Magenta
#define Bezier_color        Yellow
#define Bar_color           Gray80

#endif

// $Id$
