/* __________ peak_init __________
   initializes peak: the function p(iCur) will be searched for peaks between 
   p(ifirst) and p(lst). 
   rnoise is the discrimination threshold for peak detection. 
   ifact is the factor (normally +1 or -1) by which the data are 
   multiplied temporarily befor being used. if ifact=-1, valleys will 
   be returned instead of tops
*/
int iCur,iLast,iFac;
float Thresh;
void peak_init(int ifirst,int lst,float rnoise,int ifact)
{ iCur = ifirst;
  iLast = lst;
  Thresh = rnoise;
  iFac = ifact;
}

/* __________ peak_find __________
   each call of peak delivers the next peak-position in the function p
   the routine is initialized by peak_init.
   if no peak is found, itop : =  0
*/
int peak_find(float (*p)(int fx))
{ int itop;
  float val,vmax,vmin;
  if (iCur>iLast) { return 0; } 	/* return with zero if out of data */
  itop = iCur;
  val = iFac*p(iCur);
  vmax=val;
L20:
  if (val<vmax) goto L40;
  vmax = val;				/* going up; remember maximum */
  itop = iCur;
L30:
  iCur++;				/* get next point */
  if (iCur>iLast) return itop;		/* return if out of data */
  val=iFac*p(iCur);
  goto L20;				/* go on climbing the top */
L40:
  if (vmax-val<=Thresh) goto L30;	/* peak goes down now, but if it's
                                            only noise, then resume at 30 */
L50:
  vmin = val;				/* as peak is really going down now,
                                           we must continually remember the
                                           lowest point */
L60:
  iCur++;				/* get next point */
  if (iCur>iLast) return itop;		/* (return if out of data) */
  val = iFac*p(iCur);
  if (val<vmin) goto L50;
  if (val-vmin<=Thresh) goto L60;	/* line goes up again, but if it's
                                           only noise then resume at 60 */
  return itop;				/* line really goes up now, so this
                                           is the end of the peak */
}
// $Id$
