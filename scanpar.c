#include "SimSpec.h"
#include <string.h>
void scanpar(FILE *par)	// get title, firstx, lastx, date, time etc.
{ extern char title[];
   extern char global[];		// global par file, maybe
   extern char dat[];	// date read from parameterfile
   extern char datatype[];	// something like "400 MHz ^1^H-NMR spectrum"
   extern char ionmode[];
   extern char contab[];	// filename of the connection table
   extern char instrument[];	// e.g. "Bruker ARX400"
   extern char solvent[];
   extern char xname[50];
   extern char yname[];
   extern char column[];
   extern char eluent[];
   extern char rettime[];
   extern char program[];
   extern float firstx;	// most left xunits of full data
   extern float lastx;	// most right xunits of full data
   extern float lb,gb;
   extern float lambda;	// X-ray source wavelength
   extern float rate;	//  heating rate DSC/TGA
   extern float mass;	// sample weight for TGA
   extern float sf;	// spectrometer frequency
   extern int np;	// number of datapoints
   extern float irrad,irrad_db;	// irradiation chemical shift and decibels
   extern float acq_time;	// acquisition time
   extern float reprate;	// seconds per datapoint
   extern float yfac;
   extern float yoff;
   extern int nr_scans;	// ireg_right of scans
   extern int split;
   extern char pulprog[];	// pulse program
   extern int kref;
   extern double itox_coef[3][MAXPOLDEG];
   extern double xtoi_coef[3][MAXPOLDEG];

   // for polynomial relation between datapoint nr and x-value:
   extern float xref1[MAXREF];	// lower limit of datapoint nr for finding ref
   extern float xref2[MAXREF];	// upper limit of datapoint nr for finding ref
   extern float yref[MAXREF];	// this will be the target x-value for that point
   extern int nref;		// final nr of reference points

   FILE *alt;			// unit for reading another par
   char line[255];
   char word[10];
   int i,j;

   if ((alt=fopen(global,"rt")))
      scanpar(alt);
   while(fscanf(par,"%s%*c%[^\n]%*c",word,line)!=EOF) {
      if (!strcmp(word,"title"))
         strcpy(title,line);
      else
         if (!strcmp(word,"firstx"))
            sscanf(line,"%g",&firstx);
         else
            if (!strcmp(word,"lastx"))
               sscanf(line,"%g",&lastx);
            else
               if (!strcmp(word,"lb"))
                  sscanf(line,"%g",&lb);
               else
                  if (!strcmp(word,"gb"))
                     sscanf(line,"%g",&gb);
                  else
                     if (!strcmp(word,"lambda"))
                        sscanf(line,"%g",&lambda);
                     else
                        if (!strcmp(word,"rate"))
                           sscanf(line,"%g",&rate);
                        else
                           if (!strcmp(word,"mass"))
                              sscanf(line,"%g",&mass);
                           else
                              if (!strcmp(word,"reprate"))
                                 sscanf(line,"%g",&reprate);
                              else
                                 if (!strcmp(word,"sf"))
                                    sscanf(line,"%g",&sf);
                                 else
                                    if (!strcmp(word,"yfac"))
                                       sscanf(line,"%g",&yfac);
                                    else
                                       if (!strcmp(word,"yoff"))
                                          sscanf(line,"%g",&yoff);
                                       else
                                          if (!strcmp(word,"ns"))
                                             sscanf(line,"%d",&nr_scans);
                                          else
                                             if (!strcmp(word,"split"))
                                                sscanf(line,"%d",&split);
                                             else
                                                if (!strcmp(word,"at"))
                                                   sscanf(line,"%g",&acq_time);
                                                else
                                                   if (!strcmp(word,"instr"))
                                                      sscanf(line,FVLONG,instrument);
                                                   else
                                                      if (!strcmp(word,"xname"))
                                                         sscanf(line,FLONG,xname);
                                                      else
                                                         if (!strcmp(word,"yname"))
                                                            sscanf(line,FMEDIUM,yname);
                                                         else
                                                            if (!strcmp(word,"column"))
                                                               sscanf(line,FVLONG,column);
                                                            else
                                                               if (!strcmp(word,"eluent"))
                                                                  sscanf(line,FVLONG,eluent);
                                                               else
                                                                  if (!strcmp(word,"rettime"))
                                                                     sscanf(line,FMEDIUM,rettime);
                                                                  else
                                                                     if (!strcmp(word,"program"))
                                                                        sscanf(line,FMEDIUM,program);
                                                                     else
                                                                        if (!strcmp(word,"datatyp"))
                                                                           sscanf(line,FLONG,datatype);
                                                                        else
                                                                           if (!strcmp(word,"ionmode"))
                                                                              sscanf(line,FSMALL,ionmode);
                                                                           else
                                                                              if (!strcmp(word,"contab"))
                                                                                 sscanf(line,FSMALL,contab+5);
                                                                              else
                                                                                 if (!strcmp(word,"pulprog"))
                                                                                    sscanf(line,FSMALL,pulprog);
                                                                                 else
                                                                                    if (!strcmp(word,"irrad"))
                                                                                       sscanf(line,"%g%g",&irrad,&irrad_db);
                                                                                    else
                                                                                       if (!strcmp(word,"solvent"))
                                                                                          strcpy(solvent,line);
      if (!strcmp(word,"date"))
         strcpy(dat,line);
      else
         if (!strcmp(word,"npoints"))
            sscanf(line,"%d",&np);
         else
            if (!strcmp(word,"ref")) {
               sscanf(line,"%d",&nref);
               for (i=1;i<=nref;i++)
                  fscanf(par,"%g%g%g",&yref[i],&xref1[i],&xref2[i]);
               yref[0]=0;	// used for first polf only
            } else
               if (!strcmp(word,"opol")) {
                  sscanf(line,"%d",&kref);
                  for (i=0;i<=kref;i++)
                     for (j=0;j<3;j++)
                        fscanf(par,"%lg",&itox_coef[j][i]);
                  for (i=0;i<=kref;i++)
                     for (j=0;j<3;j++)
                        fscanf(par,"%lg",&xtoi_coef[j][i]);
               }
   }
   fclose(par);
   // tijdelijke oplossing om uitzoomen mogelijk te maken:
   // spectype is hier nog niet bekend!
   if (!strcmp(datatype,"Mass Spectrum"))
      lastx=lastx>500?lastx:500;
}
// $Id$
