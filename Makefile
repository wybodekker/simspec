# $Id$
PROG		= SimSpec
LIBDIR		= -L. -L/usr/local/lib -L/usr/X11R6/lib -L/usr/lib -L/usr/openwin/lib
LIBS            = -l$(PROG) -lsimplot -lxview -lolgx -lX11 -lm
INCLUDE		= -I$(HOME)/include -I/usr/openwin/include -I/local/include 
DBXFLAGS	= -g
CFLAGS  	= -g -Wall $(DBXFLAGS) -Dlinux $(INCLUDE)
CPPFLAGS   	= -g -Dlinux -Wall $(DBXFLAGS) $(INCLUDE)
LDFLAGS		= $(LIBDIR) $(LIBS)

include Objects

$(PROG): lib$(PROG).a $(PROG).o plevent.o;	cc -o $@ $(PROG).o plevent.o $(LDFLAGS)
lib$(PROG).a: $(OBJ)
	ar rv lib$(PROG).a $?
	ranlib lib$(PROG).a

jcamp:		jcamp.o; 	$(CC) -o $@ jcamp.o $(LDFLAGS)
t:		t.o; 		$(CC) -o $@ t.o $(LDFLAGS)
clean:		;		rm -f *.o *~ *.bak core libSimSpec.a SimSpec
install:	SimSpec;	strip $(PROG); mv -f $(PROG) $(HOME)/bin/$(PROG)
depend:
	makedepend -m $(INCLUDE)  *.c 2>&1 #| grep -v simplot.h
# DO NOT DELETE

SimSpec.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
SimSpec.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
SimSpec.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
SimSpec.o: /usr/include/bits/types.h /usr/include/libio.h
SimSpec.o: /usr/include/_G_config.h /usr/include/wchar.h
SimSpec.o: /usr/include/bits/wchar.h /usr/include/gconv.h
SimSpec.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
SimSpec.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
SimSpec.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
SimSpec.o: /usr/include/time.h /usr/include/X11/X.h
SimSpec.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
SimSpec.o: /usr/openwin/include/xview/xview.h
SimSpec.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
SimSpec.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
SimSpec.o: /usr/openwin/include/pixrect/pixrect.h
SimSpec.o: /usr/openwin/include/pixrect/pr_planegroups.h
SimSpec.o: /usr/openwin/include/pixrect/pr_util.h
SimSpec.o: /usr/openwin/include/pixrect/memvar.h
SimSpec.o: /usr/openwin/include/pixrect/pixfont.h
SimSpec.o: /usr/openwin/include/pixrect/traprop.h
SimSpec.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
SimSpec.o: /usr/openwin/include/xview/xv_c_types.h
SimSpec.o: /usr/openwin/include/xview/generic.h
SimSpec.o: /usr/openwin/include/xview/pkg_public.h
SimSpec.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
SimSpec.o: /usr/openwin/include/xview/base.h /usr/include/string.h
SimSpec.o: /usr/include/malloc.h /usr/include/sys/param.h
SimSpec.o: /usr/include/limits.h
SimSpec.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
SimSpec.o: /usr/include/linux/limits.h /usr/include/linux/param.h
SimSpec.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
SimSpec.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
SimSpec.o: /usr/include/bits/resource.h /usr/include/bits/time.h
SimSpec.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
SimSpec.o: /usr/include/sys/time.h /usr/include/sys/select.h
SimSpec.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
SimSpec.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
SimSpec.o: /usr/openwin/include/xview/xv_error.h
SimSpec.o: /usr/openwin/include/xview/sun.h
SimSpec.o: /usr/openwin/include/xview/server.h
SimSpec.o: /usr/openwin/include/xview/screen.h
SimSpec.o: /usr/openwin/include/xview/pixwin.h
SimSpec.o: /usr/openwin/include/xview/rect.h
SimSpec.o: /usr/openwin/include/xview/rectlist.h
SimSpec.o: /usr/openwin/include/xview/win_input.h
SimSpec.o: /usr/openwin/include/xview/win_event.h
SimSpec.o: /usr/openwin/include/xview/xv_version.h
SimSpec.o: /usr/openwin/include/xview/icon.h
SimSpec.o: /usr/openwin/include/xview/window.h
SimSpec.o: /usr/openwin/include/xview/drawable.h
SimSpec.o: /usr/openwin/include/xview/attrol.h
SimSpec.o: /usr/openwin/include/xview/svrimage.h
SimSpec.o: /usr/openwin/include/xview/frame.h
SimSpec.o: /usr/openwin/include/xview/openmenu.h
SimSpec.o: /usr/openwin/include/xview/canvas.h
SimSpec.o: /usr/openwin/include/xview/openwin.h
SimSpec.o: /usr/openwin/include/xview/panel.h
SimSpec.o: /usr/openwin/include/xview/font.h
SimSpec.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
SimSpec.o: /usr/include/math.h /usr/include/bits/huge_val.h
SimSpec.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
SimSpec.o: /usr/include/values.h
SimSpec.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
SimSpec.o: /usr/include/ctype.h /usr/include/endian.h
SimSpec.o: /usr/include/bits/endian.h
bell.o: /usr/include/stdio.h /usr/include/features.h /usr/include/sys/cdefs.h
bell.o: /usr/include/gnu/stubs.h
bell.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
bell.o: /usr/include/bits/types.h /usr/include/libio.h
bell.o: /usr/include/_G_config.h /usr/include/wchar.h
bell.o: /usr/include/bits/wchar.h /usr/include/gconv.h
bell.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
bell.o: /usr/include/bits/stdio_lim.h
between.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
between.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
between.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
between.o: /usr/include/bits/types.h /usr/include/libio.h
between.o: /usr/include/_G_config.h /usr/include/wchar.h
between.o: /usr/include/bits/wchar.h /usr/include/gconv.h
between.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
between.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
between.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
between.o: /usr/include/time.h /usr/include/X11/X.h
between.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
between.o: /usr/openwin/include/xview/xview.h
between.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
between.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
between.o: /usr/openwin/include/pixrect/pixrect.h
between.o: /usr/openwin/include/pixrect/pr_planegroups.h
between.o: /usr/openwin/include/pixrect/pr_util.h
between.o: /usr/openwin/include/pixrect/memvar.h
between.o: /usr/openwin/include/pixrect/pixfont.h
between.o: /usr/openwin/include/pixrect/traprop.h
between.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
between.o: /usr/openwin/include/xview/xv_c_types.h
between.o: /usr/openwin/include/xview/generic.h
between.o: /usr/openwin/include/xview/pkg_public.h
between.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
between.o: /usr/openwin/include/xview/base.h /usr/include/string.h
between.o: /usr/include/malloc.h /usr/include/sys/param.h
between.o: /usr/include/limits.h
between.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
between.o: /usr/include/linux/limits.h /usr/include/linux/param.h
between.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
between.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
between.o: /usr/include/bits/resource.h /usr/include/bits/time.h
between.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
between.o: /usr/include/sys/time.h /usr/include/sys/select.h
between.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
between.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
between.o: /usr/openwin/include/xview/xv_error.h
between.o: /usr/openwin/include/xview/sun.h
between.o: /usr/openwin/include/xview/server.h
between.o: /usr/openwin/include/xview/screen.h
between.o: /usr/openwin/include/xview/pixwin.h
between.o: /usr/openwin/include/xview/rect.h
between.o: /usr/openwin/include/xview/rectlist.h
between.o: /usr/openwin/include/xview/win_input.h
between.o: /usr/openwin/include/xview/win_event.h
between.o: /usr/openwin/include/xview/xv_version.h
between.o: /usr/openwin/include/xview/icon.h
between.o: /usr/openwin/include/xview/window.h
between.o: /usr/openwin/include/xview/drawable.h
between.o: /usr/openwin/include/xview/attrol.h
between.o: /usr/openwin/include/xview/svrimage.h
between.o: /usr/openwin/include/xview/frame.h
between.o: /usr/openwin/include/xview/openmenu.h
between.o: /usr/openwin/include/xview/canvas.h
between.o: /usr/openwin/include/xview/openwin.h
between.o: /usr/openwin/include/xview/panel.h
between.o: /usr/openwin/include/xview/font.h
between.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
between.o: /usr/include/math.h /usr/include/bits/huge_val.h
between.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
between.o: /usr/include/values.h
between.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
bezier_correct.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
bezier_correct.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
bezier_correct.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
bezier_correct.o: /usr/include/bits/types.h /usr/include/libio.h
bezier_correct.o: /usr/include/_G_config.h /usr/include/wchar.h
bezier_correct.o: /usr/include/bits/wchar.h /usr/include/gconv.h
bezier_correct.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
bezier_correct.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
bezier_correct.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
bezier_correct.o: /usr/include/time.h /usr/include/X11/X.h
bezier_correct.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
bezier_correct.o: /usr/openwin/include/xview/xview.h
bezier_correct.o: /usr/openwin/include/xview/xview_xvin.h
bezier_correct.o: /usr/include/signal.h /usr/include/bits/sigset.h
bezier_correct.o: /usr/include/bits/signum.h
bezier_correct.o: /usr/openwin/include/pixrect/pixrect.h
bezier_correct.o: /usr/openwin/include/pixrect/pr_planegroups.h
bezier_correct.o: /usr/openwin/include/pixrect/pr_util.h
bezier_correct.o: /usr/openwin/include/pixrect/memvar.h
bezier_correct.o: /usr/openwin/include/pixrect/pixfont.h
bezier_correct.o: /usr/openwin/include/pixrect/traprop.h
bezier_correct.o: /usr/openwin/include/pixrect/pr_line.h
bezier_correct.o: /usr/include/stdlib.h
bezier_correct.o: /usr/openwin/include/xview/xv_c_types.h
bezier_correct.o: /usr/openwin/include/xview/generic.h
bezier_correct.o: /usr/openwin/include/xview/pkg_public.h
bezier_correct.o: /usr/openwin/include/xview/pkg.h
bezier_correct.o: /usr/openwin/include/xview/attr.h
bezier_correct.o: /usr/openwin/include/xview/base.h /usr/include/string.h
bezier_correct.o: /usr/include/malloc.h /usr/include/sys/param.h
bezier_correct.o: /usr/include/limits.h
bezier_correct.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
bezier_correct.o: /usr/include/linux/limits.h /usr/include/linux/param.h
bezier_correct.o: /usr/include/asm/param.h
bezier_correct.o: /usr/openwin/include/xview/notify.h /usr/include/sys/wait.h
bezier_correct.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
bezier_correct.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
bezier_correct.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
bezier_correct.o: /usr/include/sys/select.h /usr/include/bits/select.h
bezier_correct.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
bezier_correct.o: /usr/include/asm/sigcontext.h
bezier_correct.o: /usr/openwin/include/xview/xv_error.h
bezier_correct.o: /usr/openwin/include/xview/sun.h
bezier_correct.o: /usr/openwin/include/xview/server.h
bezier_correct.o: /usr/openwin/include/xview/screen.h
bezier_correct.o: /usr/openwin/include/xview/pixwin.h
bezier_correct.o: /usr/openwin/include/xview/rect.h
bezier_correct.o: /usr/openwin/include/xview/rectlist.h
bezier_correct.o: /usr/openwin/include/xview/win_input.h
bezier_correct.o: /usr/openwin/include/xview/win_event.h
bezier_correct.o: /usr/openwin/include/xview/xv_version.h
bezier_correct.o: /usr/openwin/include/xview/icon.h
bezier_correct.o: /usr/openwin/include/xview/window.h
bezier_correct.o: /usr/openwin/include/xview/drawable.h
bezier_correct.o: /usr/openwin/include/xview/attrol.h
bezier_correct.o: /usr/openwin/include/xview/svrimage.h
bezier_correct.o: /usr/openwin/include/xview/frame.h
bezier_correct.o: /usr/openwin/include/xview/openmenu.h
bezier_correct.o: /usr/openwin/include/xview/canvas.h
bezier_correct.o: /usr/openwin/include/xview/openwin.h
bezier_correct.o: /usr/openwin/include/xview/panel.h
bezier_correct.o: /usr/openwin/include/xview/font.h
bezier_correct.o: /usr/openwin/include/xview/xv_xrect.h
bezier_correct.o: /local/include/simpltsy.h /usr/include/math.h
bezier_correct.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
bezier_correct.o: /usr/include/bits/mathcalls.h /usr/include/values.h
bezier_correct.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
check_phase.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
check_phase.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
check_phase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
check_phase.o: /usr/include/bits/types.h /usr/include/libio.h
check_phase.o: /usr/include/_G_config.h /usr/include/wchar.h
check_phase.o: /usr/include/bits/wchar.h /usr/include/gconv.h
check_phase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
check_phase.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
check_phase.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
check_phase.o: /usr/include/time.h /usr/include/X11/X.h
check_phase.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
check_phase.o: /usr/openwin/include/xview/xview.h
check_phase.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
check_phase.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
check_phase.o: /usr/openwin/include/pixrect/pixrect.h
check_phase.o: /usr/openwin/include/pixrect/pr_planegroups.h
check_phase.o: /usr/openwin/include/pixrect/pr_util.h
check_phase.o: /usr/openwin/include/pixrect/memvar.h
check_phase.o: /usr/openwin/include/pixrect/pixfont.h
check_phase.o: /usr/openwin/include/pixrect/traprop.h
check_phase.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
check_phase.o: /usr/openwin/include/xview/xv_c_types.h
check_phase.o: /usr/openwin/include/xview/generic.h
check_phase.o: /usr/openwin/include/xview/pkg_public.h
check_phase.o: /usr/openwin/include/xview/pkg.h
check_phase.o: /usr/openwin/include/xview/attr.h
check_phase.o: /usr/openwin/include/xview/base.h /usr/include/string.h
check_phase.o: /usr/include/malloc.h /usr/include/sys/param.h
check_phase.o: /usr/include/limits.h
check_phase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
check_phase.o: /usr/include/linux/limits.h /usr/include/linux/param.h
check_phase.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
check_phase.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
check_phase.o: /usr/include/bits/resource.h /usr/include/bits/time.h
check_phase.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
check_phase.o: /usr/include/sys/time.h /usr/include/sys/select.h
check_phase.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
check_phase.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
check_phase.o: /usr/openwin/include/xview/xv_error.h
check_phase.o: /usr/openwin/include/xview/sun.h
check_phase.o: /usr/openwin/include/xview/server.h
check_phase.o: /usr/openwin/include/xview/screen.h
check_phase.o: /usr/openwin/include/xview/pixwin.h
check_phase.o: /usr/openwin/include/xview/rect.h
check_phase.o: /usr/openwin/include/xview/rectlist.h
check_phase.o: /usr/openwin/include/xview/win_input.h
check_phase.o: /usr/openwin/include/xview/win_event.h
check_phase.o: /usr/openwin/include/xview/xv_version.h
check_phase.o: /usr/openwin/include/xview/icon.h
check_phase.o: /usr/openwin/include/xview/window.h
check_phase.o: /usr/openwin/include/xview/drawable.h
check_phase.o: /usr/openwin/include/xview/attrol.h
check_phase.o: /usr/openwin/include/xview/svrimage.h
check_phase.o: /usr/openwin/include/xview/frame.h
check_phase.o: /usr/openwin/include/xview/openmenu.h
check_phase.o: /usr/openwin/include/xview/canvas.h
check_phase.o: /usr/openwin/include/xview/openwin.h
check_phase.o: /usr/openwin/include/xview/panel.h
check_phase.o: /usr/openwin/include/xview/font.h
check_phase.o: /usr/openwin/include/xview/xv_xrect.h
check_phase.o: /local/include/simpltsy.h /usr/include/math.h
check_phase.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
check_phase.o: /usr/include/bits/mathcalls.h /usr/include/values.h
check_phase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
chop_mean.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
chop_mean.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
chop_mean.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
chop_mean.o: /usr/include/bits/types.h /usr/include/libio.h
chop_mean.o: /usr/include/_G_config.h /usr/include/wchar.h
chop_mean.o: /usr/include/bits/wchar.h /usr/include/gconv.h
chop_mean.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
chop_mean.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
chop_mean.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
chop_mean.o: /usr/include/time.h /usr/include/X11/X.h
chop_mean.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
chop_mean.o: /usr/openwin/include/xview/xview.h
chop_mean.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
chop_mean.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
chop_mean.o: /usr/openwin/include/pixrect/pixrect.h
chop_mean.o: /usr/openwin/include/pixrect/pr_planegroups.h
chop_mean.o: /usr/openwin/include/pixrect/pr_util.h
chop_mean.o: /usr/openwin/include/pixrect/memvar.h
chop_mean.o: /usr/openwin/include/pixrect/pixfont.h
chop_mean.o: /usr/openwin/include/pixrect/traprop.h
chop_mean.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
chop_mean.o: /usr/openwin/include/xview/xv_c_types.h
chop_mean.o: /usr/openwin/include/xview/generic.h
chop_mean.o: /usr/openwin/include/xview/pkg_public.h
chop_mean.o: /usr/openwin/include/xview/pkg.h
chop_mean.o: /usr/openwin/include/xview/attr.h
chop_mean.o: /usr/openwin/include/xview/base.h /usr/include/string.h
chop_mean.o: /usr/include/malloc.h /usr/include/sys/param.h
chop_mean.o: /usr/include/limits.h
chop_mean.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
chop_mean.o: /usr/include/linux/limits.h /usr/include/linux/param.h
chop_mean.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
chop_mean.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
chop_mean.o: /usr/include/bits/resource.h /usr/include/bits/time.h
chop_mean.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
chop_mean.o: /usr/include/sys/time.h /usr/include/sys/select.h
chop_mean.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
chop_mean.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
chop_mean.o: /usr/openwin/include/xview/xv_error.h
chop_mean.o: /usr/openwin/include/xview/sun.h
chop_mean.o: /usr/openwin/include/xview/server.h
chop_mean.o: /usr/openwin/include/xview/screen.h
chop_mean.o: /usr/openwin/include/xview/pixwin.h
chop_mean.o: /usr/openwin/include/xview/rect.h
chop_mean.o: /usr/openwin/include/xview/rectlist.h
chop_mean.o: /usr/openwin/include/xview/win_input.h
chop_mean.o: /usr/openwin/include/xview/win_event.h
chop_mean.o: /usr/openwin/include/xview/xv_version.h
chop_mean.o: /usr/openwin/include/xview/icon.h
chop_mean.o: /usr/openwin/include/xview/window.h
chop_mean.o: /usr/openwin/include/xview/drawable.h
chop_mean.o: /usr/openwin/include/xview/attrol.h
chop_mean.o: /usr/openwin/include/xview/svrimage.h
chop_mean.o: /usr/openwin/include/xview/frame.h
chop_mean.o: /usr/openwin/include/xview/openmenu.h
chop_mean.o: /usr/openwin/include/xview/canvas.h
chop_mean.o: /usr/openwin/include/xview/openwin.h
chop_mean.o: /usr/openwin/include/xview/panel.h
chop_mean.o: /usr/openwin/include/xview/font.h
chop_mean.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
chop_mean.o: /usr/include/math.h /usr/include/bits/huge_val.h
chop_mean.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
chop_mean.o: /usr/include/values.h
chop_mean.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
chop_range.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
chop_range.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
chop_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
chop_range.o: /usr/include/bits/types.h /usr/include/libio.h
chop_range.o: /usr/include/_G_config.h /usr/include/wchar.h
chop_range.o: /usr/include/bits/wchar.h /usr/include/gconv.h
chop_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
chop_range.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
chop_range.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
chop_range.o: /usr/include/time.h /usr/include/X11/X.h
chop_range.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
chop_range.o: /usr/openwin/include/xview/xview.h
chop_range.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
chop_range.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
chop_range.o: /usr/openwin/include/pixrect/pixrect.h
chop_range.o: /usr/openwin/include/pixrect/pr_planegroups.h
chop_range.o: /usr/openwin/include/pixrect/pr_util.h
chop_range.o: /usr/openwin/include/pixrect/memvar.h
chop_range.o: /usr/openwin/include/pixrect/pixfont.h
chop_range.o: /usr/openwin/include/pixrect/traprop.h
chop_range.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
chop_range.o: /usr/openwin/include/xview/xv_c_types.h
chop_range.o: /usr/openwin/include/xview/generic.h
chop_range.o: /usr/openwin/include/xview/pkg_public.h
chop_range.o: /usr/openwin/include/xview/pkg.h
chop_range.o: /usr/openwin/include/xview/attr.h
chop_range.o: /usr/openwin/include/xview/base.h /usr/include/string.h
chop_range.o: /usr/include/malloc.h /usr/include/sys/param.h
chop_range.o: /usr/include/limits.h
chop_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
chop_range.o: /usr/include/linux/limits.h /usr/include/linux/param.h
chop_range.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
chop_range.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
chop_range.o: /usr/include/bits/resource.h /usr/include/bits/time.h
chop_range.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
chop_range.o: /usr/include/sys/time.h /usr/include/sys/select.h
chop_range.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
chop_range.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
chop_range.o: /usr/openwin/include/xview/xv_error.h
chop_range.o: /usr/openwin/include/xview/sun.h
chop_range.o: /usr/openwin/include/xview/server.h
chop_range.o: /usr/openwin/include/xview/screen.h
chop_range.o: /usr/openwin/include/xview/pixwin.h
chop_range.o: /usr/openwin/include/xview/rect.h
chop_range.o: /usr/openwin/include/xview/rectlist.h
chop_range.o: /usr/openwin/include/xview/win_input.h
chop_range.o: /usr/openwin/include/xview/win_event.h
chop_range.o: /usr/openwin/include/xview/xv_version.h
chop_range.o: /usr/openwin/include/xview/icon.h
chop_range.o: /usr/openwin/include/xview/window.h
chop_range.o: /usr/openwin/include/xview/drawable.h
chop_range.o: /usr/openwin/include/xview/attrol.h
chop_range.o: /usr/openwin/include/xview/svrimage.h
chop_range.o: /usr/openwin/include/xview/frame.h
chop_range.o: /usr/openwin/include/xview/openmenu.h
chop_range.o: /usr/openwin/include/xview/canvas.h
chop_range.o: /usr/openwin/include/xview/openwin.h
chop_range.o: /usr/openwin/include/xview/panel.h
chop_range.o: /usr/openwin/include/xview/font.h
chop_range.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
chop_range.o: /usr/include/math.h /usr/include/bits/huge_val.h
chop_range.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
chop_range.o: /usr/include/values.h
chop_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
cmp_peak.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
cmp_peak.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
cmp_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
cmp_peak.o: /usr/include/bits/types.h /usr/include/libio.h
cmp_peak.o: /usr/include/_G_config.h /usr/include/wchar.h
cmp_peak.o: /usr/include/bits/wchar.h /usr/include/gconv.h
cmp_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
cmp_peak.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
cmp_peak.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
cmp_peak.o: /usr/include/time.h /usr/include/X11/X.h
cmp_peak.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
cmp_peak.o: /usr/openwin/include/xview/xview.h
cmp_peak.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
cmp_peak.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
cmp_peak.o: /usr/openwin/include/pixrect/pixrect.h
cmp_peak.o: /usr/openwin/include/pixrect/pr_planegroups.h
cmp_peak.o: /usr/openwin/include/pixrect/pr_util.h
cmp_peak.o: /usr/openwin/include/pixrect/memvar.h
cmp_peak.o: /usr/openwin/include/pixrect/pixfont.h
cmp_peak.o: /usr/openwin/include/pixrect/traprop.h
cmp_peak.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
cmp_peak.o: /usr/openwin/include/xview/xv_c_types.h
cmp_peak.o: /usr/openwin/include/xview/generic.h
cmp_peak.o: /usr/openwin/include/xview/pkg_public.h
cmp_peak.o: /usr/openwin/include/xview/pkg.h
cmp_peak.o: /usr/openwin/include/xview/attr.h
cmp_peak.o: /usr/openwin/include/xview/base.h /usr/include/string.h
cmp_peak.o: /usr/include/malloc.h /usr/include/sys/param.h
cmp_peak.o: /usr/include/limits.h
cmp_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
cmp_peak.o: /usr/include/linux/limits.h /usr/include/linux/param.h
cmp_peak.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
cmp_peak.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
cmp_peak.o: /usr/include/bits/resource.h /usr/include/bits/time.h
cmp_peak.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
cmp_peak.o: /usr/include/sys/time.h /usr/include/sys/select.h
cmp_peak.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
cmp_peak.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
cmp_peak.o: /usr/openwin/include/xview/xv_error.h
cmp_peak.o: /usr/openwin/include/xview/sun.h
cmp_peak.o: /usr/openwin/include/xview/server.h
cmp_peak.o: /usr/openwin/include/xview/screen.h
cmp_peak.o: /usr/openwin/include/xview/pixwin.h
cmp_peak.o: /usr/openwin/include/xview/rect.h
cmp_peak.o: /usr/openwin/include/xview/rectlist.h
cmp_peak.o: /usr/openwin/include/xview/win_input.h
cmp_peak.o: /usr/openwin/include/xview/win_event.h
cmp_peak.o: /usr/openwin/include/xview/xv_version.h
cmp_peak.o: /usr/openwin/include/xview/icon.h
cmp_peak.o: /usr/openwin/include/xview/window.h
cmp_peak.o: /usr/openwin/include/xview/drawable.h
cmp_peak.o: /usr/openwin/include/xview/attrol.h
cmp_peak.o: /usr/openwin/include/xview/svrimage.h
cmp_peak.o: /usr/openwin/include/xview/frame.h
cmp_peak.o: /usr/openwin/include/xview/openmenu.h
cmp_peak.o: /usr/openwin/include/xview/canvas.h
cmp_peak.o: /usr/openwin/include/xview/openwin.h
cmp_peak.o: /usr/openwin/include/xview/panel.h
cmp_peak.o: /usr/openwin/include/xview/font.h
cmp_peak.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
cmp_peak.o: /usr/include/math.h /usr/include/bits/huge_val.h
cmp_peak.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
cmp_peak.o: /usr/include/values.h
cmp_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
cmp_region.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
cmp_region.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
cmp_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
cmp_region.o: /usr/include/bits/types.h /usr/include/libio.h
cmp_region.o: /usr/include/_G_config.h /usr/include/wchar.h
cmp_region.o: /usr/include/bits/wchar.h /usr/include/gconv.h
cmp_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
cmp_region.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
cmp_region.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
cmp_region.o: /usr/include/time.h /usr/include/X11/X.h
cmp_region.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
cmp_region.o: /usr/openwin/include/xview/xview.h
cmp_region.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
cmp_region.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
cmp_region.o: /usr/openwin/include/pixrect/pixrect.h
cmp_region.o: /usr/openwin/include/pixrect/pr_planegroups.h
cmp_region.o: /usr/openwin/include/pixrect/pr_util.h
cmp_region.o: /usr/openwin/include/pixrect/memvar.h
cmp_region.o: /usr/openwin/include/pixrect/pixfont.h
cmp_region.o: /usr/openwin/include/pixrect/traprop.h
cmp_region.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
cmp_region.o: /usr/openwin/include/xview/xv_c_types.h
cmp_region.o: /usr/openwin/include/xview/generic.h
cmp_region.o: /usr/openwin/include/xview/pkg_public.h
cmp_region.o: /usr/openwin/include/xview/pkg.h
cmp_region.o: /usr/openwin/include/xview/attr.h
cmp_region.o: /usr/openwin/include/xview/base.h /usr/include/string.h
cmp_region.o: /usr/include/malloc.h /usr/include/sys/param.h
cmp_region.o: /usr/include/limits.h
cmp_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
cmp_region.o: /usr/include/linux/limits.h /usr/include/linux/param.h
cmp_region.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
cmp_region.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
cmp_region.o: /usr/include/bits/resource.h /usr/include/bits/time.h
cmp_region.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
cmp_region.o: /usr/include/sys/time.h /usr/include/sys/select.h
cmp_region.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
cmp_region.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
cmp_region.o: /usr/openwin/include/xview/xv_error.h
cmp_region.o: /usr/openwin/include/xview/sun.h
cmp_region.o: /usr/openwin/include/xview/server.h
cmp_region.o: /usr/openwin/include/xview/screen.h
cmp_region.o: /usr/openwin/include/xview/pixwin.h
cmp_region.o: /usr/openwin/include/xview/rect.h
cmp_region.o: /usr/openwin/include/xview/rectlist.h
cmp_region.o: /usr/openwin/include/xview/win_input.h
cmp_region.o: /usr/openwin/include/xview/win_event.h
cmp_region.o: /usr/openwin/include/xview/xv_version.h
cmp_region.o: /usr/openwin/include/xview/icon.h
cmp_region.o: /usr/openwin/include/xview/window.h
cmp_region.o: /usr/openwin/include/xview/drawable.h
cmp_region.o: /usr/openwin/include/xview/attrol.h
cmp_region.o: /usr/openwin/include/xview/svrimage.h
cmp_region.o: /usr/openwin/include/xview/frame.h
cmp_region.o: /usr/openwin/include/xview/openmenu.h
cmp_region.o: /usr/openwin/include/xview/canvas.h
cmp_region.o: /usr/openwin/include/xview/openwin.h
cmp_region.o: /usr/openwin/include/xview/panel.h
cmp_region.o: /usr/openwin/include/xview/font.h
cmp_region.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
cmp_region.o: /usr/include/math.h /usr/include/bits/huge_val.h
cmp_region.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
cmp_region.o: /usr/include/values.h
cmp_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
connect_nearest_regions.o: SimSpec.h /usr/include/stdio.h
connect_nearest_regions.o: /usr/include/features.h /usr/include/sys/cdefs.h
connect_nearest_regions.o: /usr/include/gnu/stubs.h
connect_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
connect_nearest_regions.o: /usr/include/bits/types.h /usr/include/libio.h
connect_nearest_regions.o: /usr/include/_G_config.h /usr/include/wchar.h
connect_nearest_regions.o: /usr/include/bits/wchar.h /usr/include/gconv.h
connect_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
connect_nearest_regions.o: /usr/include/bits/stdio_lim.h
connect_nearest_regions.o: /local/include/simplot.h /usr/include/X11/Xlib.h
connect_nearest_regions.o: /usr/include/sys/types.h /usr/include/time.h
connect_nearest_regions.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
connect_nearest_regions.o: /usr/include/X11/Xosdefs.h
connect_nearest_regions.o: /usr/openwin/include/xview/xview.h
connect_nearest_regions.o: /usr/openwin/include/xview/xview_xvin.h
connect_nearest_regions.o: /usr/include/signal.h /usr/include/bits/sigset.h
connect_nearest_regions.o: /usr/include/bits/signum.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/pixrect.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/pr_planegroups.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/pr_util.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/memvar.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/pixfont.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/traprop.h
connect_nearest_regions.o: /usr/openwin/include/pixrect/pr_line.h
connect_nearest_regions.o: /usr/include/stdlib.h
connect_nearest_regions.o: /usr/openwin/include/xview/xv_c_types.h
connect_nearest_regions.o: /usr/openwin/include/xview/generic.h
connect_nearest_regions.o: /usr/openwin/include/xview/pkg_public.h
connect_nearest_regions.o: /usr/openwin/include/xview/pkg.h
connect_nearest_regions.o: /usr/openwin/include/xview/attr.h
connect_nearest_regions.o: /usr/openwin/include/xview/base.h
connect_nearest_regions.o: /usr/include/string.h /usr/include/malloc.h
connect_nearest_regions.o: /usr/include/sys/param.h /usr/include/limits.h
connect_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
connect_nearest_regions.o: /usr/include/linux/limits.h
connect_nearest_regions.o: /usr/include/linux/param.h
connect_nearest_regions.o: /usr/include/asm/param.h
connect_nearest_regions.o: /usr/openwin/include/xview/notify.h
connect_nearest_regions.o: /usr/include/sys/wait.h
connect_nearest_regions.o: /usr/include/sys/resource.h
connect_nearest_regions.o: /usr/include/bits/resource.h
connect_nearest_regions.o: /usr/include/bits/time.h
connect_nearest_regions.o: /usr/include/bits/waitflags.h
connect_nearest_regions.o: /usr/include/bits/waitstatus.h
connect_nearest_regions.o: /usr/include/sys/time.h /usr/include/sys/select.h
connect_nearest_regions.o: /usr/include/bits/select.h
connect_nearest_regions.o: /usr/include/sys/ucontext.h
connect_nearest_regions.o: /usr/include/bits/sigcontext.h
connect_nearest_regions.o: /usr/include/asm/sigcontext.h
connect_nearest_regions.o: /usr/openwin/include/xview/xv_error.h
connect_nearest_regions.o: /usr/openwin/include/xview/sun.h
connect_nearest_regions.o: /usr/openwin/include/xview/server.h
connect_nearest_regions.o: /usr/openwin/include/xview/screen.h
connect_nearest_regions.o: /usr/openwin/include/xview/pixwin.h
connect_nearest_regions.o: /usr/openwin/include/xview/rect.h
connect_nearest_regions.o: /usr/openwin/include/xview/rectlist.h
connect_nearest_regions.o: /usr/openwin/include/xview/win_input.h
connect_nearest_regions.o: /usr/openwin/include/xview/win_event.h
connect_nearest_regions.o: /usr/openwin/include/xview/xv_version.h
connect_nearest_regions.o: /usr/openwin/include/xview/icon.h
connect_nearest_regions.o: /usr/openwin/include/xview/window.h
connect_nearest_regions.o: /usr/openwin/include/xview/drawable.h
connect_nearest_regions.o: /usr/openwin/include/xview/attrol.h
connect_nearest_regions.o: /usr/openwin/include/xview/svrimage.h
connect_nearest_regions.o: /usr/openwin/include/xview/frame.h
connect_nearest_regions.o: /usr/openwin/include/xview/openmenu.h
connect_nearest_regions.o: /usr/openwin/include/xview/canvas.h
connect_nearest_regions.o: /usr/openwin/include/xview/openwin.h
connect_nearest_regions.o: /usr/openwin/include/xview/panel.h
connect_nearest_regions.o: /usr/openwin/include/xview/font.h
connect_nearest_regions.o: /usr/openwin/include/xview/xv_xrect.h
connect_nearest_regions.o: /local/include/simpltsy.h /usr/include/math.h
connect_nearest_regions.o: /usr/include/bits/huge_val.h
connect_nearest_regions.o: /usr/include/bits/mathdef.h
connect_nearest_regions.o: /usr/include/bits/mathcalls.h
connect_nearest_regions.o: /usr/include/values.h
connect_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
correct_base.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
correct_base.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
correct_base.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
correct_base.o: /usr/include/bits/types.h /usr/include/libio.h
correct_base.o: /usr/include/_G_config.h /usr/include/wchar.h
correct_base.o: /usr/include/bits/wchar.h /usr/include/gconv.h
correct_base.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
correct_base.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
correct_base.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
correct_base.o: /usr/include/time.h /usr/include/X11/X.h
correct_base.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
correct_base.o: /usr/openwin/include/xview/xview.h
correct_base.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
correct_base.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
correct_base.o: /usr/openwin/include/pixrect/pixrect.h
correct_base.o: /usr/openwin/include/pixrect/pr_planegroups.h
correct_base.o: /usr/openwin/include/pixrect/pr_util.h
correct_base.o: /usr/openwin/include/pixrect/memvar.h
correct_base.o: /usr/openwin/include/pixrect/pixfont.h
correct_base.o: /usr/openwin/include/pixrect/traprop.h
correct_base.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
correct_base.o: /usr/openwin/include/xview/xv_c_types.h
correct_base.o: /usr/openwin/include/xview/generic.h
correct_base.o: /usr/openwin/include/xview/pkg_public.h
correct_base.o: /usr/openwin/include/xview/pkg.h
correct_base.o: /usr/openwin/include/xview/attr.h
correct_base.o: /usr/openwin/include/xview/base.h /usr/include/string.h
correct_base.o: /usr/include/malloc.h /usr/include/sys/param.h
correct_base.o: /usr/include/limits.h
correct_base.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
correct_base.o: /usr/include/linux/limits.h /usr/include/linux/param.h
correct_base.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
correct_base.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
correct_base.o: /usr/include/bits/resource.h /usr/include/bits/time.h
correct_base.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
correct_base.o: /usr/include/sys/time.h /usr/include/sys/select.h
correct_base.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
correct_base.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
correct_base.o: /usr/openwin/include/xview/xv_error.h
correct_base.o: /usr/openwin/include/xview/sun.h
correct_base.o: /usr/openwin/include/xview/server.h
correct_base.o: /usr/openwin/include/xview/screen.h
correct_base.o: /usr/openwin/include/xview/pixwin.h
correct_base.o: /usr/openwin/include/xview/rect.h
correct_base.o: /usr/openwin/include/xview/rectlist.h
correct_base.o: /usr/openwin/include/xview/win_input.h
correct_base.o: /usr/openwin/include/xview/win_event.h
correct_base.o: /usr/openwin/include/xview/xv_version.h
correct_base.o: /usr/openwin/include/xview/icon.h
correct_base.o: /usr/openwin/include/xview/window.h
correct_base.o: /usr/openwin/include/xview/drawable.h
correct_base.o: /usr/openwin/include/xview/attrol.h
correct_base.o: /usr/openwin/include/xview/svrimage.h
correct_base.o: /usr/openwin/include/xview/frame.h
correct_base.o: /usr/openwin/include/xview/openmenu.h
correct_base.o: /usr/openwin/include/xview/canvas.h
correct_base.o: /usr/openwin/include/xview/openwin.h
correct_base.o: /usr/openwin/include/xview/panel.h
correct_base.o: /usr/openwin/include/xview/font.h
correct_base.o: /usr/openwin/include/xview/xv_xrect.h
correct_base.o: /local/include/simpltsy.h /usr/include/math.h
correct_base.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
correct_base.o: /usr/include/bits/mathcalls.h /usr/include/values.h
correct_base.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
create_menu.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
create_menu.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
create_menu.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
create_menu.o: /usr/include/bits/types.h /usr/include/libio.h
create_menu.o: /usr/include/_G_config.h /usr/include/wchar.h
create_menu.o: /usr/include/bits/wchar.h /usr/include/gconv.h
create_menu.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
create_menu.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
create_menu.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
create_menu.o: /usr/include/time.h /usr/include/X11/X.h
create_menu.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
create_menu.o: /usr/openwin/include/xview/xview.h
create_menu.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
create_menu.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
create_menu.o: /usr/openwin/include/pixrect/pixrect.h
create_menu.o: /usr/openwin/include/pixrect/pr_planegroups.h
create_menu.o: /usr/openwin/include/pixrect/pr_util.h
create_menu.o: /usr/openwin/include/pixrect/memvar.h
create_menu.o: /usr/openwin/include/pixrect/pixfont.h
create_menu.o: /usr/openwin/include/pixrect/traprop.h
create_menu.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
create_menu.o: /usr/openwin/include/xview/xv_c_types.h
create_menu.o: /usr/openwin/include/xview/generic.h
create_menu.o: /usr/openwin/include/xview/pkg_public.h
create_menu.o: /usr/openwin/include/xview/pkg.h
create_menu.o: /usr/openwin/include/xview/attr.h
create_menu.o: /usr/openwin/include/xview/base.h /usr/include/string.h
create_menu.o: /usr/include/malloc.h /usr/include/sys/param.h
create_menu.o: /usr/include/limits.h
create_menu.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
create_menu.o: /usr/include/linux/limits.h /usr/include/linux/param.h
create_menu.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
create_menu.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
create_menu.o: /usr/include/bits/resource.h /usr/include/bits/time.h
create_menu.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
create_menu.o: /usr/include/sys/time.h /usr/include/sys/select.h
create_menu.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
create_menu.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
create_menu.o: /usr/openwin/include/xview/xv_error.h
create_menu.o: /usr/openwin/include/xview/sun.h
create_menu.o: /usr/openwin/include/xview/server.h
create_menu.o: /usr/openwin/include/xview/screen.h
create_menu.o: /usr/openwin/include/xview/pixwin.h
create_menu.o: /usr/openwin/include/xview/rect.h
create_menu.o: /usr/openwin/include/xview/rectlist.h
create_menu.o: /usr/openwin/include/xview/win_input.h
create_menu.o: /usr/openwin/include/xview/win_event.h
create_menu.o: /usr/openwin/include/xview/xv_version.h
create_menu.o: /usr/openwin/include/xview/icon.h
create_menu.o: /usr/openwin/include/xview/window.h
create_menu.o: /usr/openwin/include/xview/drawable.h
create_menu.o: /usr/openwin/include/xview/attrol.h
create_menu.o: /usr/openwin/include/xview/svrimage.h
create_menu.o: /usr/openwin/include/xview/frame.h
create_menu.o: /usr/openwin/include/xview/openmenu.h
create_menu.o: /usr/openwin/include/xview/canvas.h
create_menu.o: /usr/openwin/include/xview/openwin.h
create_menu.o: /usr/openwin/include/xview/panel.h
create_menu.o: /usr/openwin/include/xview/font.h
create_menu.o: /usr/openwin/include/xview/xv_xrect.h
create_menu.o: /local/include/simpltsy.h /usr/include/math.h
create_menu.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
create_menu.o: /usr/include/bits/mathcalls.h /usr/include/values.h
create_menu.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
delete_current_region.o: SimSpec.h /usr/include/stdio.h
delete_current_region.o: /usr/include/features.h /usr/include/sys/cdefs.h
delete_current_region.o: /usr/include/gnu/stubs.h
delete_current_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
delete_current_region.o: /usr/include/bits/types.h /usr/include/libio.h
delete_current_region.o: /usr/include/_G_config.h /usr/include/wchar.h
delete_current_region.o: /usr/include/bits/wchar.h /usr/include/gconv.h
delete_current_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
delete_current_region.o: /usr/include/bits/stdio_lim.h
delete_current_region.o: /local/include/simplot.h /usr/include/X11/Xlib.h
delete_current_region.o: /usr/include/sys/types.h /usr/include/time.h
delete_current_region.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
delete_current_region.o: /usr/include/X11/Xosdefs.h
delete_current_region.o: /usr/openwin/include/xview/xview.h
delete_current_region.o: /usr/openwin/include/xview/xview_xvin.h
delete_current_region.o: /usr/include/signal.h /usr/include/bits/sigset.h
delete_current_region.o: /usr/include/bits/signum.h
delete_current_region.o: /usr/openwin/include/pixrect/pixrect.h
delete_current_region.o: /usr/openwin/include/pixrect/pr_planegroups.h
delete_current_region.o: /usr/openwin/include/pixrect/pr_util.h
delete_current_region.o: /usr/openwin/include/pixrect/memvar.h
delete_current_region.o: /usr/openwin/include/pixrect/pixfont.h
delete_current_region.o: /usr/openwin/include/pixrect/traprop.h
delete_current_region.o: /usr/openwin/include/pixrect/pr_line.h
delete_current_region.o: /usr/include/stdlib.h
delete_current_region.o: /usr/openwin/include/xview/xv_c_types.h
delete_current_region.o: /usr/openwin/include/xview/generic.h
delete_current_region.o: /usr/openwin/include/xview/pkg_public.h
delete_current_region.o: /usr/openwin/include/xview/pkg.h
delete_current_region.o: /usr/openwin/include/xview/attr.h
delete_current_region.o: /usr/openwin/include/xview/base.h
delete_current_region.o: /usr/include/string.h /usr/include/malloc.h
delete_current_region.o: /usr/include/sys/param.h /usr/include/limits.h
delete_current_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
delete_current_region.o: /usr/include/linux/limits.h
delete_current_region.o: /usr/include/linux/param.h /usr/include/asm/param.h
delete_current_region.o: /usr/openwin/include/xview/notify.h
delete_current_region.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
delete_current_region.o: /usr/include/bits/resource.h
delete_current_region.o: /usr/include/bits/time.h
delete_current_region.o: /usr/include/bits/waitflags.h
delete_current_region.o: /usr/include/bits/waitstatus.h
delete_current_region.o: /usr/include/sys/time.h /usr/include/sys/select.h
delete_current_region.o: /usr/include/bits/select.h
delete_current_region.o: /usr/include/sys/ucontext.h
delete_current_region.o: /usr/include/bits/sigcontext.h
delete_current_region.o: /usr/include/asm/sigcontext.h
delete_current_region.o: /usr/openwin/include/xview/xv_error.h
delete_current_region.o: /usr/openwin/include/xview/sun.h
delete_current_region.o: /usr/openwin/include/xview/server.h
delete_current_region.o: /usr/openwin/include/xview/screen.h
delete_current_region.o: /usr/openwin/include/xview/pixwin.h
delete_current_region.o: /usr/openwin/include/xview/rect.h
delete_current_region.o: /usr/openwin/include/xview/rectlist.h
delete_current_region.o: /usr/openwin/include/xview/win_input.h
delete_current_region.o: /usr/openwin/include/xview/win_event.h
delete_current_region.o: /usr/openwin/include/xview/xv_version.h
delete_current_region.o: /usr/openwin/include/xview/icon.h
delete_current_region.o: /usr/openwin/include/xview/window.h
delete_current_region.o: /usr/openwin/include/xview/drawable.h
delete_current_region.o: /usr/openwin/include/xview/attrol.h
delete_current_region.o: /usr/openwin/include/xview/svrimage.h
delete_current_region.o: /usr/openwin/include/xview/frame.h
delete_current_region.o: /usr/openwin/include/xview/openmenu.h
delete_current_region.o: /usr/openwin/include/xview/canvas.h
delete_current_region.o: /usr/openwin/include/xview/openwin.h
delete_current_region.o: /usr/openwin/include/xview/panel.h
delete_current_region.o: /usr/openwin/include/xview/font.h
delete_current_region.o: /usr/openwin/include/xview/xv_xrect.h
delete_current_region.o: /local/include/simpltsy.h /usr/include/math.h
delete_current_region.o: /usr/include/bits/huge_val.h
delete_current_region.o: /usr/include/bits/mathdef.h
delete_current_region.o: /usr/include/bits/mathcalls.h /usr/include/values.h
delete_current_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
delete_region.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
delete_region.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
delete_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
delete_region.o: /usr/include/bits/types.h /usr/include/libio.h
delete_region.o: /usr/include/_G_config.h /usr/include/wchar.h
delete_region.o: /usr/include/bits/wchar.h /usr/include/gconv.h
delete_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
delete_region.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
delete_region.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
delete_region.o: /usr/include/time.h /usr/include/X11/X.h
delete_region.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
delete_region.o: /usr/openwin/include/xview/xview.h
delete_region.o: /usr/openwin/include/xview/xview_xvin.h
delete_region.o: /usr/include/signal.h /usr/include/bits/sigset.h
delete_region.o: /usr/include/bits/signum.h
delete_region.o: /usr/openwin/include/pixrect/pixrect.h
delete_region.o: /usr/openwin/include/pixrect/pr_planegroups.h
delete_region.o: /usr/openwin/include/pixrect/pr_util.h
delete_region.o: /usr/openwin/include/pixrect/memvar.h
delete_region.o: /usr/openwin/include/pixrect/pixfont.h
delete_region.o: /usr/openwin/include/pixrect/traprop.h
delete_region.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
delete_region.o: /usr/openwin/include/xview/xv_c_types.h
delete_region.o: /usr/openwin/include/xview/generic.h
delete_region.o: /usr/openwin/include/xview/pkg_public.h
delete_region.o: /usr/openwin/include/xview/pkg.h
delete_region.o: /usr/openwin/include/xview/attr.h
delete_region.o: /usr/openwin/include/xview/base.h /usr/include/string.h
delete_region.o: /usr/include/malloc.h /usr/include/sys/param.h
delete_region.o: /usr/include/limits.h
delete_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
delete_region.o: /usr/include/linux/limits.h /usr/include/linux/param.h
delete_region.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
delete_region.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
delete_region.o: /usr/include/bits/resource.h /usr/include/bits/time.h
delete_region.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
delete_region.o: /usr/include/sys/time.h /usr/include/sys/select.h
delete_region.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
delete_region.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
delete_region.o: /usr/openwin/include/xview/xv_error.h
delete_region.o: /usr/openwin/include/xview/sun.h
delete_region.o: /usr/openwin/include/xview/server.h
delete_region.o: /usr/openwin/include/xview/screen.h
delete_region.o: /usr/openwin/include/xview/pixwin.h
delete_region.o: /usr/openwin/include/xview/rect.h
delete_region.o: /usr/openwin/include/xview/rectlist.h
delete_region.o: /usr/openwin/include/xview/win_input.h
delete_region.o: /usr/openwin/include/xview/win_event.h
delete_region.o: /usr/openwin/include/xview/xv_version.h
delete_region.o: /usr/openwin/include/xview/icon.h
delete_region.o: /usr/openwin/include/xview/window.h
delete_region.o: /usr/openwin/include/xview/drawable.h
delete_region.o: /usr/openwin/include/xview/attrol.h
delete_region.o: /usr/openwin/include/xview/svrimage.h
delete_region.o: /usr/openwin/include/xview/frame.h
delete_region.o: /usr/openwin/include/xview/openmenu.h
delete_region.o: /usr/openwin/include/xview/canvas.h
delete_region.o: /usr/openwin/include/xview/openwin.h
delete_region.o: /usr/openwin/include/xview/panel.h
delete_region.o: /usr/openwin/include/xview/font.h
delete_region.o: /usr/openwin/include/xview/xv_xrect.h
delete_region.o: /local/include/simpltsy.h /usr/include/math.h
delete_region.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
delete_region.o: /usr/include/bits/mathcalls.h /usr/include/values.h
delete_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
draw_part.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
draw_part.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
draw_part.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
draw_part.o: /usr/include/bits/types.h /usr/include/libio.h
draw_part.o: /usr/include/_G_config.h /usr/include/wchar.h
draw_part.o: /usr/include/bits/wchar.h /usr/include/gconv.h
draw_part.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
draw_part.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
draw_part.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
draw_part.o: /usr/include/time.h /usr/include/X11/X.h
draw_part.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
draw_part.o: /usr/openwin/include/xview/xview.h
draw_part.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
draw_part.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
draw_part.o: /usr/openwin/include/pixrect/pixrect.h
draw_part.o: /usr/openwin/include/pixrect/pr_planegroups.h
draw_part.o: /usr/openwin/include/pixrect/pr_util.h
draw_part.o: /usr/openwin/include/pixrect/memvar.h
draw_part.o: /usr/openwin/include/pixrect/pixfont.h
draw_part.o: /usr/openwin/include/pixrect/traprop.h
draw_part.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
draw_part.o: /usr/openwin/include/xview/xv_c_types.h
draw_part.o: /usr/openwin/include/xview/generic.h
draw_part.o: /usr/openwin/include/xview/pkg_public.h
draw_part.o: /usr/openwin/include/xview/pkg.h
draw_part.o: /usr/openwin/include/xview/attr.h
draw_part.o: /usr/openwin/include/xview/base.h /usr/include/string.h
draw_part.o: /usr/include/malloc.h /usr/include/sys/param.h
draw_part.o: /usr/include/limits.h
draw_part.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
draw_part.o: /usr/include/linux/limits.h /usr/include/linux/param.h
draw_part.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
draw_part.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
draw_part.o: /usr/include/bits/resource.h /usr/include/bits/time.h
draw_part.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
draw_part.o: /usr/include/sys/time.h /usr/include/sys/select.h
draw_part.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
draw_part.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
draw_part.o: /usr/openwin/include/xview/xv_error.h
draw_part.o: /usr/openwin/include/xview/sun.h
draw_part.o: /usr/openwin/include/xview/server.h
draw_part.o: /usr/openwin/include/xview/screen.h
draw_part.o: /usr/openwin/include/xview/pixwin.h
draw_part.o: /usr/openwin/include/xview/rect.h
draw_part.o: /usr/openwin/include/xview/rectlist.h
draw_part.o: /usr/openwin/include/xview/win_input.h
draw_part.o: /usr/openwin/include/xview/win_event.h
draw_part.o: /usr/openwin/include/xview/xv_version.h
draw_part.o: /usr/openwin/include/xview/icon.h
draw_part.o: /usr/openwin/include/xview/window.h
draw_part.o: /usr/openwin/include/xview/drawable.h
draw_part.o: /usr/openwin/include/xview/attrol.h
draw_part.o: /usr/openwin/include/xview/svrimage.h
draw_part.o: /usr/openwin/include/xview/frame.h
draw_part.o: /usr/openwin/include/xview/openmenu.h
draw_part.o: /usr/openwin/include/xview/canvas.h
draw_part.o: /usr/openwin/include/xview/openwin.h
draw_part.o: /usr/openwin/include/xview/panel.h
draw_part.o: /usr/openwin/include/xview/font.h
draw_part.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
draw_part.o: /usr/include/math.h /usr/include/bits/huge_val.h
draw_part.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
draw_part.o: /usr/include/values.h
draw_part.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
draw_sub.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
draw_sub.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
draw_sub.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
draw_sub.o: /usr/include/bits/types.h /usr/include/libio.h
draw_sub.o: /usr/include/_G_config.h /usr/include/wchar.h
draw_sub.o: /usr/include/bits/wchar.h /usr/include/gconv.h
draw_sub.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
draw_sub.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
draw_sub.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
draw_sub.o: /usr/include/time.h /usr/include/X11/X.h
draw_sub.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
draw_sub.o: /usr/openwin/include/xview/xview.h
draw_sub.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
draw_sub.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
draw_sub.o: /usr/openwin/include/pixrect/pixrect.h
draw_sub.o: /usr/openwin/include/pixrect/pr_planegroups.h
draw_sub.o: /usr/openwin/include/pixrect/pr_util.h
draw_sub.o: /usr/openwin/include/pixrect/memvar.h
draw_sub.o: /usr/openwin/include/pixrect/pixfont.h
draw_sub.o: /usr/openwin/include/pixrect/traprop.h
draw_sub.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
draw_sub.o: /usr/openwin/include/xview/xv_c_types.h
draw_sub.o: /usr/openwin/include/xview/generic.h
draw_sub.o: /usr/openwin/include/xview/pkg_public.h
draw_sub.o: /usr/openwin/include/xview/pkg.h
draw_sub.o: /usr/openwin/include/xview/attr.h
draw_sub.o: /usr/openwin/include/xview/base.h /usr/include/string.h
draw_sub.o: /usr/include/malloc.h /usr/include/sys/param.h
draw_sub.o: /usr/include/limits.h
draw_sub.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
draw_sub.o: /usr/include/linux/limits.h /usr/include/linux/param.h
draw_sub.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
draw_sub.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
draw_sub.o: /usr/include/bits/resource.h /usr/include/bits/time.h
draw_sub.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
draw_sub.o: /usr/include/sys/time.h /usr/include/sys/select.h
draw_sub.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
draw_sub.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
draw_sub.o: /usr/openwin/include/xview/xv_error.h
draw_sub.o: /usr/openwin/include/xview/sun.h
draw_sub.o: /usr/openwin/include/xview/server.h
draw_sub.o: /usr/openwin/include/xview/screen.h
draw_sub.o: /usr/openwin/include/xview/pixwin.h
draw_sub.o: /usr/openwin/include/xview/rect.h
draw_sub.o: /usr/openwin/include/xview/rectlist.h
draw_sub.o: /usr/openwin/include/xview/win_input.h
draw_sub.o: /usr/openwin/include/xview/win_event.h
draw_sub.o: /usr/openwin/include/xview/xv_version.h
draw_sub.o: /usr/openwin/include/xview/icon.h
draw_sub.o: /usr/openwin/include/xview/window.h
draw_sub.o: /usr/openwin/include/xview/drawable.h
draw_sub.o: /usr/openwin/include/xview/attrol.h
draw_sub.o: /usr/openwin/include/xview/svrimage.h
draw_sub.o: /usr/openwin/include/xview/frame.h
draw_sub.o: /usr/openwin/include/xview/openmenu.h
draw_sub.o: /usr/openwin/include/xview/canvas.h
draw_sub.o: /usr/openwin/include/xview/openwin.h
draw_sub.o: /usr/openwin/include/xview/panel.h
draw_sub.o: /usr/openwin/include/xview/font.h
draw_sub.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
draw_sub.o: /usr/include/math.h /usr/include/bits/huge_val.h
draw_sub.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
draw_sub.o: /usr/include/values.h
draw_sub.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
ev_area.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_area.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_area.o: /usr/include/bits/types.h /usr/include/libio.h
ev_area.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_area.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_area.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_area.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_area.o: /usr/include/time.h /usr/include/X11/X.h
ev_area.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_area.o: /usr/openwin/include/xview/xview.h
ev_area.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_area.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_area.o: /usr/openwin/include/pixrect/pixrect.h
ev_area.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_area.o: /usr/openwin/include/pixrect/pr_util.h
ev_area.o: /usr/openwin/include/pixrect/memvar.h
ev_area.o: /usr/openwin/include/pixrect/pixfont.h
ev_area.o: /usr/openwin/include/pixrect/traprop.h
ev_area.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_area.o: /usr/openwin/include/xview/xv_c_types.h
ev_area.o: /usr/openwin/include/xview/generic.h
ev_area.o: /usr/openwin/include/xview/pkg_public.h
ev_area.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
ev_area.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_area.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_area.o: /usr/include/limits.h
ev_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_area.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_area.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_area.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_area.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_area.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_area.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_area.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_area.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_area.o: /usr/openwin/include/xview/xv_error.h
ev_area.o: /usr/openwin/include/xview/sun.h
ev_area.o: /usr/openwin/include/xview/server.h
ev_area.o: /usr/openwin/include/xview/screen.h
ev_area.o: /usr/openwin/include/xview/pixwin.h
ev_area.o: /usr/openwin/include/xview/rect.h
ev_area.o: /usr/openwin/include/xview/rectlist.h
ev_area.o: /usr/openwin/include/xview/win_input.h
ev_area.o: /usr/openwin/include/xview/win_event.h
ev_area.o: /usr/openwin/include/xview/xv_version.h
ev_area.o: /usr/openwin/include/xview/icon.h
ev_area.o: /usr/openwin/include/xview/window.h
ev_area.o: /usr/openwin/include/xview/drawable.h
ev_area.o: /usr/openwin/include/xview/attrol.h
ev_area.o: /usr/openwin/include/xview/svrimage.h
ev_area.o: /usr/openwin/include/xview/frame.h
ev_area.o: /usr/openwin/include/xview/openmenu.h
ev_area.o: /usr/openwin/include/xview/canvas.h
ev_area.o: /usr/openwin/include/xview/openwin.h
ev_area.o: /usr/openwin/include/xview/panel.h
ev_area.o: /usr/openwin/include/xview/font.h
ev_area.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_area.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_area.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_area.o: /usr/include/values.h
ev_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_bcor.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_bcor.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_bcor.o: /usr/include/bits/types.h /usr/include/libio.h
ev_bcor.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_bcor.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_bcor.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_bcor.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_bcor.o: /usr/include/time.h /usr/include/X11/X.h
ev_bcor.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_bcor.o: /usr/openwin/include/xview/xview.h
ev_bcor.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_bcor.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_bcor.o: /usr/openwin/include/pixrect/pixrect.h
ev_bcor.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_bcor.o: /usr/openwin/include/pixrect/pr_util.h
ev_bcor.o: /usr/openwin/include/pixrect/memvar.h
ev_bcor.o: /usr/openwin/include/pixrect/pixfont.h
ev_bcor.o: /usr/openwin/include/pixrect/traprop.h
ev_bcor.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_bcor.o: /usr/openwin/include/xview/xv_c_types.h
ev_bcor.o: /usr/openwin/include/xview/generic.h
ev_bcor.o: /usr/openwin/include/xview/pkg_public.h
ev_bcor.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
ev_bcor.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_bcor.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_bcor.o: /usr/include/limits.h
ev_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_bcor.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_bcor.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_bcor.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_bcor.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_bcor.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_bcor.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_bcor.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_bcor.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_bcor.o: /usr/openwin/include/xview/xv_error.h
ev_bcor.o: /usr/openwin/include/xview/sun.h
ev_bcor.o: /usr/openwin/include/xview/server.h
ev_bcor.o: /usr/openwin/include/xview/screen.h
ev_bcor.o: /usr/openwin/include/xview/pixwin.h
ev_bcor.o: /usr/openwin/include/xview/rect.h
ev_bcor.o: /usr/openwin/include/xview/rectlist.h
ev_bcor.o: /usr/openwin/include/xview/win_input.h
ev_bcor.o: /usr/openwin/include/xview/win_event.h
ev_bcor.o: /usr/openwin/include/xview/xv_version.h
ev_bcor.o: /usr/openwin/include/xview/icon.h
ev_bcor.o: /usr/openwin/include/xview/window.h
ev_bcor.o: /usr/openwin/include/xview/drawable.h
ev_bcor.o: /usr/openwin/include/xview/attrol.h
ev_bcor.o: /usr/openwin/include/xview/svrimage.h
ev_bcor.o: /usr/openwin/include/xview/frame.h
ev_bcor.o: /usr/openwin/include/xview/openmenu.h
ev_bcor.o: /usr/openwin/include/xview/canvas.h
ev_bcor.o: /usr/openwin/include/xview/openwin.h
ev_bcor.o: /usr/openwin/include/xview/panel.h
ev_bcor.o: /usr/openwin/include/xview/font.h
ev_bcor.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_bcor.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_bcor.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_bcor.o: /usr/include/values.h
ev_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
ev_bezier.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_bezier.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_bezier.o: /usr/include/bits/types.h /usr/include/libio.h
ev_bezier.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_bezier.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_bezier.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_bezier.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_bezier.o: /usr/include/time.h /usr/include/X11/X.h
ev_bezier.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_bezier.o: /usr/openwin/include/xview/xview.h
ev_bezier.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_bezier.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_bezier.o: /usr/openwin/include/pixrect/pixrect.h
ev_bezier.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_bezier.o: /usr/openwin/include/pixrect/pr_util.h
ev_bezier.o: /usr/openwin/include/pixrect/memvar.h
ev_bezier.o: /usr/openwin/include/pixrect/pixfont.h
ev_bezier.o: /usr/openwin/include/pixrect/traprop.h
ev_bezier.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_bezier.o: /usr/openwin/include/xview/xv_c_types.h
ev_bezier.o: /usr/openwin/include/xview/generic.h
ev_bezier.o: /usr/openwin/include/xview/pkg_public.h
ev_bezier.o: /usr/openwin/include/xview/pkg.h
ev_bezier.o: /usr/openwin/include/xview/attr.h
ev_bezier.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_bezier.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_bezier.o: /usr/include/limits.h
ev_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_bezier.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_bezier.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_bezier.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_bezier.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_bezier.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_bezier.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_bezier.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_bezier.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_bezier.o: /usr/openwin/include/xview/xv_error.h
ev_bezier.o: /usr/openwin/include/xview/sun.h
ev_bezier.o: /usr/openwin/include/xview/server.h
ev_bezier.o: /usr/openwin/include/xview/screen.h
ev_bezier.o: /usr/openwin/include/xview/pixwin.h
ev_bezier.o: /usr/openwin/include/xview/rect.h
ev_bezier.o: /usr/openwin/include/xview/rectlist.h
ev_bezier.o: /usr/openwin/include/xview/win_input.h
ev_bezier.o: /usr/openwin/include/xview/win_event.h
ev_bezier.o: /usr/openwin/include/xview/xv_version.h
ev_bezier.o: /usr/openwin/include/xview/icon.h
ev_bezier.o: /usr/openwin/include/xview/window.h
ev_bezier.o: /usr/openwin/include/xview/drawable.h
ev_bezier.o: /usr/openwin/include/xview/attrol.h
ev_bezier.o: /usr/openwin/include/xview/svrimage.h
ev_bezier.o: /usr/openwin/include/xview/frame.h
ev_bezier.o: /usr/openwin/include/xview/openmenu.h
ev_bezier.o: /usr/openwin/include/xview/canvas.h
ev_bezier.o: /usr/openwin/include/xview/openwin.h
ev_bezier.o: /usr/openwin/include/xview/panel.h
ev_bezier.o: /usr/openwin/include/xview/font.h
ev_bezier.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_bezier.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_bezier.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_bezier.o: /usr/include/values.h
ev_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
ev_distance.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_distance.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_distance.o: /usr/include/bits/types.h /usr/include/libio.h
ev_distance.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_distance.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_distance.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_distance.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_distance.o: /usr/include/time.h /usr/include/X11/X.h
ev_distance.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_distance.o: /usr/openwin/include/xview/xview.h
ev_distance.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_distance.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_distance.o: /usr/openwin/include/pixrect/pixrect.h
ev_distance.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_distance.o: /usr/openwin/include/pixrect/pr_util.h
ev_distance.o: /usr/openwin/include/pixrect/memvar.h
ev_distance.o: /usr/openwin/include/pixrect/pixfont.h
ev_distance.o: /usr/openwin/include/pixrect/traprop.h
ev_distance.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_distance.o: /usr/openwin/include/xview/xv_c_types.h
ev_distance.o: /usr/openwin/include/xview/generic.h
ev_distance.o: /usr/openwin/include/xview/pkg_public.h
ev_distance.o: /usr/openwin/include/xview/pkg.h
ev_distance.o: /usr/openwin/include/xview/attr.h
ev_distance.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_distance.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_distance.o: /usr/include/limits.h
ev_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_distance.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_distance.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_distance.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_distance.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_distance.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_distance.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_distance.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_distance.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_distance.o: /usr/openwin/include/xview/xv_error.h
ev_distance.o: /usr/openwin/include/xview/sun.h
ev_distance.o: /usr/openwin/include/xview/server.h
ev_distance.o: /usr/openwin/include/xview/screen.h
ev_distance.o: /usr/openwin/include/xview/pixwin.h
ev_distance.o: /usr/openwin/include/xview/rect.h
ev_distance.o: /usr/openwin/include/xview/rectlist.h
ev_distance.o: /usr/openwin/include/xview/win_input.h
ev_distance.o: /usr/openwin/include/xview/win_event.h
ev_distance.o: /usr/openwin/include/xview/xv_version.h
ev_distance.o: /usr/openwin/include/xview/icon.h
ev_distance.o: /usr/openwin/include/xview/window.h
ev_distance.o: /usr/openwin/include/xview/drawable.h
ev_distance.o: /usr/openwin/include/xview/attrol.h
ev_distance.o: /usr/openwin/include/xview/svrimage.h
ev_distance.o: /usr/openwin/include/xview/frame.h
ev_distance.o: /usr/openwin/include/xview/openmenu.h
ev_distance.o: /usr/openwin/include/xview/canvas.h
ev_distance.o: /usr/openwin/include/xview/openwin.h
ev_distance.o: /usr/openwin/include/xview/panel.h
ev_distance.o: /usr/openwin/include/xview/font.h
ev_distance.o: /usr/openwin/include/xview/xv_xrect.h
ev_distance.o: /local/include/simpltsy.h /usr/include/math.h
ev_distance.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
ev_distance.o: /usr/include/bits/mathcalls.h /usr/include/values.h
ev_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_editing.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_editing.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_editing.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_editing.o: /usr/include/bits/types.h /usr/include/libio.h
ev_editing.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_editing.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_editing.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_editing.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_editing.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_editing.o: /usr/include/time.h /usr/include/X11/X.h
ev_editing.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_editing.o: /usr/openwin/include/xview/xview.h
ev_editing.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_editing.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_editing.o: /usr/openwin/include/pixrect/pixrect.h
ev_editing.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_editing.o: /usr/openwin/include/pixrect/pr_util.h
ev_editing.o: /usr/openwin/include/pixrect/memvar.h
ev_editing.o: /usr/openwin/include/pixrect/pixfont.h
ev_editing.o: /usr/openwin/include/pixrect/traprop.h
ev_editing.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_editing.o: /usr/openwin/include/xview/xv_c_types.h
ev_editing.o: /usr/openwin/include/xview/generic.h
ev_editing.o: /usr/openwin/include/xview/pkg_public.h
ev_editing.o: /usr/openwin/include/xview/pkg.h
ev_editing.o: /usr/openwin/include/xview/attr.h
ev_editing.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_editing.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_editing.o: /usr/include/limits.h
ev_editing.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_editing.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_editing.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_editing.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_editing.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_editing.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_editing.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_editing.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_editing.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_editing.o: /usr/openwin/include/xview/xv_error.h
ev_editing.o: /usr/openwin/include/xview/sun.h
ev_editing.o: /usr/openwin/include/xview/server.h
ev_editing.o: /usr/openwin/include/xview/screen.h
ev_editing.o: /usr/openwin/include/xview/pixwin.h
ev_editing.o: /usr/openwin/include/xview/rect.h
ev_editing.o: /usr/openwin/include/xview/rectlist.h
ev_editing.o: /usr/openwin/include/xview/win_input.h
ev_editing.o: /usr/openwin/include/xview/win_event.h
ev_editing.o: /usr/openwin/include/xview/xv_version.h
ev_editing.o: /usr/openwin/include/xview/icon.h
ev_editing.o: /usr/openwin/include/xview/window.h
ev_editing.o: /usr/openwin/include/xview/drawable.h
ev_editing.o: /usr/openwin/include/xview/attrol.h
ev_editing.o: /usr/openwin/include/xview/svrimage.h
ev_editing.o: /usr/openwin/include/xview/frame.h
ev_editing.o: /usr/openwin/include/xview/openmenu.h
ev_editing.o: /usr/openwin/include/xview/canvas.h
ev_editing.o: /usr/openwin/include/xview/openwin.h
ev_editing.o: /usr/openwin/include/xview/panel.h
ev_editing.o: /usr/openwin/include/xview/font.h
ev_editing.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_editing.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_editing.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_editing.o: /usr/include/values.h
ev_editing.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
ev_expanding.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_expanding.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_expanding.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_expanding.o: /usr/include/bits/types.h /usr/include/libio.h
ev_expanding.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_expanding.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_expanding.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_expanding.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_expanding.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_expanding.o: /usr/include/time.h /usr/include/X11/X.h
ev_expanding.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_expanding.o: /usr/openwin/include/xview/xview.h
ev_expanding.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_expanding.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_expanding.o: /usr/openwin/include/pixrect/pixrect.h
ev_expanding.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_expanding.o: /usr/openwin/include/pixrect/pr_util.h
ev_expanding.o: /usr/openwin/include/pixrect/memvar.h
ev_expanding.o: /usr/openwin/include/pixrect/pixfont.h
ev_expanding.o: /usr/openwin/include/pixrect/traprop.h
ev_expanding.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_expanding.o: /usr/openwin/include/xview/xv_c_types.h
ev_expanding.o: /usr/openwin/include/xview/generic.h
ev_expanding.o: /usr/openwin/include/xview/pkg_public.h
ev_expanding.o: /usr/openwin/include/xview/pkg.h
ev_expanding.o: /usr/openwin/include/xview/attr.h
ev_expanding.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_expanding.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_expanding.o: /usr/include/limits.h
ev_expanding.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_expanding.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_expanding.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_expanding.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_expanding.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_expanding.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_expanding.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_expanding.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_expanding.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_expanding.o: /usr/openwin/include/xview/xv_error.h
ev_expanding.o: /usr/openwin/include/xview/sun.h
ev_expanding.o: /usr/openwin/include/xview/server.h
ev_expanding.o: /usr/openwin/include/xview/screen.h
ev_expanding.o: /usr/openwin/include/xview/pixwin.h
ev_expanding.o: /usr/openwin/include/xview/rect.h
ev_expanding.o: /usr/openwin/include/xview/rectlist.h
ev_expanding.o: /usr/openwin/include/xview/win_input.h
ev_expanding.o: /usr/openwin/include/xview/win_event.h
ev_expanding.o: /usr/openwin/include/xview/xv_version.h
ev_expanding.o: /usr/openwin/include/xview/icon.h
ev_expanding.o: /usr/openwin/include/xview/window.h
ev_expanding.o: /usr/openwin/include/xview/drawable.h
ev_expanding.o: /usr/openwin/include/xview/attrol.h
ev_expanding.o: /usr/openwin/include/xview/svrimage.h
ev_expanding.o: /usr/openwin/include/xview/frame.h
ev_expanding.o: /usr/openwin/include/xview/openmenu.h
ev_expanding.o: /usr/openwin/include/xview/canvas.h
ev_expanding.o: /usr/openwin/include/xview/openwin.h
ev_expanding.o: /usr/openwin/include/xview/panel.h
ev_expanding.o: /usr/openwin/include/xview/font.h
ev_expanding.o: /usr/openwin/include/xview/xv_xrect.h
ev_expanding.o: /local/include/simpltsy.h /usr/include/math.h
ev_expanding.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
ev_expanding.o: /usr/include/bits/mathcalls.h /usr/include/values.h
ev_expanding.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_expanding.o: color.h
ev_integrate.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_integrate.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_integrate.o: /usr/include/bits/types.h /usr/include/libio.h
ev_integrate.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_integrate.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_integrate.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_integrate.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_integrate.o: /usr/include/time.h /usr/include/X11/X.h
ev_integrate.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_integrate.o: /usr/openwin/include/xview/xview.h
ev_integrate.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_integrate.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_integrate.o: /usr/openwin/include/pixrect/pixrect.h
ev_integrate.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_integrate.o: /usr/openwin/include/pixrect/pr_util.h
ev_integrate.o: /usr/openwin/include/pixrect/memvar.h
ev_integrate.o: /usr/openwin/include/pixrect/pixfont.h
ev_integrate.o: /usr/openwin/include/pixrect/traprop.h
ev_integrate.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_integrate.o: /usr/openwin/include/xview/xv_c_types.h
ev_integrate.o: /usr/openwin/include/xview/generic.h
ev_integrate.o: /usr/openwin/include/xview/pkg_public.h
ev_integrate.o: /usr/openwin/include/xview/pkg.h
ev_integrate.o: /usr/openwin/include/xview/attr.h
ev_integrate.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_integrate.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_integrate.o: /usr/include/limits.h
ev_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_integrate.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_integrate.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_integrate.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_integrate.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_integrate.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_integrate.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_integrate.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_integrate.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_integrate.o: /usr/openwin/include/xview/xv_error.h
ev_integrate.o: /usr/openwin/include/xview/sun.h
ev_integrate.o: /usr/openwin/include/xview/server.h
ev_integrate.o: /usr/openwin/include/xview/screen.h
ev_integrate.o: /usr/openwin/include/xview/pixwin.h
ev_integrate.o: /usr/openwin/include/xview/rect.h
ev_integrate.o: /usr/openwin/include/xview/rectlist.h
ev_integrate.o: /usr/openwin/include/xview/win_input.h
ev_integrate.o: /usr/openwin/include/xview/win_event.h
ev_integrate.o: /usr/openwin/include/xview/xv_version.h
ev_integrate.o: /usr/openwin/include/xview/icon.h
ev_integrate.o: /usr/openwin/include/xview/window.h
ev_integrate.o: /usr/openwin/include/xview/drawable.h
ev_integrate.o: /usr/openwin/include/xview/attrol.h
ev_integrate.o: /usr/openwin/include/xview/svrimage.h
ev_integrate.o: /usr/openwin/include/xview/frame.h
ev_integrate.o: /usr/openwin/include/xview/openmenu.h
ev_integrate.o: /usr/openwin/include/xview/canvas.h
ev_integrate.o: /usr/openwin/include/xview/openwin.h
ev_integrate.o: /usr/openwin/include/xview/panel.h
ev_integrate.o: /usr/openwin/include/xview/font.h
ev_integrate.o: /usr/openwin/include/xview/xv_xrect.h
ev_integrate.o: /local/include/simpltsy.h /usr/include/math.h
ev_integrate.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
ev_integrate.o: /usr/include/bits/mathcalls.h /usr/include/values.h
ev_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_integrate.o: color.h
ev_marking.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_marking.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_marking.o: /usr/include/bits/types.h /usr/include/libio.h
ev_marking.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_marking.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_marking.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_marking.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_marking.o: /usr/include/time.h /usr/include/X11/X.h
ev_marking.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_marking.o: /usr/openwin/include/xview/xview.h
ev_marking.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_marking.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_marking.o: /usr/openwin/include/pixrect/pixrect.h
ev_marking.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_marking.o: /usr/openwin/include/pixrect/pr_util.h
ev_marking.o: /usr/openwin/include/pixrect/memvar.h
ev_marking.o: /usr/openwin/include/pixrect/pixfont.h
ev_marking.o: /usr/openwin/include/pixrect/traprop.h
ev_marking.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_marking.o: /usr/openwin/include/xview/xv_c_types.h
ev_marking.o: /usr/openwin/include/xview/generic.h
ev_marking.o: /usr/openwin/include/xview/pkg_public.h
ev_marking.o: /usr/openwin/include/xview/pkg.h
ev_marking.o: /usr/openwin/include/xview/attr.h
ev_marking.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_marking.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_marking.o: /usr/include/limits.h
ev_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_marking.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_marking.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_marking.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_marking.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_marking.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_marking.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_marking.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_marking.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_marking.o: /usr/openwin/include/xview/xv_error.h
ev_marking.o: /usr/openwin/include/xview/sun.h
ev_marking.o: /usr/openwin/include/xview/server.h
ev_marking.o: /usr/openwin/include/xview/screen.h
ev_marking.o: /usr/openwin/include/xview/pixwin.h
ev_marking.o: /usr/openwin/include/xview/rect.h
ev_marking.o: /usr/openwin/include/xview/rectlist.h
ev_marking.o: /usr/openwin/include/xview/win_input.h
ev_marking.o: /usr/openwin/include/xview/win_event.h
ev_marking.o: /usr/openwin/include/xview/xv_version.h
ev_marking.o: /usr/openwin/include/xview/icon.h
ev_marking.o: /usr/openwin/include/xview/window.h
ev_marking.o: /usr/openwin/include/xview/drawable.h
ev_marking.o: /usr/openwin/include/xview/attrol.h
ev_marking.o: /usr/openwin/include/xview/svrimage.h
ev_marking.o: /usr/openwin/include/xview/frame.h
ev_marking.o: /usr/openwin/include/xview/openmenu.h
ev_marking.o: /usr/openwin/include/xview/canvas.h
ev_marking.o: /usr/openwin/include/xview/openwin.h
ev_marking.o: /usr/openwin/include/xview/panel.h
ev_marking.o: /usr/openwin/include/xview/font.h
ev_marking.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_marking.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_marking.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_marking.o: /usr/include/values.h
ev_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_reference.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_reference.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_reference.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_reference.o: /usr/include/bits/types.h /usr/include/libio.h
ev_reference.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_reference.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_reference.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_reference.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_reference.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_reference.o: /usr/include/time.h /usr/include/X11/X.h
ev_reference.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_reference.o: /usr/openwin/include/xview/xview.h
ev_reference.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_reference.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_reference.o: /usr/openwin/include/pixrect/pixrect.h
ev_reference.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_reference.o: /usr/openwin/include/pixrect/pr_util.h
ev_reference.o: /usr/openwin/include/pixrect/memvar.h
ev_reference.o: /usr/openwin/include/pixrect/pixfont.h
ev_reference.o: /usr/openwin/include/pixrect/traprop.h
ev_reference.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_reference.o: /usr/openwin/include/xview/xv_c_types.h
ev_reference.o: /usr/openwin/include/xview/generic.h
ev_reference.o: /usr/openwin/include/xview/pkg_public.h
ev_reference.o: /usr/openwin/include/xview/pkg.h
ev_reference.o: /usr/openwin/include/xview/attr.h
ev_reference.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_reference.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_reference.o: /usr/include/limits.h
ev_reference.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_reference.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_reference.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_reference.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_reference.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_reference.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_reference.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_reference.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_reference.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_reference.o: /usr/openwin/include/xview/xv_error.h
ev_reference.o: /usr/openwin/include/xview/sun.h
ev_reference.o: /usr/openwin/include/xview/server.h
ev_reference.o: /usr/openwin/include/xview/screen.h
ev_reference.o: /usr/openwin/include/xview/pixwin.h
ev_reference.o: /usr/openwin/include/xview/rect.h
ev_reference.o: /usr/openwin/include/xview/rectlist.h
ev_reference.o: /usr/openwin/include/xview/win_input.h
ev_reference.o: /usr/openwin/include/xview/win_event.h
ev_reference.o: /usr/openwin/include/xview/xv_version.h
ev_reference.o: /usr/openwin/include/xview/icon.h
ev_reference.o: /usr/openwin/include/xview/window.h
ev_reference.o: /usr/openwin/include/xview/drawable.h
ev_reference.o: /usr/openwin/include/xview/attrol.h
ev_reference.o: /usr/openwin/include/xview/svrimage.h
ev_reference.o: /usr/openwin/include/xview/frame.h
ev_reference.o: /usr/openwin/include/xview/openmenu.h
ev_reference.o: /usr/openwin/include/xview/canvas.h
ev_reference.o: /usr/openwin/include/xview/openwin.h
ev_reference.o: /usr/openwin/include/xview/panel.h
ev_reference.o: /usr/openwin/include/xview/font.h
ev_reference.o: /usr/openwin/include/xview/xv_xrect.h
ev_reference.o: /local/include/simpltsy.h /usr/include/math.h
ev_reference.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
ev_reference.o: /usr/include/bits/mathcalls.h /usr/include/values.h
ev_reference.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
ev_reference.o: color.h
ev_thresh.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
ev_thresh.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
ev_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
ev_thresh.o: /usr/include/bits/types.h /usr/include/libio.h
ev_thresh.o: /usr/include/_G_config.h /usr/include/wchar.h
ev_thresh.o: /usr/include/bits/wchar.h /usr/include/gconv.h
ev_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
ev_thresh.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
ev_thresh.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
ev_thresh.o: /usr/include/time.h /usr/include/X11/X.h
ev_thresh.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
ev_thresh.o: /usr/openwin/include/xview/xview.h
ev_thresh.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
ev_thresh.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
ev_thresh.o: /usr/openwin/include/pixrect/pixrect.h
ev_thresh.o: /usr/openwin/include/pixrect/pr_planegroups.h
ev_thresh.o: /usr/openwin/include/pixrect/pr_util.h
ev_thresh.o: /usr/openwin/include/pixrect/memvar.h
ev_thresh.o: /usr/openwin/include/pixrect/pixfont.h
ev_thresh.o: /usr/openwin/include/pixrect/traprop.h
ev_thresh.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
ev_thresh.o: /usr/openwin/include/xview/xv_c_types.h
ev_thresh.o: /usr/openwin/include/xview/generic.h
ev_thresh.o: /usr/openwin/include/xview/pkg_public.h
ev_thresh.o: /usr/openwin/include/xview/pkg.h
ev_thresh.o: /usr/openwin/include/xview/attr.h
ev_thresh.o: /usr/openwin/include/xview/base.h /usr/include/string.h
ev_thresh.o: /usr/include/malloc.h /usr/include/sys/param.h
ev_thresh.o: /usr/include/limits.h
ev_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
ev_thresh.o: /usr/include/linux/limits.h /usr/include/linux/param.h
ev_thresh.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
ev_thresh.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
ev_thresh.o: /usr/include/bits/resource.h /usr/include/bits/time.h
ev_thresh.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
ev_thresh.o: /usr/include/sys/time.h /usr/include/sys/select.h
ev_thresh.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
ev_thresh.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
ev_thresh.o: /usr/openwin/include/xview/xv_error.h
ev_thresh.o: /usr/openwin/include/xview/sun.h
ev_thresh.o: /usr/openwin/include/xview/server.h
ev_thresh.o: /usr/openwin/include/xview/screen.h
ev_thresh.o: /usr/openwin/include/xview/pixwin.h
ev_thresh.o: /usr/openwin/include/xview/rect.h
ev_thresh.o: /usr/openwin/include/xview/rectlist.h
ev_thresh.o: /usr/openwin/include/xview/win_input.h
ev_thresh.o: /usr/openwin/include/xview/win_event.h
ev_thresh.o: /usr/openwin/include/xview/xv_version.h
ev_thresh.o: /usr/openwin/include/xview/icon.h
ev_thresh.o: /usr/openwin/include/xview/window.h
ev_thresh.o: /usr/openwin/include/xview/drawable.h
ev_thresh.o: /usr/openwin/include/xview/attrol.h
ev_thresh.o: /usr/openwin/include/xview/svrimage.h
ev_thresh.o: /usr/openwin/include/xview/frame.h
ev_thresh.o: /usr/openwin/include/xview/openmenu.h
ev_thresh.o: /usr/openwin/include/xview/canvas.h
ev_thresh.o: /usr/openwin/include/xview/openwin.h
ev_thresh.o: /usr/openwin/include/xview/panel.h
ev_thresh.o: /usr/openwin/include/xview/font.h
ev_thresh.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
ev_thresh.o: /usr/include/math.h /usr/include/bits/huge_val.h
ev_thresh.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
ev_thresh.o: /usr/include/values.h
ev_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
expand.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
expand.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
expand.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
expand.o: /usr/include/bits/types.h /usr/include/libio.h
expand.o: /usr/include/_G_config.h /usr/include/wchar.h
expand.o: /usr/include/bits/wchar.h /usr/include/gconv.h
expand.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
expand.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
expand.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
expand.o: /usr/include/time.h /usr/include/X11/X.h
expand.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
expand.o: /usr/openwin/include/xview/xview.h
expand.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
expand.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
expand.o: /usr/openwin/include/pixrect/pixrect.h
expand.o: /usr/openwin/include/pixrect/pr_planegroups.h
expand.o: /usr/openwin/include/pixrect/pr_util.h
expand.o: /usr/openwin/include/pixrect/memvar.h
expand.o: /usr/openwin/include/pixrect/pixfont.h
expand.o: /usr/openwin/include/pixrect/traprop.h
expand.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
expand.o: /usr/openwin/include/xview/xv_c_types.h
expand.o: /usr/openwin/include/xview/generic.h
expand.o: /usr/openwin/include/xview/pkg_public.h
expand.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
expand.o: /usr/openwin/include/xview/base.h /usr/include/string.h
expand.o: /usr/include/malloc.h /usr/include/sys/param.h
expand.o: /usr/include/limits.h
expand.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
expand.o: /usr/include/linux/limits.h /usr/include/linux/param.h
expand.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
expand.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
expand.o: /usr/include/bits/resource.h /usr/include/bits/time.h
expand.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
expand.o: /usr/include/sys/time.h /usr/include/sys/select.h
expand.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
expand.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
expand.o: /usr/openwin/include/xview/xv_error.h
expand.o: /usr/openwin/include/xview/sun.h
expand.o: /usr/openwin/include/xview/server.h
expand.o: /usr/openwin/include/xview/screen.h
expand.o: /usr/openwin/include/xview/pixwin.h
expand.o: /usr/openwin/include/xview/rect.h
expand.o: /usr/openwin/include/xview/rectlist.h
expand.o: /usr/openwin/include/xview/win_input.h
expand.o: /usr/openwin/include/xview/win_event.h
expand.o: /usr/openwin/include/xview/xv_version.h
expand.o: /usr/openwin/include/xview/icon.h
expand.o: /usr/openwin/include/xview/window.h
expand.o: /usr/openwin/include/xview/drawable.h
expand.o: /usr/openwin/include/xview/attrol.h
expand.o: /usr/openwin/include/xview/svrimage.h
expand.o: /usr/openwin/include/xview/frame.h
expand.o: /usr/openwin/include/xview/openmenu.h
expand.o: /usr/openwin/include/xview/canvas.h
expand.o: /usr/openwin/include/xview/openwin.h
expand.o: /usr/openwin/include/xview/panel.h
expand.o: /usr/openwin/include/xview/font.h
expand.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
expand.o: /usr/include/math.h /usr/include/bits/huge_val.h
expand.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
expand.o: /usr/include/values.h
expand.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
extrema.o: /usr/include/values.h /usr/include/features.h
extrema.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
extrema.o: /usr/include/limits.h
extrema.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
extrema.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
find_formula.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
find_formula.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
find_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
find_formula.o: /usr/include/bits/types.h /usr/include/libio.h
find_formula.o: /usr/include/_G_config.h /usr/include/wchar.h
find_formula.o: /usr/include/bits/wchar.h /usr/include/gconv.h
find_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
find_formula.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
find_formula.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
find_formula.o: /usr/include/time.h /usr/include/X11/X.h
find_formula.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
find_formula.o: /usr/openwin/include/xview/xview.h
find_formula.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
find_formula.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
find_formula.o: /usr/openwin/include/pixrect/pixrect.h
find_formula.o: /usr/openwin/include/pixrect/pr_planegroups.h
find_formula.o: /usr/openwin/include/pixrect/pr_util.h
find_formula.o: /usr/openwin/include/pixrect/memvar.h
find_formula.o: /usr/openwin/include/pixrect/pixfont.h
find_formula.o: /usr/openwin/include/pixrect/traprop.h
find_formula.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
find_formula.o: /usr/openwin/include/xview/xv_c_types.h
find_formula.o: /usr/openwin/include/xview/generic.h
find_formula.o: /usr/openwin/include/xview/pkg_public.h
find_formula.o: /usr/openwin/include/xview/pkg.h
find_formula.o: /usr/openwin/include/xview/attr.h
find_formula.o: /usr/openwin/include/xview/base.h /usr/include/string.h
find_formula.o: /usr/include/malloc.h /usr/include/sys/param.h
find_formula.o: /usr/include/limits.h
find_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
find_formula.o: /usr/include/linux/limits.h /usr/include/linux/param.h
find_formula.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
find_formula.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
find_formula.o: /usr/include/bits/resource.h /usr/include/bits/time.h
find_formula.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
find_formula.o: /usr/include/sys/time.h /usr/include/sys/select.h
find_formula.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
find_formula.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
find_formula.o: /usr/openwin/include/xview/xv_error.h
find_formula.o: /usr/openwin/include/xview/sun.h
find_formula.o: /usr/openwin/include/xview/server.h
find_formula.o: /usr/openwin/include/xview/screen.h
find_formula.o: /usr/openwin/include/xview/pixwin.h
find_formula.o: /usr/openwin/include/xview/rect.h
find_formula.o: /usr/openwin/include/xview/rectlist.h
find_formula.o: /usr/openwin/include/xview/win_input.h
find_formula.o: /usr/openwin/include/xview/win_event.h
find_formula.o: /usr/openwin/include/xview/xv_version.h
find_formula.o: /usr/openwin/include/xview/icon.h
find_formula.o: /usr/openwin/include/xview/window.h
find_formula.o: /usr/openwin/include/xview/drawable.h
find_formula.o: /usr/openwin/include/xview/attrol.h
find_formula.o: /usr/openwin/include/xview/svrimage.h
find_formula.o: /usr/openwin/include/xview/frame.h
find_formula.o: /usr/openwin/include/xview/openmenu.h
find_formula.o: /usr/openwin/include/xview/canvas.h
find_formula.o: /usr/openwin/include/xview/openwin.h
find_formula.o: /usr/openwin/include/xview/panel.h
find_formula.o: /usr/openwin/include/xview/font.h
find_formula.o: /usr/openwin/include/xview/xv_xrect.h
find_formula.o: /local/include/simpltsy.h /usr/include/math.h
find_formula.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
find_formula.o: /usr/include/bits/mathcalls.h /usr/include/values.h
find_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
find_formula.o: /home/wybo/include/elements.h
find_nearest_regions.o: SimSpec.h /usr/include/stdio.h
find_nearest_regions.o: /usr/include/features.h /usr/include/sys/cdefs.h
find_nearest_regions.o: /usr/include/gnu/stubs.h
find_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
find_nearest_regions.o: /usr/include/bits/types.h /usr/include/libio.h
find_nearest_regions.o: /usr/include/_G_config.h /usr/include/wchar.h
find_nearest_regions.o: /usr/include/bits/wchar.h /usr/include/gconv.h
find_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
find_nearest_regions.o: /usr/include/bits/stdio_lim.h
find_nearest_regions.o: /local/include/simplot.h /usr/include/X11/Xlib.h
find_nearest_regions.o: /usr/include/sys/types.h /usr/include/time.h
find_nearest_regions.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
find_nearest_regions.o: /usr/include/X11/Xosdefs.h
find_nearest_regions.o: /usr/openwin/include/xview/xview.h
find_nearest_regions.o: /usr/openwin/include/xview/xview_xvin.h
find_nearest_regions.o: /usr/include/signal.h /usr/include/bits/sigset.h
find_nearest_regions.o: /usr/include/bits/signum.h
find_nearest_regions.o: /usr/openwin/include/pixrect/pixrect.h
find_nearest_regions.o: /usr/openwin/include/pixrect/pr_planegroups.h
find_nearest_regions.o: /usr/openwin/include/pixrect/pr_util.h
find_nearest_regions.o: /usr/openwin/include/pixrect/memvar.h
find_nearest_regions.o: /usr/openwin/include/pixrect/pixfont.h
find_nearest_regions.o: /usr/openwin/include/pixrect/traprop.h
find_nearest_regions.o: /usr/openwin/include/pixrect/pr_line.h
find_nearest_regions.o: /usr/include/stdlib.h
find_nearest_regions.o: /usr/openwin/include/xview/xv_c_types.h
find_nearest_regions.o: /usr/openwin/include/xview/generic.h
find_nearest_regions.o: /usr/openwin/include/xview/pkg_public.h
find_nearest_regions.o: /usr/openwin/include/xview/pkg.h
find_nearest_regions.o: /usr/openwin/include/xview/attr.h
find_nearest_regions.o: /usr/openwin/include/xview/base.h
find_nearest_regions.o: /usr/include/string.h /usr/include/malloc.h
find_nearest_regions.o: /usr/include/sys/param.h /usr/include/limits.h
find_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
find_nearest_regions.o: /usr/include/linux/limits.h
find_nearest_regions.o: /usr/include/linux/param.h /usr/include/asm/param.h
find_nearest_regions.o: /usr/openwin/include/xview/notify.h
find_nearest_regions.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
find_nearest_regions.o: /usr/include/bits/resource.h /usr/include/bits/time.h
find_nearest_regions.o: /usr/include/bits/waitflags.h
find_nearest_regions.o: /usr/include/bits/waitstatus.h
find_nearest_regions.o: /usr/include/sys/time.h /usr/include/sys/select.h
find_nearest_regions.o: /usr/include/bits/select.h
find_nearest_regions.o: /usr/include/sys/ucontext.h
find_nearest_regions.o: /usr/include/bits/sigcontext.h
find_nearest_regions.o: /usr/include/asm/sigcontext.h
find_nearest_regions.o: /usr/openwin/include/xview/xv_error.h
find_nearest_regions.o: /usr/openwin/include/xview/sun.h
find_nearest_regions.o: /usr/openwin/include/xview/server.h
find_nearest_regions.o: /usr/openwin/include/xview/screen.h
find_nearest_regions.o: /usr/openwin/include/xview/pixwin.h
find_nearest_regions.o: /usr/openwin/include/xview/rect.h
find_nearest_regions.o: /usr/openwin/include/xview/rectlist.h
find_nearest_regions.o: /usr/openwin/include/xview/win_input.h
find_nearest_regions.o: /usr/openwin/include/xview/win_event.h
find_nearest_regions.o: /usr/openwin/include/xview/xv_version.h
find_nearest_regions.o: /usr/openwin/include/xview/icon.h
find_nearest_regions.o: /usr/openwin/include/xview/window.h
find_nearest_regions.o: /usr/openwin/include/xview/drawable.h
find_nearest_regions.o: /usr/openwin/include/xview/attrol.h
find_nearest_regions.o: /usr/openwin/include/xview/svrimage.h
find_nearest_regions.o: /usr/openwin/include/xview/frame.h
find_nearest_regions.o: /usr/openwin/include/xview/openmenu.h
find_nearest_regions.o: /usr/openwin/include/xview/canvas.h
find_nearest_regions.o: /usr/openwin/include/xview/openwin.h
find_nearest_regions.o: /usr/openwin/include/xview/panel.h
find_nearest_regions.o: /usr/openwin/include/xview/font.h
find_nearest_regions.o: /usr/openwin/include/xview/xv_xrect.h
find_nearest_regions.o: /local/include/simpltsy.h /usr/include/math.h
find_nearest_regions.o: /usr/include/bits/huge_val.h
find_nearest_regions.o: /usr/include/bits/mathdef.h
find_nearest_regions.o: /usr/include/bits/mathcalls.h /usr/include/values.h
find_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
find_peaks.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
find_peaks.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
find_peaks.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
find_peaks.o: /usr/include/bits/types.h /usr/include/libio.h
find_peaks.o: /usr/include/_G_config.h /usr/include/wchar.h
find_peaks.o: /usr/include/bits/wchar.h /usr/include/gconv.h
find_peaks.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
find_peaks.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
find_peaks.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
find_peaks.o: /usr/include/time.h /usr/include/X11/X.h
find_peaks.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
find_peaks.o: /usr/openwin/include/xview/xview.h
find_peaks.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
find_peaks.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
find_peaks.o: /usr/openwin/include/pixrect/pixrect.h
find_peaks.o: /usr/openwin/include/pixrect/pr_planegroups.h
find_peaks.o: /usr/openwin/include/pixrect/pr_util.h
find_peaks.o: /usr/openwin/include/pixrect/memvar.h
find_peaks.o: /usr/openwin/include/pixrect/pixfont.h
find_peaks.o: /usr/openwin/include/pixrect/traprop.h
find_peaks.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
find_peaks.o: /usr/openwin/include/xview/xv_c_types.h
find_peaks.o: /usr/openwin/include/xview/generic.h
find_peaks.o: /usr/openwin/include/xview/pkg_public.h
find_peaks.o: /usr/openwin/include/xview/pkg.h
find_peaks.o: /usr/openwin/include/xview/attr.h
find_peaks.o: /usr/openwin/include/xview/base.h /usr/include/string.h
find_peaks.o: /usr/include/malloc.h /usr/include/sys/param.h
find_peaks.o: /usr/include/limits.h
find_peaks.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
find_peaks.o: /usr/include/linux/limits.h /usr/include/linux/param.h
find_peaks.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
find_peaks.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
find_peaks.o: /usr/include/bits/resource.h /usr/include/bits/time.h
find_peaks.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
find_peaks.o: /usr/include/sys/time.h /usr/include/sys/select.h
find_peaks.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
find_peaks.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
find_peaks.o: /usr/openwin/include/xview/xv_error.h
find_peaks.o: /usr/openwin/include/xview/sun.h
find_peaks.o: /usr/openwin/include/xview/server.h
find_peaks.o: /usr/openwin/include/xview/screen.h
find_peaks.o: /usr/openwin/include/xview/pixwin.h
find_peaks.o: /usr/openwin/include/xview/rect.h
find_peaks.o: /usr/openwin/include/xview/rectlist.h
find_peaks.o: /usr/openwin/include/xview/win_input.h
find_peaks.o: /usr/openwin/include/xview/win_event.h
find_peaks.o: /usr/openwin/include/xview/xv_version.h
find_peaks.o: /usr/openwin/include/xview/icon.h
find_peaks.o: /usr/openwin/include/xview/window.h
find_peaks.o: /usr/openwin/include/xview/drawable.h
find_peaks.o: /usr/openwin/include/xview/attrol.h
find_peaks.o: /usr/openwin/include/xview/svrimage.h
find_peaks.o: /usr/openwin/include/xview/frame.h
find_peaks.o: /usr/openwin/include/xview/openmenu.h
find_peaks.o: /usr/openwin/include/xview/canvas.h
find_peaks.o: /usr/openwin/include/xview/openwin.h
find_peaks.o: /usr/openwin/include/xview/panel.h
find_peaks.o: /usr/openwin/include/xview/font.h
find_peaks.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
find_peaks.o: /usr/include/math.h /usr/include/bits/huge_val.h
find_peaks.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
find_peaks.o: /usr/include/values.h
find_peaks.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
find_regions.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
find_regions.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
find_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
find_regions.o: /usr/include/bits/types.h /usr/include/libio.h
find_regions.o: /usr/include/_G_config.h /usr/include/wchar.h
find_regions.o: /usr/include/bits/wchar.h /usr/include/gconv.h
find_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
find_regions.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
find_regions.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
find_regions.o: /usr/include/time.h /usr/include/X11/X.h
find_regions.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
find_regions.o: /usr/openwin/include/xview/xview.h
find_regions.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
find_regions.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
find_regions.o: /usr/openwin/include/pixrect/pixrect.h
find_regions.o: /usr/openwin/include/pixrect/pr_planegroups.h
find_regions.o: /usr/openwin/include/pixrect/pr_util.h
find_regions.o: /usr/openwin/include/pixrect/memvar.h
find_regions.o: /usr/openwin/include/pixrect/pixfont.h
find_regions.o: /usr/openwin/include/pixrect/traprop.h
find_regions.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
find_regions.o: /usr/openwin/include/xview/xv_c_types.h
find_regions.o: /usr/openwin/include/xview/generic.h
find_regions.o: /usr/openwin/include/xview/pkg_public.h
find_regions.o: /usr/openwin/include/xview/pkg.h
find_regions.o: /usr/openwin/include/xview/attr.h
find_regions.o: /usr/openwin/include/xview/base.h /usr/include/string.h
find_regions.o: /usr/include/malloc.h /usr/include/sys/param.h
find_regions.o: /usr/include/limits.h
find_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
find_regions.o: /usr/include/linux/limits.h /usr/include/linux/param.h
find_regions.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
find_regions.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
find_regions.o: /usr/include/bits/resource.h /usr/include/bits/time.h
find_regions.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
find_regions.o: /usr/include/sys/time.h /usr/include/sys/select.h
find_regions.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
find_regions.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
find_regions.o: /usr/openwin/include/xview/xv_error.h
find_regions.o: /usr/openwin/include/xview/sun.h
find_regions.o: /usr/openwin/include/xview/server.h
find_regions.o: /usr/openwin/include/xview/screen.h
find_regions.o: /usr/openwin/include/xview/pixwin.h
find_regions.o: /usr/openwin/include/xview/rect.h
find_regions.o: /usr/openwin/include/xview/rectlist.h
find_regions.o: /usr/openwin/include/xview/win_input.h
find_regions.o: /usr/openwin/include/xview/win_event.h
find_regions.o: /usr/openwin/include/xview/xv_version.h
find_regions.o: /usr/openwin/include/xview/icon.h
find_regions.o: /usr/openwin/include/xview/window.h
find_regions.o: /usr/openwin/include/xview/drawable.h
find_regions.o: /usr/openwin/include/xview/attrol.h
find_regions.o: /usr/openwin/include/xview/svrimage.h
find_regions.o: /usr/openwin/include/xview/frame.h
find_regions.o: /usr/openwin/include/xview/openmenu.h
find_regions.o: /usr/openwin/include/xview/canvas.h
find_regions.o: /usr/openwin/include/xview/openwin.h
find_regions.o: /usr/openwin/include/xview/panel.h
find_regions.o: /usr/openwin/include/xview/font.h
find_regions.o: /usr/openwin/include/xview/xv_xrect.h
find_regions.o: /local/include/simpltsy.h /usr/include/math.h
find_regions.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
find_regions.o: /usr/include/bits/mathcalls.h /usr/include/values.h
find_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
finish_base_corr.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
finish_base_corr.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
finish_base_corr.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
finish_base_corr.o: /usr/include/bits/types.h /usr/include/libio.h
finish_base_corr.o: /usr/include/_G_config.h /usr/include/wchar.h
finish_base_corr.o: /usr/include/bits/wchar.h /usr/include/gconv.h
finish_base_corr.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
finish_base_corr.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
finish_base_corr.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
finish_base_corr.o: /usr/include/time.h /usr/include/X11/X.h
finish_base_corr.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
finish_base_corr.o: /usr/openwin/include/xview/xview.h
finish_base_corr.o: /usr/openwin/include/xview/xview_xvin.h
finish_base_corr.o: /usr/include/signal.h /usr/include/bits/sigset.h
finish_base_corr.o: /usr/include/bits/signum.h
finish_base_corr.o: /usr/openwin/include/pixrect/pixrect.h
finish_base_corr.o: /usr/openwin/include/pixrect/pr_planegroups.h
finish_base_corr.o: /usr/openwin/include/pixrect/pr_util.h
finish_base_corr.o: /usr/openwin/include/pixrect/memvar.h
finish_base_corr.o: /usr/openwin/include/pixrect/pixfont.h
finish_base_corr.o: /usr/openwin/include/pixrect/traprop.h
finish_base_corr.o: /usr/openwin/include/pixrect/pr_line.h
finish_base_corr.o: /usr/include/stdlib.h
finish_base_corr.o: /usr/openwin/include/xview/xv_c_types.h
finish_base_corr.o: /usr/openwin/include/xview/generic.h
finish_base_corr.o: /usr/openwin/include/xview/pkg_public.h
finish_base_corr.o: /usr/openwin/include/xview/pkg.h
finish_base_corr.o: /usr/openwin/include/xview/attr.h
finish_base_corr.o: /usr/openwin/include/xview/base.h /usr/include/string.h
finish_base_corr.o: /usr/include/malloc.h /usr/include/sys/param.h
finish_base_corr.o: /usr/include/limits.h
finish_base_corr.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
finish_base_corr.o: /usr/include/linux/limits.h /usr/include/linux/param.h
finish_base_corr.o: /usr/include/asm/param.h
finish_base_corr.o: /usr/openwin/include/xview/notify.h
finish_base_corr.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
finish_base_corr.o: /usr/include/bits/resource.h /usr/include/bits/time.h
finish_base_corr.o: /usr/include/bits/waitflags.h
finish_base_corr.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
finish_base_corr.o: /usr/include/sys/select.h /usr/include/bits/select.h
finish_base_corr.o: /usr/include/sys/ucontext.h
finish_base_corr.o: /usr/include/bits/sigcontext.h
finish_base_corr.o: /usr/include/asm/sigcontext.h
finish_base_corr.o: /usr/openwin/include/xview/xv_error.h
finish_base_corr.o: /usr/openwin/include/xview/sun.h
finish_base_corr.o: /usr/openwin/include/xview/server.h
finish_base_corr.o: /usr/openwin/include/xview/screen.h
finish_base_corr.o: /usr/openwin/include/xview/pixwin.h
finish_base_corr.o: /usr/openwin/include/xview/rect.h
finish_base_corr.o: /usr/openwin/include/xview/rectlist.h
finish_base_corr.o: /usr/openwin/include/xview/win_input.h
finish_base_corr.o: /usr/openwin/include/xview/win_event.h
finish_base_corr.o: /usr/openwin/include/xview/xv_version.h
finish_base_corr.o: /usr/openwin/include/xview/icon.h
finish_base_corr.o: /usr/openwin/include/xview/window.h
finish_base_corr.o: /usr/openwin/include/xview/drawable.h
finish_base_corr.o: /usr/openwin/include/xview/attrol.h
finish_base_corr.o: /usr/openwin/include/xview/svrimage.h
finish_base_corr.o: /usr/openwin/include/xview/frame.h
finish_base_corr.o: /usr/openwin/include/xview/openmenu.h
finish_base_corr.o: /usr/openwin/include/xview/canvas.h
finish_base_corr.o: /usr/openwin/include/xview/openwin.h
finish_base_corr.o: /usr/openwin/include/xview/panel.h
finish_base_corr.o: /usr/openwin/include/xview/font.h
finish_base_corr.o: /usr/openwin/include/xview/xv_xrect.h
finish_base_corr.o: /local/include/simpltsy.h /usr/include/math.h
finish_base_corr.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
finish_base_corr.o: /usr/include/bits/mathcalls.h /usr/include/values.h
finish_base_corr.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
init_X.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
init_X.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
init_X.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
init_X.o: /usr/include/bits/types.h /usr/include/libio.h
init_X.o: /usr/include/_G_config.h /usr/include/wchar.h
init_X.o: /usr/include/bits/wchar.h /usr/include/gconv.h
init_X.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
init_X.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
init_X.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
init_X.o: /usr/include/time.h /usr/include/X11/X.h
init_X.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
init_X.o: /usr/openwin/include/xview/xview.h
init_X.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
init_X.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
init_X.o: /usr/openwin/include/pixrect/pixrect.h
init_X.o: /usr/openwin/include/pixrect/pr_planegroups.h
init_X.o: /usr/openwin/include/pixrect/pr_util.h
init_X.o: /usr/openwin/include/pixrect/memvar.h
init_X.o: /usr/openwin/include/pixrect/pixfont.h
init_X.o: /usr/openwin/include/pixrect/traprop.h
init_X.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
init_X.o: /usr/openwin/include/xview/xv_c_types.h
init_X.o: /usr/openwin/include/xview/generic.h
init_X.o: /usr/openwin/include/xview/pkg_public.h
init_X.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
init_X.o: /usr/openwin/include/xview/base.h /usr/include/string.h
init_X.o: /usr/include/malloc.h /usr/include/sys/param.h
init_X.o: /usr/include/limits.h
init_X.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
init_X.o: /usr/include/linux/limits.h /usr/include/linux/param.h
init_X.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
init_X.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
init_X.o: /usr/include/bits/resource.h /usr/include/bits/time.h
init_X.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
init_X.o: /usr/include/sys/time.h /usr/include/sys/select.h
init_X.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
init_X.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
init_X.o: /usr/openwin/include/xview/xv_error.h
init_X.o: /usr/openwin/include/xview/sun.h
init_X.o: /usr/openwin/include/xview/server.h
init_X.o: /usr/openwin/include/xview/screen.h
init_X.o: /usr/openwin/include/xview/pixwin.h
init_X.o: /usr/openwin/include/xview/rect.h
init_X.o: /usr/openwin/include/xview/rectlist.h
init_X.o: /usr/openwin/include/xview/win_input.h
init_X.o: /usr/openwin/include/xview/win_event.h
init_X.o: /usr/openwin/include/xview/xv_version.h
init_X.o: /usr/openwin/include/xview/icon.h
init_X.o: /usr/openwin/include/xview/window.h
init_X.o: /usr/openwin/include/xview/drawable.h
init_X.o: /usr/openwin/include/xview/attrol.h
init_X.o: /usr/openwin/include/xview/svrimage.h
init_X.o: /usr/openwin/include/xview/frame.h
init_X.o: /usr/openwin/include/xview/openmenu.h
init_X.o: /usr/openwin/include/xview/canvas.h
init_X.o: /usr/openwin/include/xview/openwin.h
init_X.o: /usr/openwin/include/xview/panel.h
init_X.o: /usr/openwin/include/xview/font.h
init_X.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
init_X.o: /usr/include/math.h /usr/include/bits/huge_val.h
init_X.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
init_X.o: /usr/include/values.h
init_X.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
integrate.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
integrate.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
integrate.o: /usr/include/bits/types.h /usr/include/libio.h
integrate.o: /usr/include/_G_config.h /usr/include/wchar.h
integrate.o: /usr/include/bits/wchar.h /usr/include/gconv.h
integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
integrate.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
integrate.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
integrate.o: /usr/include/time.h /usr/include/X11/X.h
integrate.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
integrate.o: /usr/openwin/include/xview/xview.h
integrate.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
integrate.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
integrate.o: /usr/openwin/include/pixrect/pixrect.h
integrate.o: /usr/openwin/include/pixrect/pr_planegroups.h
integrate.o: /usr/openwin/include/pixrect/pr_util.h
integrate.o: /usr/openwin/include/pixrect/memvar.h
integrate.o: /usr/openwin/include/pixrect/pixfont.h
integrate.o: /usr/openwin/include/pixrect/traprop.h
integrate.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
integrate.o: /usr/openwin/include/xview/xv_c_types.h
integrate.o: /usr/openwin/include/xview/generic.h
integrate.o: /usr/openwin/include/xview/pkg_public.h
integrate.o: /usr/openwin/include/xview/pkg.h
integrate.o: /usr/openwin/include/xview/attr.h
integrate.o: /usr/openwin/include/xview/base.h /usr/include/string.h
integrate.o: /usr/include/malloc.h /usr/include/sys/param.h
integrate.o: /usr/include/limits.h
integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
integrate.o: /usr/include/linux/limits.h /usr/include/linux/param.h
integrate.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
integrate.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
integrate.o: /usr/include/bits/resource.h /usr/include/bits/time.h
integrate.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
integrate.o: /usr/include/sys/time.h /usr/include/sys/select.h
integrate.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
integrate.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
integrate.o: /usr/openwin/include/xview/xv_error.h
integrate.o: /usr/openwin/include/xview/sun.h
integrate.o: /usr/openwin/include/xview/server.h
integrate.o: /usr/openwin/include/xview/screen.h
integrate.o: /usr/openwin/include/xview/pixwin.h
integrate.o: /usr/openwin/include/xview/rect.h
integrate.o: /usr/openwin/include/xview/rectlist.h
integrate.o: /usr/openwin/include/xview/win_input.h
integrate.o: /usr/openwin/include/xview/win_event.h
integrate.o: /usr/openwin/include/xview/xv_version.h
integrate.o: /usr/openwin/include/xview/icon.h
integrate.o: /usr/openwin/include/xview/window.h
integrate.o: /usr/openwin/include/xview/drawable.h
integrate.o: /usr/openwin/include/xview/attrol.h
integrate.o: /usr/openwin/include/xview/svrimage.h
integrate.o: /usr/openwin/include/xview/frame.h
integrate.o: /usr/openwin/include/xview/openmenu.h
integrate.o: /usr/openwin/include/xview/canvas.h
integrate.o: /usr/openwin/include/xview/openwin.h
integrate.o: /usr/openwin/include/xview/panel.h
integrate.o: /usr/openwin/include/xview/font.h
integrate.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
integrate.o: /usr/include/math.h /usr/include/bits/huge_val.h
integrate.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
integrate.o: /usr/include/values.h
integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
integrate_clear.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
integrate_clear.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
integrate_clear.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
integrate_clear.o: /usr/include/bits/types.h /usr/include/libio.h
integrate_clear.o: /usr/include/_G_config.h /usr/include/wchar.h
integrate_clear.o: /usr/include/bits/wchar.h /usr/include/gconv.h
integrate_clear.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
integrate_clear.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
integrate_clear.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
integrate_clear.o: /usr/include/time.h /usr/include/X11/X.h
integrate_clear.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
integrate_clear.o: /usr/openwin/include/xview/xview.h
integrate_clear.o: /usr/openwin/include/xview/xview_xvin.h
integrate_clear.o: /usr/include/signal.h /usr/include/bits/sigset.h
integrate_clear.o: /usr/include/bits/signum.h
integrate_clear.o: /usr/openwin/include/pixrect/pixrect.h
integrate_clear.o: /usr/openwin/include/pixrect/pr_planegroups.h
integrate_clear.o: /usr/openwin/include/pixrect/pr_util.h
integrate_clear.o: /usr/openwin/include/pixrect/memvar.h
integrate_clear.o: /usr/openwin/include/pixrect/pixfont.h
integrate_clear.o: /usr/openwin/include/pixrect/traprop.h
integrate_clear.o: /usr/openwin/include/pixrect/pr_line.h
integrate_clear.o: /usr/include/stdlib.h
integrate_clear.o: /usr/openwin/include/xview/xv_c_types.h
integrate_clear.o: /usr/openwin/include/xview/generic.h
integrate_clear.o: /usr/openwin/include/xview/pkg_public.h
integrate_clear.o: /usr/openwin/include/xview/pkg.h
integrate_clear.o: /usr/openwin/include/xview/attr.h
integrate_clear.o: /usr/openwin/include/xview/base.h /usr/include/string.h
integrate_clear.o: /usr/include/malloc.h /usr/include/sys/param.h
integrate_clear.o: /usr/include/limits.h
integrate_clear.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
integrate_clear.o: /usr/include/linux/limits.h /usr/include/linux/param.h
integrate_clear.o: /usr/include/asm/param.h
integrate_clear.o: /usr/openwin/include/xview/notify.h
integrate_clear.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
integrate_clear.o: /usr/include/bits/resource.h /usr/include/bits/time.h
integrate_clear.o: /usr/include/bits/waitflags.h
integrate_clear.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
integrate_clear.o: /usr/include/sys/select.h /usr/include/bits/select.h
integrate_clear.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
integrate_clear.o: /usr/include/asm/sigcontext.h
integrate_clear.o: /usr/openwin/include/xview/xv_error.h
integrate_clear.o: /usr/openwin/include/xview/sun.h
integrate_clear.o: /usr/openwin/include/xview/server.h
integrate_clear.o: /usr/openwin/include/xview/screen.h
integrate_clear.o: /usr/openwin/include/xview/pixwin.h
integrate_clear.o: /usr/openwin/include/xview/rect.h
integrate_clear.o: /usr/openwin/include/xview/rectlist.h
integrate_clear.o: /usr/openwin/include/xview/win_input.h
integrate_clear.o: /usr/openwin/include/xview/win_event.h
integrate_clear.o: /usr/openwin/include/xview/xv_version.h
integrate_clear.o: /usr/openwin/include/xview/icon.h
integrate_clear.o: /usr/openwin/include/xview/window.h
integrate_clear.o: /usr/openwin/include/xview/drawable.h
integrate_clear.o: /usr/openwin/include/xview/attrol.h
integrate_clear.o: /usr/openwin/include/xview/svrimage.h
integrate_clear.o: /usr/openwin/include/xview/frame.h
integrate_clear.o: /usr/openwin/include/xview/openmenu.h
integrate_clear.o: /usr/openwin/include/xview/canvas.h
integrate_clear.o: /usr/openwin/include/xview/openwin.h
integrate_clear.o: /usr/openwin/include/xview/panel.h
integrate_clear.o: /usr/openwin/include/xview/font.h
integrate_clear.o: /usr/openwin/include/xview/xv_xrect.h
integrate_clear.o: /local/include/simpltsy.h /usr/include/math.h
integrate_clear.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
integrate_clear.o: /usr/include/bits/mathcalls.h /usr/include/values.h
integrate_clear.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
itox.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
itox.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
itox.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
itox.o: /usr/include/bits/types.h /usr/include/libio.h
itox.o: /usr/include/_G_config.h /usr/include/wchar.h
itox.o: /usr/include/bits/wchar.h /usr/include/gconv.h
itox.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
itox.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
itox.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
itox.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
itox.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
itox.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
itox.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
itox.o: /usr/openwin/include/pixrect/pixrect.h
itox.o: /usr/openwin/include/pixrect/pr_planegroups.h
itox.o: /usr/openwin/include/pixrect/pr_util.h
itox.o: /usr/openwin/include/pixrect/memvar.h
itox.o: /usr/openwin/include/pixrect/pixfont.h
itox.o: /usr/openwin/include/pixrect/traprop.h
itox.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
itox.o: /usr/openwin/include/xview/xv_c_types.h
itox.o: /usr/openwin/include/xview/generic.h
itox.o: /usr/openwin/include/xview/pkg_public.h
itox.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
itox.o: /usr/openwin/include/xview/base.h /usr/include/string.h
itox.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
itox.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
itox.o: /usr/include/linux/limits.h /usr/include/linux/param.h
itox.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
itox.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
itox.o: /usr/include/bits/resource.h /usr/include/bits/time.h
itox.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
itox.o: /usr/include/sys/time.h /usr/include/sys/select.h
itox.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
itox.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
itox.o: /usr/openwin/include/xview/xv_error.h
itox.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
itox.o: /usr/openwin/include/xview/screen.h
itox.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
itox.o: /usr/openwin/include/xview/rectlist.h
itox.o: /usr/openwin/include/xview/win_input.h
itox.o: /usr/openwin/include/xview/win_event.h
itox.o: /usr/openwin/include/xview/xv_version.h
itox.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
itox.o: /usr/openwin/include/xview/drawable.h
itox.o: /usr/openwin/include/xview/attrol.h
itox.o: /usr/openwin/include/xview/svrimage.h
itox.o: /usr/openwin/include/xview/frame.h
itox.o: /usr/openwin/include/xview/openmenu.h
itox.o: /usr/openwin/include/xview/canvas.h
itox.o: /usr/openwin/include/xview/openwin.h
itox.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
itox.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
itox.o: /usr/include/math.h /usr/include/bits/huge_val.h
itox.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
itox.o: /usr/include/values.h
itox.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
join_nearest_regions.o: SimSpec.h /usr/include/stdio.h
join_nearest_regions.o: /usr/include/features.h /usr/include/sys/cdefs.h
join_nearest_regions.o: /usr/include/gnu/stubs.h
join_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
join_nearest_regions.o: /usr/include/bits/types.h /usr/include/libio.h
join_nearest_regions.o: /usr/include/_G_config.h /usr/include/wchar.h
join_nearest_regions.o: /usr/include/bits/wchar.h /usr/include/gconv.h
join_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
join_nearest_regions.o: /usr/include/bits/stdio_lim.h
join_nearest_regions.o: /local/include/simplot.h /usr/include/X11/Xlib.h
join_nearest_regions.o: /usr/include/sys/types.h /usr/include/time.h
join_nearest_regions.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
join_nearest_regions.o: /usr/include/X11/Xosdefs.h
join_nearest_regions.o: /usr/openwin/include/xview/xview.h
join_nearest_regions.o: /usr/openwin/include/xview/xview_xvin.h
join_nearest_regions.o: /usr/include/signal.h /usr/include/bits/sigset.h
join_nearest_regions.o: /usr/include/bits/signum.h
join_nearest_regions.o: /usr/openwin/include/pixrect/pixrect.h
join_nearest_regions.o: /usr/openwin/include/pixrect/pr_planegroups.h
join_nearest_regions.o: /usr/openwin/include/pixrect/pr_util.h
join_nearest_regions.o: /usr/openwin/include/pixrect/memvar.h
join_nearest_regions.o: /usr/openwin/include/pixrect/pixfont.h
join_nearest_regions.o: /usr/openwin/include/pixrect/traprop.h
join_nearest_regions.o: /usr/openwin/include/pixrect/pr_line.h
join_nearest_regions.o: /usr/include/stdlib.h
join_nearest_regions.o: /usr/openwin/include/xview/xv_c_types.h
join_nearest_regions.o: /usr/openwin/include/xview/generic.h
join_nearest_regions.o: /usr/openwin/include/xview/pkg_public.h
join_nearest_regions.o: /usr/openwin/include/xview/pkg.h
join_nearest_regions.o: /usr/openwin/include/xview/attr.h
join_nearest_regions.o: /usr/openwin/include/xview/base.h
join_nearest_regions.o: /usr/include/string.h /usr/include/malloc.h
join_nearest_regions.o: /usr/include/sys/param.h /usr/include/limits.h
join_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
join_nearest_regions.o: /usr/include/linux/limits.h
join_nearest_regions.o: /usr/include/linux/param.h /usr/include/asm/param.h
join_nearest_regions.o: /usr/openwin/include/xview/notify.h
join_nearest_regions.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
join_nearest_regions.o: /usr/include/bits/resource.h /usr/include/bits/time.h
join_nearest_regions.o: /usr/include/bits/waitflags.h
join_nearest_regions.o: /usr/include/bits/waitstatus.h
join_nearest_regions.o: /usr/include/sys/time.h /usr/include/sys/select.h
join_nearest_regions.o: /usr/include/bits/select.h
join_nearest_regions.o: /usr/include/sys/ucontext.h
join_nearest_regions.o: /usr/include/bits/sigcontext.h
join_nearest_regions.o: /usr/include/asm/sigcontext.h
join_nearest_regions.o: /usr/openwin/include/xview/xv_error.h
join_nearest_regions.o: /usr/openwin/include/xview/sun.h
join_nearest_regions.o: /usr/openwin/include/xview/server.h
join_nearest_regions.o: /usr/openwin/include/xview/screen.h
join_nearest_regions.o: /usr/openwin/include/xview/pixwin.h
join_nearest_regions.o: /usr/openwin/include/xview/rect.h
join_nearest_regions.o: /usr/openwin/include/xview/rectlist.h
join_nearest_regions.o: /usr/openwin/include/xview/win_input.h
join_nearest_regions.o: /usr/openwin/include/xview/win_event.h
join_nearest_regions.o: /usr/openwin/include/xview/xv_version.h
join_nearest_regions.o: /usr/openwin/include/xview/icon.h
join_nearest_regions.o: /usr/openwin/include/xview/window.h
join_nearest_regions.o: /usr/openwin/include/xview/drawable.h
join_nearest_regions.o: /usr/openwin/include/xview/attrol.h
join_nearest_regions.o: /usr/openwin/include/xview/svrimage.h
join_nearest_regions.o: /usr/openwin/include/xview/frame.h
join_nearest_regions.o: /usr/openwin/include/xview/openmenu.h
join_nearest_regions.o: /usr/openwin/include/xview/canvas.h
join_nearest_regions.o: /usr/openwin/include/xview/openwin.h
join_nearest_regions.o: /usr/openwin/include/xview/panel.h
join_nearest_regions.o: /usr/openwin/include/xview/font.h
join_nearest_regions.o: /usr/openwin/include/xview/xv_xrect.h
join_nearest_regions.o: /local/include/simpltsy.h /usr/include/math.h
join_nearest_regions.o: /usr/include/bits/huge_val.h
join_nearest_regions.o: /usr/include/bits/mathdef.h
join_nearest_regions.o: /usr/include/bits/mathcalls.h /usr/include/values.h
join_nearest_regions.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
list.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
list.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
list.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
list.o: /usr/include/bits/types.h /usr/include/libio.h
list.o: /usr/include/_G_config.h /usr/include/wchar.h
list.o: /usr/include/bits/wchar.h /usr/include/gconv.h
list.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
list.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
list.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
list.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
list.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
list.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
list.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
list.o: /usr/openwin/include/pixrect/pixrect.h
list.o: /usr/openwin/include/pixrect/pr_planegroups.h
list.o: /usr/openwin/include/pixrect/pr_util.h
list.o: /usr/openwin/include/pixrect/memvar.h
list.o: /usr/openwin/include/pixrect/pixfont.h
list.o: /usr/openwin/include/pixrect/traprop.h
list.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
list.o: /usr/openwin/include/xview/xv_c_types.h
list.o: /usr/openwin/include/xview/generic.h
list.o: /usr/openwin/include/xview/pkg_public.h
list.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
list.o: /usr/openwin/include/xview/base.h /usr/include/string.h
list.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
list.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
list.o: /usr/include/linux/limits.h /usr/include/linux/param.h
list.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
list.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
list.o: /usr/include/bits/resource.h /usr/include/bits/time.h
list.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
list.o: /usr/include/sys/time.h /usr/include/sys/select.h
list.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
list.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
list.o: /usr/openwin/include/xview/xv_error.h
list.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
list.o: /usr/openwin/include/xview/screen.h
list.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
list.o: /usr/openwin/include/xview/rectlist.h
list.o: /usr/openwin/include/xview/win_input.h
list.o: /usr/openwin/include/xview/win_event.h
list.o: /usr/openwin/include/xview/xv_version.h
list.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
list.o: /usr/openwin/include/xview/drawable.h
list.o: /usr/openwin/include/xview/attrol.h
list.o: /usr/openwin/include/xview/svrimage.h
list.o: /usr/openwin/include/xview/frame.h
list.o: /usr/openwin/include/xview/openmenu.h
list.o: /usr/openwin/include/xview/canvas.h
list.o: /usr/openwin/include/xview/openwin.h
list.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
list.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
list.o: /usr/include/math.h /usr/include/bits/huge_val.h
list.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
list.o: /usr/include/values.h
list.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_area.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_area.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_area.o: /usr/include/bits/types.h /usr/include/libio.h
mode_area.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_area.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_area.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_area.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_area.o: /usr/include/time.h /usr/include/X11/X.h
mode_area.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_area.o: /usr/openwin/include/xview/xview.h
mode_area.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
mode_area.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
mode_area.o: /usr/openwin/include/pixrect/pixrect.h
mode_area.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_area.o: /usr/openwin/include/pixrect/pr_util.h
mode_area.o: /usr/openwin/include/pixrect/memvar.h
mode_area.o: /usr/openwin/include/pixrect/pixfont.h
mode_area.o: /usr/openwin/include/pixrect/traprop.h
mode_area.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_area.o: /usr/openwin/include/xview/xv_c_types.h
mode_area.o: /usr/openwin/include/xview/generic.h
mode_area.o: /usr/openwin/include/xview/pkg_public.h
mode_area.o: /usr/openwin/include/xview/pkg.h
mode_area.o: /usr/openwin/include/xview/attr.h
mode_area.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_area.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_area.o: /usr/include/limits.h
mode_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_area.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_area.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_area.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_area.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_area.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_area.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_area.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_area.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_area.o: /usr/openwin/include/xview/xv_error.h
mode_area.o: /usr/openwin/include/xview/sun.h
mode_area.o: /usr/openwin/include/xview/server.h
mode_area.o: /usr/openwin/include/xview/screen.h
mode_area.o: /usr/openwin/include/xview/pixwin.h
mode_area.o: /usr/openwin/include/xview/rect.h
mode_area.o: /usr/openwin/include/xview/rectlist.h
mode_area.o: /usr/openwin/include/xview/win_input.h
mode_area.o: /usr/openwin/include/xview/win_event.h
mode_area.o: /usr/openwin/include/xview/xv_version.h
mode_area.o: /usr/openwin/include/xview/icon.h
mode_area.o: /usr/openwin/include/xview/window.h
mode_area.o: /usr/openwin/include/xview/drawable.h
mode_area.o: /usr/openwin/include/xview/attrol.h
mode_area.o: /usr/openwin/include/xview/svrimage.h
mode_area.o: /usr/openwin/include/xview/frame.h
mode_area.o: /usr/openwin/include/xview/openmenu.h
mode_area.o: /usr/openwin/include/xview/canvas.h
mode_area.o: /usr/openwin/include/xview/openwin.h
mode_area.o: /usr/openwin/include/xview/panel.h
mode_area.o: /usr/openwin/include/xview/font.h
mode_area.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
mode_area.o: /usr/include/math.h /usr/include/bits/huge_val.h
mode_area.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
mode_area.o: /usr/include/values.h
mode_area.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_bcor.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_bcor.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_bcor.o: /usr/include/bits/types.h /usr/include/libio.h
mode_bcor.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_bcor.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_bcor.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_bcor.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_bcor.o: /usr/include/time.h /usr/include/X11/X.h
mode_bcor.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_bcor.o: /usr/openwin/include/xview/xview.h
mode_bcor.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
mode_bcor.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
mode_bcor.o: /usr/openwin/include/pixrect/pixrect.h
mode_bcor.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_bcor.o: /usr/openwin/include/pixrect/pr_util.h
mode_bcor.o: /usr/openwin/include/pixrect/memvar.h
mode_bcor.o: /usr/openwin/include/pixrect/pixfont.h
mode_bcor.o: /usr/openwin/include/pixrect/traprop.h
mode_bcor.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_bcor.o: /usr/openwin/include/xview/xv_c_types.h
mode_bcor.o: /usr/openwin/include/xview/generic.h
mode_bcor.o: /usr/openwin/include/xview/pkg_public.h
mode_bcor.o: /usr/openwin/include/xview/pkg.h
mode_bcor.o: /usr/openwin/include/xview/attr.h
mode_bcor.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_bcor.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_bcor.o: /usr/include/limits.h
mode_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_bcor.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_bcor.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_bcor.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_bcor.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_bcor.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_bcor.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_bcor.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_bcor.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_bcor.o: /usr/openwin/include/xview/xv_error.h
mode_bcor.o: /usr/openwin/include/xview/sun.h
mode_bcor.o: /usr/openwin/include/xview/server.h
mode_bcor.o: /usr/openwin/include/xview/screen.h
mode_bcor.o: /usr/openwin/include/xview/pixwin.h
mode_bcor.o: /usr/openwin/include/xview/rect.h
mode_bcor.o: /usr/openwin/include/xview/rectlist.h
mode_bcor.o: /usr/openwin/include/xview/win_input.h
mode_bcor.o: /usr/openwin/include/xview/win_event.h
mode_bcor.o: /usr/openwin/include/xview/xv_version.h
mode_bcor.o: /usr/openwin/include/xview/icon.h
mode_bcor.o: /usr/openwin/include/xview/window.h
mode_bcor.o: /usr/openwin/include/xview/drawable.h
mode_bcor.o: /usr/openwin/include/xview/attrol.h
mode_bcor.o: /usr/openwin/include/xview/svrimage.h
mode_bcor.o: /usr/openwin/include/xview/frame.h
mode_bcor.o: /usr/openwin/include/xview/openmenu.h
mode_bcor.o: /usr/openwin/include/xview/canvas.h
mode_bcor.o: /usr/openwin/include/xview/openwin.h
mode_bcor.o: /usr/openwin/include/xview/panel.h
mode_bcor.o: /usr/openwin/include/xview/font.h
mode_bcor.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
mode_bcor.o: /usr/include/math.h /usr/include/bits/huge_val.h
mode_bcor.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
mode_bcor.o: /usr/include/values.h
mode_bcor.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_bezier.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_bezier.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_bezier.o: /usr/include/bits/types.h /usr/include/libio.h
mode_bezier.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_bezier.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_bezier.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_bezier.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_bezier.o: /usr/include/time.h /usr/include/X11/X.h
mode_bezier.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_bezier.o: /usr/openwin/include/xview/xview.h
mode_bezier.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
mode_bezier.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
mode_bezier.o: /usr/openwin/include/pixrect/pixrect.h
mode_bezier.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_bezier.o: /usr/openwin/include/pixrect/pr_util.h
mode_bezier.o: /usr/openwin/include/pixrect/memvar.h
mode_bezier.o: /usr/openwin/include/pixrect/pixfont.h
mode_bezier.o: /usr/openwin/include/pixrect/traprop.h
mode_bezier.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_bezier.o: /usr/openwin/include/xview/xv_c_types.h
mode_bezier.o: /usr/openwin/include/xview/generic.h
mode_bezier.o: /usr/openwin/include/xview/pkg_public.h
mode_bezier.o: /usr/openwin/include/xview/pkg.h
mode_bezier.o: /usr/openwin/include/xview/attr.h
mode_bezier.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_bezier.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_bezier.o: /usr/include/limits.h
mode_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_bezier.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_bezier.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_bezier.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_bezier.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_bezier.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_bezier.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_bezier.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_bezier.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_bezier.o: /usr/openwin/include/xview/xv_error.h
mode_bezier.o: /usr/openwin/include/xview/sun.h
mode_bezier.o: /usr/openwin/include/xview/server.h
mode_bezier.o: /usr/openwin/include/xview/screen.h
mode_bezier.o: /usr/openwin/include/xview/pixwin.h
mode_bezier.o: /usr/openwin/include/xview/rect.h
mode_bezier.o: /usr/openwin/include/xview/rectlist.h
mode_bezier.o: /usr/openwin/include/xview/win_input.h
mode_bezier.o: /usr/openwin/include/xview/win_event.h
mode_bezier.o: /usr/openwin/include/xview/xv_version.h
mode_bezier.o: /usr/openwin/include/xview/icon.h
mode_bezier.o: /usr/openwin/include/xview/window.h
mode_bezier.o: /usr/openwin/include/xview/drawable.h
mode_bezier.o: /usr/openwin/include/xview/attrol.h
mode_bezier.o: /usr/openwin/include/xview/svrimage.h
mode_bezier.o: /usr/openwin/include/xview/frame.h
mode_bezier.o: /usr/openwin/include/xview/openmenu.h
mode_bezier.o: /usr/openwin/include/xview/canvas.h
mode_bezier.o: /usr/openwin/include/xview/openwin.h
mode_bezier.o: /usr/openwin/include/xview/panel.h
mode_bezier.o: /usr/openwin/include/xview/font.h
mode_bezier.o: /usr/openwin/include/xview/xv_xrect.h
mode_bezier.o: /local/include/simpltsy.h /usr/include/math.h
mode_bezier.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
mode_bezier.o: /usr/include/bits/mathcalls.h /usr/include/values.h
mode_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_bezier.o: color.h
mode_distance.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_distance.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_distance.o: /usr/include/bits/types.h /usr/include/libio.h
mode_distance.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_distance.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_distance.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_distance.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_distance.o: /usr/include/time.h /usr/include/X11/X.h
mode_distance.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_distance.o: /usr/openwin/include/xview/xview.h
mode_distance.o: /usr/openwin/include/xview/xview_xvin.h
mode_distance.o: /usr/include/signal.h /usr/include/bits/sigset.h
mode_distance.o: /usr/include/bits/signum.h
mode_distance.o: /usr/openwin/include/pixrect/pixrect.h
mode_distance.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_distance.o: /usr/openwin/include/pixrect/pr_util.h
mode_distance.o: /usr/openwin/include/pixrect/memvar.h
mode_distance.o: /usr/openwin/include/pixrect/pixfont.h
mode_distance.o: /usr/openwin/include/pixrect/traprop.h
mode_distance.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_distance.o: /usr/openwin/include/xview/xv_c_types.h
mode_distance.o: /usr/openwin/include/xview/generic.h
mode_distance.o: /usr/openwin/include/xview/pkg_public.h
mode_distance.o: /usr/openwin/include/xview/pkg.h
mode_distance.o: /usr/openwin/include/xview/attr.h
mode_distance.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_distance.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_distance.o: /usr/include/limits.h
mode_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_distance.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_distance.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_distance.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_distance.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_distance.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_distance.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_distance.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_distance.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_distance.o: /usr/openwin/include/xview/xv_error.h
mode_distance.o: /usr/openwin/include/xview/sun.h
mode_distance.o: /usr/openwin/include/xview/server.h
mode_distance.o: /usr/openwin/include/xview/screen.h
mode_distance.o: /usr/openwin/include/xview/pixwin.h
mode_distance.o: /usr/openwin/include/xview/rect.h
mode_distance.o: /usr/openwin/include/xview/rectlist.h
mode_distance.o: /usr/openwin/include/xview/win_input.h
mode_distance.o: /usr/openwin/include/xview/win_event.h
mode_distance.o: /usr/openwin/include/xview/xv_version.h
mode_distance.o: /usr/openwin/include/xview/icon.h
mode_distance.o: /usr/openwin/include/xview/window.h
mode_distance.o: /usr/openwin/include/xview/drawable.h
mode_distance.o: /usr/openwin/include/xview/attrol.h
mode_distance.o: /usr/openwin/include/xview/svrimage.h
mode_distance.o: /usr/openwin/include/xview/frame.h
mode_distance.o: /usr/openwin/include/xview/openmenu.h
mode_distance.o: /usr/openwin/include/xview/canvas.h
mode_distance.o: /usr/openwin/include/xview/openwin.h
mode_distance.o: /usr/openwin/include/xview/panel.h
mode_distance.o: /usr/openwin/include/xview/font.h
mode_distance.o: /usr/openwin/include/xview/xv_xrect.h
mode_distance.o: /local/include/simpltsy.h /usr/include/math.h
mode_distance.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
mode_distance.o: /usr/include/bits/mathcalls.h /usr/include/values.h
mode_distance.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_integrate.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_integrate.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_integrate.o: /usr/include/bits/types.h /usr/include/libio.h
mode_integrate.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_integrate.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_integrate.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_integrate.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_integrate.o: /usr/include/time.h /usr/include/X11/X.h
mode_integrate.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_integrate.o: /usr/openwin/include/xview/xview.h
mode_integrate.o: /usr/openwin/include/xview/xview_xvin.h
mode_integrate.o: /usr/include/signal.h /usr/include/bits/sigset.h
mode_integrate.o: /usr/include/bits/signum.h
mode_integrate.o: /usr/openwin/include/pixrect/pixrect.h
mode_integrate.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_integrate.o: /usr/openwin/include/pixrect/pr_util.h
mode_integrate.o: /usr/openwin/include/pixrect/memvar.h
mode_integrate.o: /usr/openwin/include/pixrect/pixfont.h
mode_integrate.o: /usr/openwin/include/pixrect/traprop.h
mode_integrate.o: /usr/openwin/include/pixrect/pr_line.h
mode_integrate.o: /usr/include/stdlib.h
mode_integrate.o: /usr/openwin/include/xview/xv_c_types.h
mode_integrate.o: /usr/openwin/include/xview/generic.h
mode_integrate.o: /usr/openwin/include/xview/pkg_public.h
mode_integrate.o: /usr/openwin/include/xview/pkg.h
mode_integrate.o: /usr/openwin/include/xview/attr.h
mode_integrate.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_integrate.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_integrate.o: /usr/include/limits.h
mode_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_integrate.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_integrate.o: /usr/include/asm/param.h
mode_integrate.o: /usr/openwin/include/xview/notify.h /usr/include/sys/wait.h
mode_integrate.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
mode_integrate.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
mode_integrate.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
mode_integrate.o: /usr/include/sys/select.h /usr/include/bits/select.h
mode_integrate.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
mode_integrate.o: /usr/include/asm/sigcontext.h
mode_integrate.o: /usr/openwin/include/xview/xv_error.h
mode_integrate.o: /usr/openwin/include/xview/sun.h
mode_integrate.o: /usr/openwin/include/xview/server.h
mode_integrate.o: /usr/openwin/include/xview/screen.h
mode_integrate.o: /usr/openwin/include/xview/pixwin.h
mode_integrate.o: /usr/openwin/include/xview/rect.h
mode_integrate.o: /usr/openwin/include/xview/rectlist.h
mode_integrate.o: /usr/openwin/include/xview/win_input.h
mode_integrate.o: /usr/openwin/include/xview/win_event.h
mode_integrate.o: /usr/openwin/include/xview/xv_version.h
mode_integrate.o: /usr/openwin/include/xview/icon.h
mode_integrate.o: /usr/openwin/include/xview/window.h
mode_integrate.o: /usr/openwin/include/xview/drawable.h
mode_integrate.o: /usr/openwin/include/xview/attrol.h
mode_integrate.o: /usr/openwin/include/xview/svrimage.h
mode_integrate.o: /usr/openwin/include/xview/frame.h
mode_integrate.o: /usr/openwin/include/xview/openmenu.h
mode_integrate.o: /usr/openwin/include/xview/canvas.h
mode_integrate.o: /usr/openwin/include/xview/openwin.h
mode_integrate.o: /usr/openwin/include/xview/panel.h
mode_integrate.o: /usr/openwin/include/xview/font.h
mode_integrate.o: /usr/openwin/include/xview/xv_xrect.h
mode_integrate.o: /local/include/simpltsy.h /usr/include/math.h
mode_integrate.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
mode_integrate.o: /usr/include/bits/mathcalls.h /usr/include/values.h
mode_integrate.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_marking.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_marking.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_marking.o: /usr/include/bits/types.h /usr/include/libio.h
mode_marking.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_marking.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_marking.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_marking.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_marking.o: /usr/include/time.h /usr/include/X11/X.h
mode_marking.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_marking.o: /usr/openwin/include/xview/xview.h
mode_marking.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
mode_marking.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
mode_marking.o: /usr/openwin/include/pixrect/pixrect.h
mode_marking.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_marking.o: /usr/openwin/include/pixrect/pr_util.h
mode_marking.o: /usr/openwin/include/pixrect/memvar.h
mode_marking.o: /usr/openwin/include/pixrect/pixfont.h
mode_marking.o: /usr/openwin/include/pixrect/traprop.h
mode_marking.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_marking.o: /usr/openwin/include/xview/xv_c_types.h
mode_marking.o: /usr/openwin/include/xview/generic.h
mode_marking.o: /usr/openwin/include/xview/pkg_public.h
mode_marking.o: /usr/openwin/include/xview/pkg.h
mode_marking.o: /usr/openwin/include/xview/attr.h
mode_marking.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_marking.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_marking.o: /usr/include/limits.h
mode_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_marking.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_marking.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_marking.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_marking.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_marking.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_marking.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_marking.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_marking.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_marking.o: /usr/openwin/include/xview/xv_error.h
mode_marking.o: /usr/openwin/include/xview/sun.h
mode_marking.o: /usr/openwin/include/xview/server.h
mode_marking.o: /usr/openwin/include/xview/screen.h
mode_marking.o: /usr/openwin/include/xview/pixwin.h
mode_marking.o: /usr/openwin/include/xview/rect.h
mode_marking.o: /usr/openwin/include/xview/rectlist.h
mode_marking.o: /usr/openwin/include/xview/win_input.h
mode_marking.o: /usr/openwin/include/xview/win_event.h
mode_marking.o: /usr/openwin/include/xview/xv_version.h
mode_marking.o: /usr/openwin/include/xview/icon.h
mode_marking.o: /usr/openwin/include/xview/window.h
mode_marking.o: /usr/openwin/include/xview/drawable.h
mode_marking.o: /usr/openwin/include/xview/attrol.h
mode_marking.o: /usr/openwin/include/xview/svrimage.h
mode_marking.o: /usr/openwin/include/xview/frame.h
mode_marking.o: /usr/openwin/include/xview/openmenu.h
mode_marking.o: /usr/openwin/include/xview/canvas.h
mode_marking.o: /usr/openwin/include/xview/openwin.h
mode_marking.o: /usr/openwin/include/xview/panel.h
mode_marking.o: /usr/openwin/include/xview/font.h
mode_marking.o: /usr/openwin/include/xview/xv_xrect.h
mode_marking.o: /local/include/simpltsy.h /usr/include/math.h
mode_marking.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
mode_marking.o: /usr/include/bits/mathcalls.h /usr/include/values.h
mode_marking.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
mode_marking.o: color.h
mode_thresh.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
mode_thresh.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
mode_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
mode_thresh.o: /usr/include/bits/types.h /usr/include/libio.h
mode_thresh.o: /usr/include/_G_config.h /usr/include/wchar.h
mode_thresh.o: /usr/include/bits/wchar.h /usr/include/gconv.h
mode_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
mode_thresh.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
mode_thresh.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
mode_thresh.o: /usr/include/time.h /usr/include/X11/X.h
mode_thresh.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
mode_thresh.o: /usr/openwin/include/xview/xview.h
mode_thresh.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
mode_thresh.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
mode_thresh.o: /usr/openwin/include/pixrect/pixrect.h
mode_thresh.o: /usr/openwin/include/pixrect/pr_planegroups.h
mode_thresh.o: /usr/openwin/include/pixrect/pr_util.h
mode_thresh.o: /usr/openwin/include/pixrect/memvar.h
mode_thresh.o: /usr/openwin/include/pixrect/pixfont.h
mode_thresh.o: /usr/openwin/include/pixrect/traprop.h
mode_thresh.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
mode_thresh.o: /usr/openwin/include/xview/xv_c_types.h
mode_thresh.o: /usr/openwin/include/xview/generic.h
mode_thresh.o: /usr/openwin/include/xview/pkg_public.h
mode_thresh.o: /usr/openwin/include/xview/pkg.h
mode_thresh.o: /usr/openwin/include/xview/attr.h
mode_thresh.o: /usr/openwin/include/xview/base.h /usr/include/string.h
mode_thresh.o: /usr/include/malloc.h /usr/include/sys/param.h
mode_thresh.o: /usr/include/limits.h
mode_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
mode_thresh.o: /usr/include/linux/limits.h /usr/include/linux/param.h
mode_thresh.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
mode_thresh.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
mode_thresh.o: /usr/include/bits/resource.h /usr/include/bits/time.h
mode_thresh.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
mode_thresh.o: /usr/include/sys/time.h /usr/include/sys/select.h
mode_thresh.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
mode_thresh.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
mode_thresh.o: /usr/openwin/include/xview/xv_error.h
mode_thresh.o: /usr/openwin/include/xview/sun.h
mode_thresh.o: /usr/openwin/include/xview/server.h
mode_thresh.o: /usr/openwin/include/xview/screen.h
mode_thresh.o: /usr/openwin/include/xview/pixwin.h
mode_thresh.o: /usr/openwin/include/xview/rect.h
mode_thresh.o: /usr/openwin/include/xview/rectlist.h
mode_thresh.o: /usr/openwin/include/xview/win_input.h
mode_thresh.o: /usr/openwin/include/xview/win_event.h
mode_thresh.o: /usr/openwin/include/xview/xv_version.h
mode_thresh.o: /usr/openwin/include/xview/icon.h
mode_thresh.o: /usr/openwin/include/xview/window.h
mode_thresh.o: /usr/openwin/include/xview/drawable.h
mode_thresh.o: /usr/openwin/include/xview/attrol.h
mode_thresh.o: /usr/openwin/include/xview/svrimage.h
mode_thresh.o: /usr/openwin/include/xview/frame.h
mode_thresh.o: /usr/openwin/include/xview/openmenu.h
mode_thresh.o: /usr/openwin/include/xview/canvas.h
mode_thresh.o: /usr/openwin/include/xview/openwin.h
mode_thresh.o: /usr/openwin/include/xview/panel.h
mode_thresh.o: /usr/openwin/include/xview/font.h
mode_thresh.o: /usr/openwin/include/xview/xv_xrect.h
mode_thresh.o: /local/include/simpltsy.h /usr/include/math.h
mode_thresh.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
mode_thresh.o: /usr/include/bits/mathcalls.h /usr/include/values.h
mode_thresh.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
nearest_peak.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
nearest_peak.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
nearest_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
nearest_peak.o: /usr/include/bits/types.h /usr/include/libio.h
nearest_peak.o: /usr/include/_G_config.h /usr/include/wchar.h
nearest_peak.o: /usr/include/bits/wchar.h /usr/include/gconv.h
nearest_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
nearest_peak.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
nearest_peak.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
nearest_peak.o: /usr/include/time.h /usr/include/X11/X.h
nearest_peak.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
nearest_peak.o: /usr/openwin/include/xview/xview.h
nearest_peak.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
nearest_peak.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
nearest_peak.o: /usr/openwin/include/pixrect/pixrect.h
nearest_peak.o: /usr/openwin/include/pixrect/pr_planegroups.h
nearest_peak.o: /usr/openwin/include/pixrect/pr_util.h
nearest_peak.o: /usr/openwin/include/pixrect/memvar.h
nearest_peak.o: /usr/openwin/include/pixrect/pixfont.h
nearest_peak.o: /usr/openwin/include/pixrect/traprop.h
nearest_peak.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
nearest_peak.o: /usr/openwin/include/xview/xv_c_types.h
nearest_peak.o: /usr/openwin/include/xview/generic.h
nearest_peak.o: /usr/openwin/include/xview/pkg_public.h
nearest_peak.o: /usr/openwin/include/xview/pkg.h
nearest_peak.o: /usr/openwin/include/xview/attr.h
nearest_peak.o: /usr/openwin/include/xview/base.h /usr/include/string.h
nearest_peak.o: /usr/include/malloc.h /usr/include/sys/param.h
nearest_peak.o: /usr/include/limits.h
nearest_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
nearest_peak.o: /usr/include/linux/limits.h /usr/include/linux/param.h
nearest_peak.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
nearest_peak.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
nearest_peak.o: /usr/include/bits/resource.h /usr/include/bits/time.h
nearest_peak.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
nearest_peak.o: /usr/include/sys/time.h /usr/include/sys/select.h
nearest_peak.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
nearest_peak.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
nearest_peak.o: /usr/openwin/include/xview/xv_error.h
nearest_peak.o: /usr/openwin/include/xview/sun.h
nearest_peak.o: /usr/openwin/include/xview/server.h
nearest_peak.o: /usr/openwin/include/xview/screen.h
nearest_peak.o: /usr/openwin/include/xview/pixwin.h
nearest_peak.o: /usr/openwin/include/xview/rect.h
nearest_peak.o: /usr/openwin/include/xview/rectlist.h
nearest_peak.o: /usr/openwin/include/xview/win_input.h
nearest_peak.o: /usr/openwin/include/xview/win_event.h
nearest_peak.o: /usr/openwin/include/xview/xv_version.h
nearest_peak.o: /usr/openwin/include/xview/icon.h
nearest_peak.o: /usr/openwin/include/xview/window.h
nearest_peak.o: /usr/openwin/include/xview/drawable.h
nearest_peak.o: /usr/openwin/include/xview/attrol.h
nearest_peak.o: /usr/openwin/include/xview/svrimage.h
nearest_peak.o: /usr/openwin/include/xview/frame.h
nearest_peak.o: /usr/openwin/include/xview/openmenu.h
nearest_peak.o: /usr/openwin/include/xview/canvas.h
nearest_peak.o: /usr/openwin/include/xview/openwin.h
nearest_peak.o: /usr/openwin/include/xview/panel.h
nearest_peak.o: /usr/openwin/include/xview/font.h
nearest_peak.o: /usr/openwin/include/xview/xv_xrect.h
nearest_peak.o: /local/include/simpltsy.h /usr/include/math.h
nearest_peak.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
nearest_peak.o: /usr/include/bits/mathcalls.h /usr/include/values.h
nearest_peak.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
normalize.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
normalize.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
normalize.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
normalize.o: /usr/include/bits/types.h /usr/include/libio.h
normalize.o: /usr/include/_G_config.h /usr/include/wchar.h
normalize.o: /usr/include/bits/wchar.h /usr/include/gconv.h
normalize.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
normalize.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
normalize.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
normalize.o: /usr/include/time.h /usr/include/X11/X.h
normalize.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
normalize.o: /usr/openwin/include/xview/xview.h
normalize.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
normalize.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
normalize.o: /usr/openwin/include/pixrect/pixrect.h
normalize.o: /usr/openwin/include/pixrect/pr_planegroups.h
normalize.o: /usr/openwin/include/pixrect/pr_util.h
normalize.o: /usr/openwin/include/pixrect/memvar.h
normalize.o: /usr/openwin/include/pixrect/pixfont.h
normalize.o: /usr/openwin/include/pixrect/traprop.h
normalize.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
normalize.o: /usr/openwin/include/xview/xv_c_types.h
normalize.o: /usr/openwin/include/xview/generic.h
normalize.o: /usr/openwin/include/xview/pkg_public.h
normalize.o: /usr/openwin/include/xview/pkg.h
normalize.o: /usr/openwin/include/xview/attr.h
normalize.o: /usr/openwin/include/xview/base.h /usr/include/string.h
normalize.o: /usr/include/malloc.h /usr/include/sys/param.h
normalize.o: /usr/include/limits.h
normalize.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
normalize.o: /usr/include/linux/limits.h /usr/include/linux/param.h
normalize.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
normalize.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
normalize.o: /usr/include/bits/resource.h /usr/include/bits/time.h
normalize.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
normalize.o: /usr/include/sys/time.h /usr/include/sys/select.h
normalize.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
normalize.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
normalize.o: /usr/openwin/include/xview/xv_error.h
normalize.o: /usr/openwin/include/xview/sun.h
normalize.o: /usr/openwin/include/xview/server.h
normalize.o: /usr/openwin/include/xview/screen.h
normalize.o: /usr/openwin/include/xview/pixwin.h
normalize.o: /usr/openwin/include/xview/rect.h
normalize.o: /usr/openwin/include/xview/rectlist.h
normalize.o: /usr/openwin/include/xview/win_input.h
normalize.o: /usr/openwin/include/xview/win_event.h
normalize.o: /usr/openwin/include/xview/xv_version.h
normalize.o: /usr/openwin/include/xview/icon.h
normalize.o: /usr/openwin/include/xview/window.h
normalize.o: /usr/openwin/include/xview/drawable.h
normalize.o: /usr/openwin/include/xview/attrol.h
normalize.o: /usr/openwin/include/xview/svrimage.h
normalize.o: /usr/openwin/include/xview/frame.h
normalize.o: /usr/openwin/include/xview/openmenu.h
normalize.o: /usr/openwin/include/xview/canvas.h
normalize.o: /usr/openwin/include/xview/openwin.h
normalize.o: /usr/openwin/include/xview/panel.h
normalize.o: /usr/openwin/include/xview/font.h
normalize.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
normalize.o: /usr/include/math.h /usr/include/bits/huge_val.h
normalize.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
normalize.o: /usr/include/values.h
normalize.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
peak_mark.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
peak_mark.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
peak_mark.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
peak_mark.o: /usr/include/bits/types.h /usr/include/libio.h
peak_mark.o: /usr/include/_G_config.h /usr/include/wchar.h
peak_mark.o: /usr/include/bits/wchar.h /usr/include/gconv.h
peak_mark.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
peak_mark.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
peak_mark.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
peak_mark.o: /usr/include/time.h /usr/include/X11/X.h
peak_mark.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
peak_mark.o: /usr/openwin/include/xview/xview.h
peak_mark.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
peak_mark.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
peak_mark.o: /usr/openwin/include/pixrect/pixrect.h
peak_mark.o: /usr/openwin/include/pixrect/pr_planegroups.h
peak_mark.o: /usr/openwin/include/pixrect/pr_util.h
peak_mark.o: /usr/openwin/include/pixrect/memvar.h
peak_mark.o: /usr/openwin/include/pixrect/pixfont.h
peak_mark.o: /usr/openwin/include/pixrect/traprop.h
peak_mark.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
peak_mark.o: /usr/openwin/include/xview/xv_c_types.h
peak_mark.o: /usr/openwin/include/xview/generic.h
peak_mark.o: /usr/openwin/include/xview/pkg_public.h
peak_mark.o: /usr/openwin/include/xview/pkg.h
peak_mark.o: /usr/openwin/include/xview/attr.h
peak_mark.o: /usr/openwin/include/xview/base.h /usr/include/string.h
peak_mark.o: /usr/include/malloc.h /usr/include/sys/param.h
peak_mark.o: /usr/include/limits.h
peak_mark.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
peak_mark.o: /usr/include/linux/limits.h /usr/include/linux/param.h
peak_mark.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
peak_mark.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
peak_mark.o: /usr/include/bits/resource.h /usr/include/bits/time.h
peak_mark.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
peak_mark.o: /usr/include/sys/time.h /usr/include/sys/select.h
peak_mark.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
peak_mark.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
peak_mark.o: /usr/openwin/include/xview/xv_error.h
peak_mark.o: /usr/openwin/include/xview/sun.h
peak_mark.o: /usr/openwin/include/xview/server.h
peak_mark.o: /usr/openwin/include/xview/screen.h
peak_mark.o: /usr/openwin/include/xview/pixwin.h
peak_mark.o: /usr/openwin/include/xview/rect.h
peak_mark.o: /usr/openwin/include/xview/rectlist.h
peak_mark.o: /usr/openwin/include/xview/win_input.h
peak_mark.o: /usr/openwin/include/xview/win_event.h
peak_mark.o: /usr/openwin/include/xview/xv_version.h
peak_mark.o: /usr/openwin/include/xview/icon.h
peak_mark.o: /usr/openwin/include/xview/window.h
peak_mark.o: /usr/openwin/include/xview/drawable.h
peak_mark.o: /usr/openwin/include/xview/attrol.h
peak_mark.o: /usr/openwin/include/xview/svrimage.h
peak_mark.o: /usr/openwin/include/xview/frame.h
peak_mark.o: /usr/openwin/include/xview/openmenu.h
peak_mark.o: /usr/openwin/include/xview/canvas.h
peak_mark.o: /usr/openwin/include/xview/openwin.h
peak_mark.o: /usr/openwin/include/xview/panel.h
peak_mark.o: /usr/openwin/include/xview/font.h
peak_mark.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
peak_mark.o: /usr/include/math.h /usr/include/bits/huge_val.h
peak_mark.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
peak_mark.o: /usr/include/values.h
peak_mark.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
pldraw.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
pldraw.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
pldraw.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
pldraw.o: /usr/include/bits/types.h /usr/include/libio.h
pldraw.o: /usr/include/_G_config.h /usr/include/wchar.h
pldraw.o: /usr/include/bits/wchar.h /usr/include/gconv.h
pldraw.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
pldraw.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
pldraw.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
pldraw.o: /usr/include/time.h /usr/include/X11/X.h
pldraw.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
pldraw.o: /usr/openwin/include/xview/xview.h
pldraw.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
pldraw.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
pldraw.o: /usr/openwin/include/pixrect/pixrect.h
pldraw.o: /usr/openwin/include/pixrect/pr_planegroups.h
pldraw.o: /usr/openwin/include/pixrect/pr_util.h
pldraw.o: /usr/openwin/include/pixrect/memvar.h
pldraw.o: /usr/openwin/include/pixrect/pixfont.h
pldraw.o: /usr/openwin/include/pixrect/traprop.h
pldraw.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
pldraw.o: /usr/openwin/include/xview/xv_c_types.h
pldraw.o: /usr/openwin/include/xview/generic.h
pldraw.o: /usr/openwin/include/xview/pkg_public.h
pldraw.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
pldraw.o: /usr/openwin/include/xview/base.h /usr/include/string.h
pldraw.o: /usr/include/malloc.h /usr/include/sys/param.h
pldraw.o: /usr/include/limits.h
pldraw.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
pldraw.o: /usr/include/linux/limits.h /usr/include/linux/param.h
pldraw.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
pldraw.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
pldraw.o: /usr/include/bits/resource.h /usr/include/bits/time.h
pldraw.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
pldraw.o: /usr/include/sys/time.h /usr/include/sys/select.h
pldraw.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
pldraw.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
pldraw.o: /usr/openwin/include/xview/xv_error.h
pldraw.o: /usr/openwin/include/xview/sun.h
pldraw.o: /usr/openwin/include/xview/server.h
pldraw.o: /usr/openwin/include/xview/screen.h
pldraw.o: /usr/openwin/include/xview/pixwin.h
pldraw.o: /usr/openwin/include/xview/rect.h
pldraw.o: /usr/openwin/include/xview/rectlist.h
pldraw.o: /usr/openwin/include/xview/win_input.h
pldraw.o: /usr/openwin/include/xview/win_event.h
pldraw.o: /usr/openwin/include/xview/xv_version.h
pldraw.o: /usr/openwin/include/xview/icon.h
pldraw.o: /usr/openwin/include/xview/window.h
pldraw.o: /usr/openwin/include/xview/drawable.h
pldraw.o: /usr/openwin/include/xview/attrol.h
pldraw.o: /usr/openwin/include/xview/svrimage.h
pldraw.o: /usr/openwin/include/xview/frame.h
pldraw.o: /usr/openwin/include/xview/openmenu.h
pldraw.o: /usr/openwin/include/xview/canvas.h
pldraw.o: /usr/openwin/include/xview/openwin.h
pldraw.o: /usr/openwin/include/xview/panel.h
pldraw.o: /usr/openwin/include/xview/font.h
pldraw.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
pldraw.o: /usr/include/math.h /usr/include/bits/huge_val.h
pldraw.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
pldraw.o: /usr/include/values.h
pldraw.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
plevent.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plevent.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plevent.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plevent.o: /usr/include/bits/types.h /usr/include/libio.h
plevent.o: /usr/include/_G_config.h /usr/include/wchar.h
plevent.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plevent.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plevent.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plevent.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plevent.o: /usr/include/time.h /usr/include/X11/X.h
plevent.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plevent.o: /usr/openwin/include/xview/xview.h
plevent.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plevent.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plevent.o: /usr/openwin/include/pixrect/pixrect.h
plevent.o: /usr/openwin/include/pixrect/pr_planegroups.h
plevent.o: /usr/openwin/include/pixrect/pr_util.h
plevent.o: /usr/openwin/include/pixrect/memvar.h
plevent.o: /usr/openwin/include/pixrect/pixfont.h
plevent.o: /usr/openwin/include/pixrect/traprop.h
plevent.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plevent.o: /usr/openwin/include/xview/xv_c_types.h
plevent.o: /usr/openwin/include/xview/generic.h
plevent.o: /usr/openwin/include/xview/pkg_public.h
plevent.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
plevent.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plevent.o: /usr/include/malloc.h /usr/include/sys/param.h
plevent.o: /usr/include/limits.h
plevent.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plevent.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plevent.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plevent.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plevent.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plevent.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plevent.o: /usr/include/sys/time.h /usr/include/sys/select.h
plevent.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plevent.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plevent.o: /usr/openwin/include/xview/xv_error.h
plevent.o: /usr/openwin/include/xview/sun.h
plevent.o: /usr/openwin/include/xview/server.h
plevent.o: /usr/openwin/include/xview/screen.h
plevent.o: /usr/openwin/include/xview/pixwin.h
plevent.o: /usr/openwin/include/xview/rect.h
plevent.o: /usr/openwin/include/xview/rectlist.h
plevent.o: /usr/openwin/include/xview/win_input.h
plevent.o: /usr/openwin/include/xview/win_event.h
plevent.o: /usr/openwin/include/xview/xv_version.h
plevent.o: /usr/openwin/include/xview/icon.h
plevent.o: /usr/openwin/include/xview/window.h
plevent.o: /usr/openwin/include/xview/drawable.h
plevent.o: /usr/openwin/include/xview/attrol.h
plevent.o: /usr/openwin/include/xview/svrimage.h
plevent.o: /usr/openwin/include/xview/frame.h
plevent.o: /usr/openwin/include/xview/openmenu.h
plevent.o: /usr/openwin/include/xview/canvas.h
plevent.o: /usr/openwin/include/xview/openwin.h
plevent.o: /usr/openwin/include/xview/panel.h
plevent.o: /usr/openwin/include/xview/font.h
plevent.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
plevent.o: /usr/include/math.h /usr/include/bits/huge_val.h
plevent.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
plevent.o: /usr/include/values.h
plevent.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h color.h
pline.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
pline.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
pline.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
pline.o: /usr/include/bits/types.h /usr/include/libio.h
pline.o: /usr/include/_G_config.h /usr/include/wchar.h
pline.o: /usr/include/bits/wchar.h /usr/include/gconv.h
pline.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
pline.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
pline.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
pline.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
pline.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
pline.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
pline.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
pline.o: /usr/openwin/include/pixrect/pixrect.h
pline.o: /usr/openwin/include/pixrect/pr_planegroups.h
pline.o: /usr/openwin/include/pixrect/pr_util.h
pline.o: /usr/openwin/include/pixrect/memvar.h
pline.o: /usr/openwin/include/pixrect/pixfont.h
pline.o: /usr/openwin/include/pixrect/traprop.h
pline.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
pline.o: /usr/openwin/include/xview/xv_c_types.h
pline.o: /usr/openwin/include/xview/generic.h
pline.o: /usr/openwin/include/xview/pkg_public.h
pline.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
pline.o: /usr/openwin/include/xview/base.h /usr/include/string.h
pline.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
pline.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
pline.o: /usr/include/linux/limits.h /usr/include/linux/param.h
pline.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
pline.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
pline.o: /usr/include/bits/resource.h /usr/include/bits/time.h
pline.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
pline.o: /usr/include/sys/time.h /usr/include/sys/select.h
pline.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
pline.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
pline.o: /usr/openwin/include/xview/xv_error.h
pline.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
pline.o: /usr/openwin/include/xview/screen.h
pline.o: /usr/openwin/include/xview/pixwin.h
pline.o: /usr/openwin/include/xview/rect.h
pline.o: /usr/openwin/include/xview/rectlist.h
pline.o: /usr/openwin/include/xview/win_input.h
pline.o: /usr/openwin/include/xview/win_event.h
pline.o: /usr/openwin/include/xview/xv_version.h
pline.o: /usr/openwin/include/xview/icon.h
pline.o: /usr/openwin/include/xview/window.h
pline.o: /usr/openwin/include/xview/drawable.h
pline.o: /usr/openwin/include/xview/attrol.h
pline.o: /usr/openwin/include/xview/svrimage.h
pline.o: /usr/openwin/include/xview/frame.h
pline.o: /usr/openwin/include/xview/openmenu.h
pline.o: /usr/openwin/include/xview/canvas.h
pline.o: /usr/openwin/include/xview/openwin.h
pline.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
pline.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
pline.o: /usr/include/math.h /usr/include/bits/huge_val.h
pline.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
pline.o: /usr/include/values.h
pline.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plot_bezier.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plot_bezier.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plot_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plot_bezier.o: /usr/include/bits/types.h /usr/include/libio.h
plot_bezier.o: /usr/include/_G_config.h /usr/include/wchar.h
plot_bezier.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plot_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plot_bezier.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plot_bezier.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plot_bezier.o: /usr/include/time.h /usr/include/X11/X.h
plot_bezier.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plot_bezier.o: /usr/openwin/include/xview/xview.h
plot_bezier.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plot_bezier.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plot_bezier.o: /usr/openwin/include/pixrect/pixrect.h
plot_bezier.o: /usr/openwin/include/pixrect/pr_planegroups.h
plot_bezier.o: /usr/openwin/include/pixrect/pr_util.h
plot_bezier.o: /usr/openwin/include/pixrect/memvar.h
plot_bezier.o: /usr/openwin/include/pixrect/pixfont.h
plot_bezier.o: /usr/openwin/include/pixrect/traprop.h
plot_bezier.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plot_bezier.o: /usr/openwin/include/xview/xv_c_types.h
plot_bezier.o: /usr/openwin/include/xview/generic.h
plot_bezier.o: /usr/openwin/include/xview/pkg_public.h
plot_bezier.o: /usr/openwin/include/xview/pkg.h
plot_bezier.o: /usr/openwin/include/xview/attr.h
plot_bezier.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plot_bezier.o: /usr/include/malloc.h /usr/include/sys/param.h
plot_bezier.o: /usr/include/limits.h
plot_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plot_bezier.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plot_bezier.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plot_bezier.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plot_bezier.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plot_bezier.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plot_bezier.o: /usr/include/sys/time.h /usr/include/sys/select.h
plot_bezier.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plot_bezier.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plot_bezier.o: /usr/openwin/include/xview/xv_error.h
plot_bezier.o: /usr/openwin/include/xview/sun.h
plot_bezier.o: /usr/openwin/include/xview/server.h
plot_bezier.o: /usr/openwin/include/xview/screen.h
plot_bezier.o: /usr/openwin/include/xview/pixwin.h
plot_bezier.o: /usr/openwin/include/xview/rect.h
plot_bezier.o: /usr/openwin/include/xview/rectlist.h
plot_bezier.o: /usr/openwin/include/xview/win_input.h
plot_bezier.o: /usr/openwin/include/xview/win_event.h
plot_bezier.o: /usr/openwin/include/xview/xv_version.h
plot_bezier.o: /usr/openwin/include/xview/icon.h
plot_bezier.o: /usr/openwin/include/xview/window.h
plot_bezier.o: /usr/openwin/include/xview/drawable.h
plot_bezier.o: /usr/openwin/include/xview/attrol.h
plot_bezier.o: /usr/openwin/include/xview/svrimage.h
plot_bezier.o: /usr/openwin/include/xview/frame.h
plot_bezier.o: /usr/openwin/include/xview/openmenu.h
plot_bezier.o: /usr/openwin/include/xview/canvas.h
plot_bezier.o: /usr/openwin/include/xview/openwin.h
plot_bezier.o: /usr/openwin/include/xview/panel.h
plot_bezier.o: /usr/openwin/include/xview/font.h
plot_bezier.o: /usr/openwin/include/xview/xv_xrect.h
plot_bezier.o: /local/include/simpltsy.h /usr/include/math.h
plot_bezier.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
plot_bezier.o: /usr/include/bits/mathcalls.h /usr/include/values.h
plot_bezier.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plot_formula.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plot_formula.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plot_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plot_formula.o: /usr/include/bits/types.h /usr/include/libio.h
plot_formula.o: /usr/include/_G_config.h /usr/include/wchar.h
plot_formula.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plot_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plot_formula.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plot_formula.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plot_formula.o: /usr/include/time.h /usr/include/X11/X.h
plot_formula.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plot_formula.o: /usr/openwin/include/xview/xview.h
plot_formula.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plot_formula.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plot_formula.o: /usr/openwin/include/pixrect/pixrect.h
plot_formula.o: /usr/openwin/include/pixrect/pr_planegroups.h
plot_formula.o: /usr/openwin/include/pixrect/pr_util.h
plot_formula.o: /usr/openwin/include/pixrect/memvar.h
plot_formula.o: /usr/openwin/include/pixrect/pixfont.h
plot_formula.o: /usr/openwin/include/pixrect/traprop.h
plot_formula.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plot_formula.o: /usr/openwin/include/xview/xv_c_types.h
plot_formula.o: /usr/openwin/include/xview/generic.h
plot_formula.o: /usr/openwin/include/xview/pkg_public.h
plot_formula.o: /usr/openwin/include/xview/pkg.h
plot_formula.o: /usr/openwin/include/xview/attr.h
plot_formula.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plot_formula.o: /usr/include/malloc.h /usr/include/sys/param.h
plot_formula.o: /usr/include/limits.h
plot_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plot_formula.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plot_formula.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plot_formula.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plot_formula.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plot_formula.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plot_formula.o: /usr/include/sys/time.h /usr/include/sys/select.h
plot_formula.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plot_formula.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plot_formula.o: /usr/openwin/include/xview/xv_error.h
plot_formula.o: /usr/openwin/include/xview/sun.h
plot_formula.o: /usr/openwin/include/xview/server.h
plot_formula.o: /usr/openwin/include/xview/screen.h
plot_formula.o: /usr/openwin/include/xview/pixwin.h
plot_formula.o: /usr/openwin/include/xview/rect.h
plot_formula.o: /usr/openwin/include/xview/rectlist.h
plot_formula.o: /usr/openwin/include/xview/win_input.h
plot_formula.o: /usr/openwin/include/xview/win_event.h
plot_formula.o: /usr/openwin/include/xview/xv_version.h
plot_formula.o: /usr/openwin/include/xview/icon.h
plot_formula.o: /usr/openwin/include/xview/window.h
plot_formula.o: /usr/openwin/include/xview/drawable.h
plot_formula.o: /usr/openwin/include/xview/attrol.h
plot_formula.o: /usr/openwin/include/xview/svrimage.h
plot_formula.o: /usr/openwin/include/xview/frame.h
plot_formula.o: /usr/openwin/include/xview/openmenu.h
plot_formula.o: /usr/openwin/include/xview/canvas.h
plot_formula.o: /usr/openwin/include/xview/openwin.h
plot_formula.o: /usr/openwin/include/xview/panel.h
plot_formula.o: /usr/openwin/include/xview/font.h
plot_formula.o: /usr/openwin/include/xview/xv_xrect.h
plot_formula.o: /local/include/simpltsy.h /usr/include/math.h
plot_formula.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
plot_formula.o: /usr/include/bits/mathcalls.h /usr/include/values.h
plot_formula.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plot_marker.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plot_marker.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plot_marker.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plot_marker.o: /usr/include/bits/types.h /usr/include/libio.h
plot_marker.o: /usr/include/_G_config.h /usr/include/wchar.h
plot_marker.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plot_marker.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plot_marker.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plot_marker.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plot_marker.o: /usr/include/time.h /usr/include/X11/X.h
plot_marker.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plot_marker.o: /usr/openwin/include/xview/xview.h
plot_marker.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plot_marker.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plot_marker.o: /usr/openwin/include/pixrect/pixrect.h
plot_marker.o: /usr/openwin/include/pixrect/pr_planegroups.h
plot_marker.o: /usr/openwin/include/pixrect/pr_util.h
plot_marker.o: /usr/openwin/include/pixrect/memvar.h
plot_marker.o: /usr/openwin/include/pixrect/pixfont.h
plot_marker.o: /usr/openwin/include/pixrect/traprop.h
plot_marker.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plot_marker.o: /usr/openwin/include/xview/xv_c_types.h
plot_marker.o: /usr/openwin/include/xview/generic.h
plot_marker.o: /usr/openwin/include/xview/pkg_public.h
plot_marker.o: /usr/openwin/include/xview/pkg.h
plot_marker.o: /usr/openwin/include/xview/attr.h
plot_marker.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plot_marker.o: /usr/include/malloc.h /usr/include/sys/param.h
plot_marker.o: /usr/include/limits.h
plot_marker.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plot_marker.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plot_marker.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plot_marker.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plot_marker.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plot_marker.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plot_marker.o: /usr/include/sys/time.h /usr/include/sys/select.h
plot_marker.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plot_marker.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plot_marker.o: /usr/openwin/include/xview/xv_error.h
plot_marker.o: /usr/openwin/include/xview/sun.h
plot_marker.o: /usr/openwin/include/xview/server.h
plot_marker.o: /usr/openwin/include/xview/screen.h
plot_marker.o: /usr/openwin/include/xview/pixwin.h
plot_marker.o: /usr/openwin/include/xview/rect.h
plot_marker.o: /usr/openwin/include/xview/rectlist.h
plot_marker.o: /usr/openwin/include/xview/win_input.h
plot_marker.o: /usr/openwin/include/xview/win_event.h
plot_marker.o: /usr/openwin/include/xview/xv_version.h
plot_marker.o: /usr/openwin/include/xview/icon.h
plot_marker.o: /usr/openwin/include/xview/window.h
plot_marker.o: /usr/openwin/include/xview/drawable.h
plot_marker.o: /usr/openwin/include/xview/attrol.h
plot_marker.o: /usr/openwin/include/xview/svrimage.h
plot_marker.o: /usr/openwin/include/xview/frame.h
plot_marker.o: /usr/openwin/include/xview/openmenu.h
plot_marker.o: /usr/openwin/include/xview/canvas.h
plot_marker.o: /usr/openwin/include/xview/openwin.h
plot_marker.o: /usr/openwin/include/xview/panel.h
plot_marker.o: /usr/openwin/include/xview/font.h
plot_marker.o: /usr/openwin/include/xview/xv_xrect.h
plot_marker.o: /local/include/simpltsy.h /usr/include/math.h
plot_marker.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
plot_marker.o: /usr/include/bits/mathcalls.h /usr/include/values.h
plot_marker.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plot_marker.o: color.h
plot_to_file.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plot_to_file.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plot_to_file.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plot_to_file.o: /usr/include/bits/types.h /usr/include/libio.h
plot_to_file.o: /usr/include/_G_config.h /usr/include/wchar.h
plot_to_file.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plot_to_file.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plot_to_file.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plot_to_file.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plot_to_file.o: /usr/include/time.h /usr/include/X11/X.h
plot_to_file.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plot_to_file.o: /usr/openwin/include/xview/xview.h
plot_to_file.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plot_to_file.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plot_to_file.o: /usr/openwin/include/pixrect/pixrect.h
plot_to_file.o: /usr/openwin/include/pixrect/pr_planegroups.h
plot_to_file.o: /usr/openwin/include/pixrect/pr_util.h
plot_to_file.o: /usr/openwin/include/pixrect/memvar.h
plot_to_file.o: /usr/openwin/include/pixrect/pixfont.h
plot_to_file.o: /usr/openwin/include/pixrect/traprop.h
plot_to_file.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plot_to_file.o: /usr/openwin/include/xview/xv_c_types.h
plot_to_file.o: /usr/openwin/include/xview/generic.h
plot_to_file.o: /usr/openwin/include/xview/pkg_public.h
plot_to_file.o: /usr/openwin/include/xview/pkg.h
plot_to_file.o: /usr/openwin/include/xview/attr.h
plot_to_file.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plot_to_file.o: /usr/include/malloc.h /usr/include/sys/param.h
plot_to_file.o: /usr/include/limits.h
plot_to_file.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plot_to_file.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plot_to_file.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plot_to_file.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plot_to_file.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plot_to_file.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plot_to_file.o: /usr/include/sys/time.h /usr/include/sys/select.h
plot_to_file.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plot_to_file.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plot_to_file.o: /usr/openwin/include/xview/xv_error.h
plot_to_file.o: /usr/openwin/include/xview/sun.h
plot_to_file.o: /usr/openwin/include/xview/server.h
plot_to_file.o: /usr/openwin/include/xview/screen.h
plot_to_file.o: /usr/openwin/include/xview/pixwin.h
plot_to_file.o: /usr/openwin/include/xview/rect.h
plot_to_file.o: /usr/openwin/include/xview/rectlist.h
plot_to_file.o: /usr/openwin/include/xview/win_input.h
plot_to_file.o: /usr/openwin/include/xview/win_event.h
plot_to_file.o: /usr/openwin/include/xview/xv_version.h
plot_to_file.o: /usr/openwin/include/xview/icon.h
plot_to_file.o: /usr/openwin/include/xview/window.h
plot_to_file.o: /usr/openwin/include/xview/drawable.h
plot_to_file.o: /usr/openwin/include/xview/attrol.h
plot_to_file.o: /usr/openwin/include/xview/svrimage.h
plot_to_file.o: /usr/openwin/include/xview/frame.h
plot_to_file.o: /usr/openwin/include/xview/openmenu.h
plot_to_file.o: /usr/openwin/include/xview/canvas.h
plot_to_file.o: /usr/openwin/include/xview/openwin.h
plot_to_file.o: /usr/openwin/include/xview/panel.h
plot_to_file.o: /usr/openwin/include/xview/font.h
plot_to_file.o: /usr/openwin/include/xview/xv_xrect.h
plot_to_file.o: /local/include/simpltsy.h /usr/include/math.h
plot_to_file.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
plot_to_file.o: /usr/include/bits/mathcalls.h /usr/include/values.h
plot_to_file.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plot_to_printer.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plot_to_printer.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plot_to_printer.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plot_to_printer.o: /usr/include/bits/types.h /usr/include/libio.h
plot_to_printer.o: /usr/include/_G_config.h /usr/include/wchar.h
plot_to_printer.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plot_to_printer.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plot_to_printer.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plot_to_printer.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plot_to_printer.o: /usr/include/time.h /usr/include/X11/X.h
plot_to_printer.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plot_to_printer.o: /usr/openwin/include/xview/xview.h
plot_to_printer.o: /usr/openwin/include/xview/xview_xvin.h
plot_to_printer.o: /usr/include/signal.h /usr/include/bits/sigset.h
plot_to_printer.o: /usr/include/bits/signum.h
plot_to_printer.o: /usr/openwin/include/pixrect/pixrect.h
plot_to_printer.o: /usr/openwin/include/pixrect/pr_planegroups.h
plot_to_printer.o: /usr/openwin/include/pixrect/pr_util.h
plot_to_printer.o: /usr/openwin/include/pixrect/memvar.h
plot_to_printer.o: /usr/openwin/include/pixrect/pixfont.h
plot_to_printer.o: /usr/openwin/include/pixrect/traprop.h
plot_to_printer.o: /usr/openwin/include/pixrect/pr_line.h
plot_to_printer.o: /usr/include/stdlib.h
plot_to_printer.o: /usr/openwin/include/xview/xv_c_types.h
plot_to_printer.o: /usr/openwin/include/xview/generic.h
plot_to_printer.o: /usr/openwin/include/xview/pkg_public.h
plot_to_printer.o: /usr/openwin/include/xview/pkg.h
plot_to_printer.o: /usr/openwin/include/xview/attr.h
plot_to_printer.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plot_to_printer.o: /usr/include/malloc.h /usr/include/sys/param.h
plot_to_printer.o: /usr/include/limits.h
plot_to_printer.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plot_to_printer.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plot_to_printer.o: /usr/include/asm/param.h
plot_to_printer.o: /usr/openwin/include/xview/notify.h
plot_to_printer.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plot_to_printer.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plot_to_printer.o: /usr/include/bits/waitflags.h
plot_to_printer.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
plot_to_printer.o: /usr/include/sys/select.h /usr/include/bits/select.h
plot_to_printer.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
plot_to_printer.o: /usr/include/asm/sigcontext.h
plot_to_printer.o: /usr/openwin/include/xview/xv_error.h
plot_to_printer.o: /usr/openwin/include/xview/sun.h
plot_to_printer.o: /usr/openwin/include/xview/server.h
plot_to_printer.o: /usr/openwin/include/xview/screen.h
plot_to_printer.o: /usr/openwin/include/xview/pixwin.h
plot_to_printer.o: /usr/openwin/include/xview/rect.h
plot_to_printer.o: /usr/openwin/include/xview/rectlist.h
plot_to_printer.o: /usr/openwin/include/xview/win_input.h
plot_to_printer.o: /usr/openwin/include/xview/win_event.h
plot_to_printer.o: /usr/openwin/include/xview/xv_version.h
plot_to_printer.o: /usr/openwin/include/xview/icon.h
plot_to_printer.o: /usr/openwin/include/xview/window.h
plot_to_printer.o: /usr/openwin/include/xview/drawable.h
plot_to_printer.o: /usr/openwin/include/xview/attrol.h
plot_to_printer.o: /usr/openwin/include/xview/svrimage.h
plot_to_printer.o: /usr/openwin/include/xview/frame.h
plot_to_printer.o: /usr/openwin/include/xview/openmenu.h
plot_to_printer.o: /usr/openwin/include/xview/canvas.h
plot_to_printer.o: /usr/openwin/include/xview/openwin.h
plot_to_printer.o: /usr/openwin/include/xview/panel.h
plot_to_printer.o: /usr/openwin/include/xview/font.h
plot_to_printer.o: /usr/openwin/include/xview/xv_xrect.h
plot_to_printer.o: /local/include/simpltsy.h /usr/include/math.h
plot_to_printer.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
plot_to_printer.o: /usr/include/bits/mathcalls.h /usr/include/values.h
plot_to_printer.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
plotit.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
plotit.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
plotit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
plotit.o: /usr/include/bits/types.h /usr/include/libio.h
plotit.o: /usr/include/_G_config.h /usr/include/wchar.h
plotit.o: /usr/include/bits/wchar.h /usr/include/gconv.h
plotit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
plotit.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
plotit.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
plotit.o: /usr/include/time.h /usr/include/X11/X.h
plotit.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
plotit.o: /usr/openwin/include/xview/xview.h
plotit.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
plotit.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
plotit.o: /usr/openwin/include/pixrect/pixrect.h
plotit.o: /usr/openwin/include/pixrect/pr_planegroups.h
plotit.o: /usr/openwin/include/pixrect/pr_util.h
plotit.o: /usr/openwin/include/pixrect/memvar.h
plotit.o: /usr/openwin/include/pixrect/pixfont.h
plotit.o: /usr/openwin/include/pixrect/traprop.h
plotit.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
plotit.o: /usr/openwin/include/xview/xv_c_types.h
plotit.o: /usr/openwin/include/xview/generic.h
plotit.o: /usr/openwin/include/xview/pkg_public.h
plotit.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
plotit.o: /usr/openwin/include/xview/base.h /usr/include/string.h
plotit.o: /usr/include/malloc.h /usr/include/sys/param.h
plotit.o: /usr/include/limits.h
plotit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
plotit.o: /usr/include/linux/limits.h /usr/include/linux/param.h
plotit.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
plotit.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
plotit.o: /usr/include/bits/resource.h /usr/include/bits/time.h
plotit.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
plotit.o: /usr/include/sys/time.h /usr/include/sys/select.h
plotit.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
plotit.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
plotit.o: /usr/openwin/include/xview/xv_error.h
plotit.o: /usr/openwin/include/xview/sun.h
plotit.o: /usr/openwin/include/xview/server.h
plotit.o: /usr/openwin/include/xview/screen.h
plotit.o: /usr/openwin/include/xview/pixwin.h
plotit.o: /usr/openwin/include/xview/rect.h
plotit.o: /usr/openwin/include/xview/rectlist.h
plotit.o: /usr/openwin/include/xview/win_input.h
plotit.o: /usr/openwin/include/xview/win_event.h
plotit.o: /usr/openwin/include/xview/xv_version.h
plotit.o: /usr/openwin/include/xview/icon.h
plotit.o: /usr/openwin/include/xview/window.h
plotit.o: /usr/openwin/include/xview/drawable.h
plotit.o: /usr/openwin/include/xview/attrol.h
plotit.o: /usr/openwin/include/xview/svrimage.h
plotit.o: /usr/openwin/include/xview/frame.h
plotit.o: /usr/openwin/include/xview/openmenu.h
plotit.o: /usr/openwin/include/xview/canvas.h
plotit.o: /usr/openwin/include/xview/openwin.h
plotit.o: /usr/openwin/include/xview/panel.h
plotit.o: /usr/openwin/include/xview/font.h
plotit.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
plotit.o: /usr/include/math.h /usr/include/bits/huge_val.h
plotit.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
plotit.o: /usr/include/values.h
plotit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
pointer_in_range.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
pointer_in_range.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
pointer_in_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
pointer_in_range.o: /usr/include/bits/types.h /usr/include/libio.h
pointer_in_range.o: /usr/include/_G_config.h /usr/include/wchar.h
pointer_in_range.o: /usr/include/bits/wchar.h /usr/include/gconv.h
pointer_in_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
pointer_in_range.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
pointer_in_range.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
pointer_in_range.o: /usr/include/time.h /usr/include/X11/X.h
pointer_in_range.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
pointer_in_range.o: /usr/openwin/include/xview/xview.h
pointer_in_range.o: /usr/openwin/include/xview/xview_xvin.h
pointer_in_range.o: /usr/include/signal.h /usr/include/bits/sigset.h
pointer_in_range.o: /usr/include/bits/signum.h
pointer_in_range.o: /usr/openwin/include/pixrect/pixrect.h
pointer_in_range.o: /usr/openwin/include/pixrect/pr_planegroups.h
pointer_in_range.o: /usr/openwin/include/pixrect/pr_util.h
pointer_in_range.o: /usr/openwin/include/pixrect/memvar.h
pointer_in_range.o: /usr/openwin/include/pixrect/pixfont.h
pointer_in_range.o: /usr/openwin/include/pixrect/traprop.h
pointer_in_range.o: /usr/openwin/include/pixrect/pr_line.h
pointer_in_range.o: /usr/include/stdlib.h
pointer_in_range.o: /usr/openwin/include/xview/xv_c_types.h
pointer_in_range.o: /usr/openwin/include/xview/generic.h
pointer_in_range.o: /usr/openwin/include/xview/pkg_public.h
pointer_in_range.o: /usr/openwin/include/xview/pkg.h
pointer_in_range.o: /usr/openwin/include/xview/attr.h
pointer_in_range.o: /usr/openwin/include/xview/base.h /usr/include/string.h
pointer_in_range.o: /usr/include/malloc.h /usr/include/sys/param.h
pointer_in_range.o: /usr/include/limits.h
pointer_in_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
pointer_in_range.o: /usr/include/linux/limits.h /usr/include/linux/param.h
pointer_in_range.o: /usr/include/asm/param.h
pointer_in_range.o: /usr/openwin/include/xview/notify.h
pointer_in_range.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
pointer_in_range.o: /usr/include/bits/resource.h /usr/include/bits/time.h
pointer_in_range.o: /usr/include/bits/waitflags.h
pointer_in_range.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
pointer_in_range.o: /usr/include/sys/select.h /usr/include/bits/select.h
pointer_in_range.o: /usr/include/sys/ucontext.h
pointer_in_range.o: /usr/include/bits/sigcontext.h
pointer_in_range.o: /usr/include/asm/sigcontext.h
pointer_in_range.o: /usr/openwin/include/xview/xv_error.h
pointer_in_range.o: /usr/openwin/include/xview/sun.h
pointer_in_range.o: /usr/openwin/include/xview/server.h
pointer_in_range.o: /usr/openwin/include/xview/screen.h
pointer_in_range.o: /usr/openwin/include/xview/pixwin.h
pointer_in_range.o: /usr/openwin/include/xview/rect.h
pointer_in_range.o: /usr/openwin/include/xview/rectlist.h
pointer_in_range.o: /usr/openwin/include/xview/win_input.h
pointer_in_range.o: /usr/openwin/include/xview/win_event.h
pointer_in_range.o: /usr/openwin/include/xview/xv_version.h
pointer_in_range.o: /usr/openwin/include/xview/icon.h
pointer_in_range.o: /usr/openwin/include/xview/window.h
pointer_in_range.o: /usr/openwin/include/xview/drawable.h
pointer_in_range.o: /usr/openwin/include/xview/attrol.h
pointer_in_range.o: /usr/openwin/include/xview/svrimage.h
pointer_in_range.o: /usr/openwin/include/xview/frame.h
pointer_in_range.o: /usr/openwin/include/xview/openmenu.h
pointer_in_range.o: /usr/openwin/include/xview/canvas.h
pointer_in_range.o: /usr/openwin/include/xview/openwin.h
pointer_in_range.o: /usr/openwin/include/xview/panel.h
pointer_in_range.o: /usr/openwin/include/xview/font.h
pointer_in_range.o: /usr/openwin/include/xview/xv_xrect.h
pointer_in_range.o: /local/include/simpltsy.h /usr/include/math.h
pointer_in_range.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
pointer_in_range.o: /usr/include/bits/mathcalls.h /usr/include/values.h
pointer_in_range.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
polf.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
polf.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
polf.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
polf.o: /usr/include/bits/types.h /usr/include/libio.h
polf.o: /usr/include/_G_config.h /usr/include/wchar.h
polf.o: /usr/include/bits/wchar.h /usr/include/gconv.h
polf.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
polf.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
polf.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
polf.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
polf.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
polf.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
polf.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
polf.o: /usr/openwin/include/pixrect/pixrect.h
polf.o: /usr/openwin/include/pixrect/pr_planegroups.h
polf.o: /usr/openwin/include/pixrect/pr_util.h
polf.o: /usr/openwin/include/pixrect/memvar.h
polf.o: /usr/openwin/include/pixrect/pixfont.h
polf.o: /usr/openwin/include/pixrect/traprop.h
polf.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
polf.o: /usr/openwin/include/xview/xv_c_types.h
polf.o: /usr/openwin/include/xview/generic.h
polf.o: /usr/openwin/include/xview/pkg_public.h
polf.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
polf.o: /usr/openwin/include/xview/base.h /usr/include/string.h
polf.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
polf.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
polf.o: /usr/include/linux/limits.h /usr/include/linux/param.h
polf.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
polf.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
polf.o: /usr/include/bits/resource.h /usr/include/bits/time.h
polf.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
polf.o: /usr/include/sys/time.h /usr/include/sys/select.h
polf.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
polf.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
polf.o: /usr/openwin/include/xview/xv_error.h
polf.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
polf.o: /usr/openwin/include/xview/screen.h
polf.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
polf.o: /usr/openwin/include/xview/rectlist.h
polf.o: /usr/openwin/include/xview/win_input.h
polf.o: /usr/openwin/include/xview/win_event.h
polf.o: /usr/openwin/include/xview/xv_version.h
polf.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
polf.o: /usr/openwin/include/xview/drawable.h
polf.o: /usr/openwin/include/xview/attrol.h
polf.o: /usr/openwin/include/xview/svrimage.h
polf.o: /usr/openwin/include/xview/frame.h
polf.o: /usr/openwin/include/xview/openmenu.h
polf.o: /usr/openwin/include/xview/canvas.h
polf.o: /usr/openwin/include/xview/openwin.h
polf.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
polf.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
polf.o: /usr/include/math.h /usr/include/bits/huge_val.h
polf.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
polf.o: /usr/include/values.h
polf.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
polv.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
polv.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
polv.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
polv.o: /usr/include/bits/types.h /usr/include/libio.h
polv.o: /usr/include/_G_config.h /usr/include/wchar.h
polv.o: /usr/include/bits/wchar.h /usr/include/gconv.h
polv.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
polv.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
polv.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
polv.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
polv.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
polv.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
polv.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
polv.o: /usr/openwin/include/pixrect/pixrect.h
polv.o: /usr/openwin/include/pixrect/pr_planegroups.h
polv.o: /usr/openwin/include/pixrect/pr_util.h
polv.o: /usr/openwin/include/pixrect/memvar.h
polv.o: /usr/openwin/include/pixrect/pixfont.h
polv.o: /usr/openwin/include/pixrect/traprop.h
polv.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
polv.o: /usr/openwin/include/xview/xv_c_types.h
polv.o: /usr/openwin/include/xview/generic.h
polv.o: /usr/openwin/include/xview/pkg_public.h
polv.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
polv.o: /usr/openwin/include/xview/base.h /usr/include/string.h
polv.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
polv.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
polv.o: /usr/include/linux/limits.h /usr/include/linux/param.h
polv.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
polv.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
polv.o: /usr/include/bits/resource.h /usr/include/bits/time.h
polv.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
polv.o: /usr/include/sys/time.h /usr/include/sys/select.h
polv.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
polv.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
polv.o: /usr/openwin/include/xview/xv_error.h
polv.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
polv.o: /usr/openwin/include/xview/screen.h
polv.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
polv.o: /usr/openwin/include/xview/rectlist.h
polv.o: /usr/openwin/include/xview/win_input.h
polv.o: /usr/openwin/include/xview/win_event.h
polv.o: /usr/openwin/include/xview/xv_version.h
polv.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
polv.o: /usr/openwin/include/xview/drawable.h
polv.o: /usr/openwin/include/xview/attrol.h
polv.o: /usr/openwin/include/xview/svrimage.h
polv.o: /usr/openwin/include/xview/frame.h
polv.o: /usr/openwin/include/xview/openmenu.h
polv.o: /usr/openwin/include/xview/canvas.h
polv.o: /usr/openwin/include/xview/openwin.h
polv.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
polv.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
polv.o: /usr/include/math.h /usr/include/bits/huge_val.h
polv.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
polv.o: /usr/include/values.h
polv.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
quit.o: /local/include/simplot.h /usr/include/X11/Xlib.h
quit.o: /usr/include/sys/types.h /usr/include/features.h
quit.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
quit.o: /usr/include/bits/types.h
quit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
quit.o: /usr/include/time.h /usr/include/X11/X.h
quit.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
quit.o: /usr/openwin/include/xview/xview.h
quit.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
quit.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
quit.o: /usr/openwin/include/pixrect/pixrect.h
quit.o: /usr/openwin/include/pixrect/pr_planegroups.h
quit.o: /usr/openwin/include/pixrect/pr_util.h
quit.o: /usr/openwin/include/pixrect/memvar.h
quit.o: /usr/openwin/include/pixrect/pixfont.h
quit.o: /usr/openwin/include/pixrect/traprop.h
quit.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
quit.o: /usr/openwin/include/xview/xv_c_types.h
quit.o: /usr/openwin/include/xview/generic.h
quit.o: /usr/openwin/include/xview/pkg_public.h
quit.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
quit.o: /usr/openwin/include/xview/base.h /usr/include/string.h
quit.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
quit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
quit.o: /usr/include/linux/limits.h /usr/include/linux/param.h
quit.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
quit.o: /usr/include/stdio.h /usr/include/libio.h /usr/include/_G_config.h
quit.o: /usr/include/wchar.h /usr/include/bits/wchar.h /usr/include/gconv.h
quit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
quit.o: /usr/include/bits/stdio_lim.h /usr/include/sys/wait.h
quit.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
quit.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
quit.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
quit.o: /usr/include/sys/select.h /usr/include/bits/select.h
quit.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
quit.o: /usr/include/asm/sigcontext.h /usr/openwin/include/xview/xv_error.h
quit.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
quit.o: /usr/openwin/include/xview/screen.h
quit.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
quit.o: /usr/openwin/include/xview/rectlist.h
quit.o: /usr/openwin/include/xview/win_input.h
quit.o: /usr/openwin/include/xview/win_event.h
quit.o: /usr/openwin/include/xview/xv_version.h
quit.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
quit.o: /usr/openwin/include/xview/drawable.h
quit.o: /usr/openwin/include/xview/attrol.h
quit.o: /usr/openwin/include/xview/svrimage.h
quit.o: /usr/openwin/include/xview/frame.h
quit.o: /usr/openwin/include/xview/openmenu.h
quit.o: /usr/openwin/include/xview/canvas.h
quit.o: /usr/openwin/include/xview/openwin.h
quit.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
quit.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
quit.o: /usr/include/math.h /usr/include/bits/huge_val.h
quit.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
quit.o: /usr/include/values.h
quit.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
read_ctb.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
read_ctb.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
read_ctb.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
read_ctb.o: /usr/include/bits/types.h /usr/include/libio.h
read_ctb.o: /usr/include/_G_config.h /usr/include/wchar.h
read_ctb.o: /usr/include/bits/wchar.h /usr/include/gconv.h
read_ctb.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
read_ctb.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
read_ctb.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
read_ctb.o: /usr/include/time.h /usr/include/X11/X.h
read_ctb.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
read_ctb.o: /usr/openwin/include/xview/xview.h
read_ctb.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
read_ctb.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
read_ctb.o: /usr/openwin/include/pixrect/pixrect.h
read_ctb.o: /usr/openwin/include/pixrect/pr_planegroups.h
read_ctb.o: /usr/openwin/include/pixrect/pr_util.h
read_ctb.o: /usr/openwin/include/pixrect/memvar.h
read_ctb.o: /usr/openwin/include/pixrect/pixfont.h
read_ctb.o: /usr/openwin/include/pixrect/traprop.h
read_ctb.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
read_ctb.o: /usr/openwin/include/xview/xv_c_types.h
read_ctb.o: /usr/openwin/include/xview/generic.h
read_ctb.o: /usr/openwin/include/xview/pkg_public.h
read_ctb.o: /usr/openwin/include/xview/pkg.h
read_ctb.o: /usr/openwin/include/xview/attr.h
read_ctb.o: /usr/openwin/include/xview/base.h /usr/include/string.h
read_ctb.o: /usr/include/malloc.h /usr/include/sys/param.h
read_ctb.o: /usr/include/limits.h
read_ctb.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
read_ctb.o: /usr/include/linux/limits.h /usr/include/linux/param.h
read_ctb.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
read_ctb.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
read_ctb.o: /usr/include/bits/resource.h /usr/include/bits/time.h
read_ctb.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
read_ctb.o: /usr/include/sys/time.h /usr/include/sys/select.h
read_ctb.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
read_ctb.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
read_ctb.o: /usr/openwin/include/xview/xv_error.h
read_ctb.o: /usr/openwin/include/xview/sun.h
read_ctb.o: /usr/openwin/include/xview/server.h
read_ctb.o: /usr/openwin/include/xview/screen.h
read_ctb.o: /usr/openwin/include/xview/pixwin.h
read_ctb.o: /usr/openwin/include/xview/rect.h
read_ctb.o: /usr/openwin/include/xview/rectlist.h
read_ctb.o: /usr/openwin/include/xview/win_input.h
read_ctb.o: /usr/openwin/include/xview/win_event.h
read_ctb.o: /usr/openwin/include/xview/xv_version.h
read_ctb.o: /usr/openwin/include/xview/icon.h
read_ctb.o: /usr/openwin/include/xview/window.h
read_ctb.o: /usr/openwin/include/xview/drawable.h
read_ctb.o: /usr/openwin/include/xview/attrol.h
read_ctb.o: /usr/openwin/include/xview/svrimage.h
read_ctb.o: /usr/openwin/include/xview/frame.h
read_ctb.o: /usr/openwin/include/xview/openmenu.h
read_ctb.o: /usr/openwin/include/xview/canvas.h
read_ctb.o: /usr/openwin/include/xview/openwin.h
read_ctb.o: /usr/openwin/include/xview/panel.h
read_ctb.o: /usr/openwin/include/xview/font.h
read_ctb.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
read_ctb.o: /usr/include/math.h /usr/include/bits/huge_val.h
read_ctb.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
read_ctb.o: /usr/include/values.h
read_ctb.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
rephase.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
rephase.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
rephase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
rephase.o: /usr/include/bits/types.h /usr/include/libio.h
rephase.o: /usr/include/_G_config.h /usr/include/wchar.h
rephase.o: /usr/include/bits/wchar.h /usr/include/gconv.h
rephase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
rephase.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
rephase.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
rephase.o: /usr/include/time.h /usr/include/X11/X.h
rephase.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
rephase.o: /usr/openwin/include/xview/xview.h
rephase.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
rephase.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
rephase.o: /usr/openwin/include/pixrect/pixrect.h
rephase.o: /usr/openwin/include/pixrect/pr_planegroups.h
rephase.o: /usr/openwin/include/pixrect/pr_util.h
rephase.o: /usr/openwin/include/pixrect/memvar.h
rephase.o: /usr/openwin/include/pixrect/pixfont.h
rephase.o: /usr/openwin/include/pixrect/traprop.h
rephase.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
rephase.o: /usr/openwin/include/xview/xv_c_types.h
rephase.o: /usr/openwin/include/xview/generic.h
rephase.o: /usr/openwin/include/xview/pkg_public.h
rephase.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
rephase.o: /usr/openwin/include/xview/base.h /usr/include/string.h
rephase.o: /usr/include/malloc.h /usr/include/sys/param.h
rephase.o: /usr/include/limits.h
rephase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
rephase.o: /usr/include/linux/limits.h /usr/include/linux/param.h
rephase.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
rephase.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
rephase.o: /usr/include/bits/resource.h /usr/include/bits/time.h
rephase.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
rephase.o: /usr/include/sys/time.h /usr/include/sys/select.h
rephase.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
rephase.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
rephase.o: /usr/openwin/include/xview/xv_error.h
rephase.o: /usr/openwin/include/xview/sun.h
rephase.o: /usr/openwin/include/xview/server.h
rephase.o: /usr/openwin/include/xview/screen.h
rephase.o: /usr/openwin/include/xview/pixwin.h
rephase.o: /usr/openwin/include/xview/rect.h
rephase.o: /usr/openwin/include/xview/rectlist.h
rephase.o: /usr/openwin/include/xview/win_input.h
rephase.o: /usr/openwin/include/xview/win_event.h
rephase.o: /usr/openwin/include/xview/xv_version.h
rephase.o: /usr/openwin/include/xview/icon.h
rephase.o: /usr/openwin/include/xview/window.h
rephase.o: /usr/openwin/include/xview/drawable.h
rephase.o: /usr/openwin/include/xview/attrol.h
rephase.o: /usr/openwin/include/xview/svrimage.h
rephase.o: /usr/openwin/include/xview/frame.h
rephase.o: /usr/openwin/include/xview/openmenu.h
rephase.o: /usr/openwin/include/xview/canvas.h
rephase.o: /usr/openwin/include/xview/openwin.h
rephase.o: /usr/openwin/include/xview/panel.h
rephase.o: /usr/openwin/include/xview/font.h
rephase.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
rephase.o: /usr/include/math.h /usr/include/bits/huge_val.h
rephase.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
rephase.o: /usr/include/values.h
rephase.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
save_expansion.o: /local/include/simplot.h /usr/include/X11/Xlib.h
save_expansion.o: /usr/include/sys/types.h /usr/include/features.h
save_expansion.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
save_expansion.o: /usr/include/bits/types.h
save_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
save_expansion.o: /usr/include/time.h /usr/include/X11/X.h
save_expansion.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
save_expansion.o: /usr/openwin/include/xview/xview.h
save_expansion.o: /usr/openwin/include/xview/xview_xvin.h
save_expansion.o: /usr/include/signal.h /usr/include/bits/sigset.h
save_expansion.o: /usr/include/bits/signum.h
save_expansion.o: /usr/openwin/include/pixrect/pixrect.h
save_expansion.o: /usr/openwin/include/pixrect/pr_planegroups.h
save_expansion.o: /usr/openwin/include/pixrect/pr_util.h
save_expansion.o: /usr/openwin/include/pixrect/memvar.h
save_expansion.o: /usr/openwin/include/pixrect/pixfont.h
save_expansion.o: /usr/openwin/include/pixrect/traprop.h
save_expansion.o: /usr/openwin/include/pixrect/pr_line.h
save_expansion.o: /usr/include/stdlib.h
save_expansion.o: /usr/openwin/include/xview/xv_c_types.h
save_expansion.o: /usr/openwin/include/xview/generic.h
save_expansion.o: /usr/openwin/include/xview/pkg_public.h
save_expansion.o: /usr/openwin/include/xview/pkg.h
save_expansion.o: /usr/openwin/include/xview/attr.h
save_expansion.o: /usr/openwin/include/xview/base.h /usr/include/string.h
save_expansion.o: /usr/include/malloc.h /usr/include/sys/param.h
save_expansion.o: /usr/include/limits.h
save_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
save_expansion.o: /usr/include/linux/limits.h /usr/include/linux/param.h
save_expansion.o: /usr/include/asm/param.h
save_expansion.o: /usr/openwin/include/xview/notify.h /usr/include/stdio.h
save_expansion.o: /usr/include/libio.h /usr/include/_G_config.h
save_expansion.o: /usr/include/wchar.h /usr/include/bits/wchar.h
save_expansion.o: /usr/include/gconv.h
save_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
save_expansion.o: /usr/include/bits/stdio_lim.h /usr/include/sys/wait.h
save_expansion.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
save_expansion.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
save_expansion.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
save_expansion.o: /usr/include/sys/select.h /usr/include/bits/select.h
save_expansion.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
save_expansion.o: /usr/include/asm/sigcontext.h
save_expansion.o: /usr/openwin/include/xview/xv_error.h
save_expansion.o: /usr/openwin/include/xview/sun.h
save_expansion.o: /usr/openwin/include/xview/server.h
save_expansion.o: /usr/openwin/include/xview/screen.h
save_expansion.o: /usr/openwin/include/xview/pixwin.h
save_expansion.o: /usr/openwin/include/xview/rect.h
save_expansion.o: /usr/openwin/include/xview/rectlist.h
save_expansion.o: /usr/openwin/include/xview/win_input.h
save_expansion.o: /usr/openwin/include/xview/win_event.h
save_expansion.o: /usr/openwin/include/xview/xv_version.h
save_expansion.o: /usr/openwin/include/xview/icon.h
save_expansion.o: /usr/openwin/include/xview/window.h
save_expansion.o: /usr/openwin/include/xview/drawable.h
save_expansion.o: /usr/openwin/include/xview/attrol.h
save_expansion.o: /usr/openwin/include/xview/svrimage.h
save_expansion.o: /usr/openwin/include/xview/frame.h
save_expansion.o: /usr/openwin/include/xview/openmenu.h
save_expansion.o: /usr/openwin/include/xview/canvas.h
save_expansion.o: /usr/openwin/include/xview/openwin.h
save_expansion.o: /usr/openwin/include/xview/panel.h
save_expansion.o: /usr/openwin/include/xview/font.h
save_expansion.o: /usr/openwin/include/xview/xv_xrect.h
save_expansion.o: /local/include/simpltsy.h /usr/include/math.h
save_expansion.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
save_expansion.o: /usr/include/bits/mathcalls.h /usr/include/values.h
save_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
save_status.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
save_status.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
save_status.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
save_status.o: /usr/include/bits/types.h /usr/include/libio.h
save_status.o: /usr/include/_G_config.h /usr/include/wchar.h
save_status.o: /usr/include/bits/wchar.h /usr/include/gconv.h
save_status.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
save_status.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
save_status.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
save_status.o: /usr/include/time.h /usr/include/X11/X.h
save_status.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
save_status.o: /usr/openwin/include/xview/xview.h
save_status.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
save_status.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
save_status.o: /usr/openwin/include/pixrect/pixrect.h
save_status.o: /usr/openwin/include/pixrect/pr_planegroups.h
save_status.o: /usr/openwin/include/pixrect/pr_util.h
save_status.o: /usr/openwin/include/pixrect/memvar.h
save_status.o: /usr/openwin/include/pixrect/pixfont.h
save_status.o: /usr/openwin/include/pixrect/traprop.h
save_status.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
save_status.o: /usr/openwin/include/xview/xv_c_types.h
save_status.o: /usr/openwin/include/xview/generic.h
save_status.o: /usr/openwin/include/xview/pkg_public.h
save_status.o: /usr/openwin/include/xview/pkg.h
save_status.o: /usr/openwin/include/xview/attr.h
save_status.o: /usr/openwin/include/xview/base.h /usr/include/string.h
save_status.o: /usr/include/malloc.h /usr/include/sys/param.h
save_status.o: /usr/include/limits.h
save_status.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
save_status.o: /usr/include/linux/limits.h /usr/include/linux/param.h
save_status.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
save_status.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
save_status.o: /usr/include/bits/resource.h /usr/include/bits/time.h
save_status.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
save_status.o: /usr/include/sys/time.h /usr/include/sys/select.h
save_status.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
save_status.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
save_status.o: /usr/openwin/include/xview/xv_error.h
save_status.o: /usr/openwin/include/xview/sun.h
save_status.o: /usr/openwin/include/xview/server.h
save_status.o: /usr/openwin/include/xview/screen.h
save_status.o: /usr/openwin/include/xview/pixwin.h
save_status.o: /usr/openwin/include/xview/rect.h
save_status.o: /usr/openwin/include/xview/rectlist.h
save_status.o: /usr/openwin/include/xview/win_input.h
save_status.o: /usr/openwin/include/xview/win_event.h
save_status.o: /usr/openwin/include/xview/xv_version.h
save_status.o: /usr/openwin/include/xview/icon.h
save_status.o: /usr/openwin/include/xview/window.h
save_status.o: /usr/openwin/include/xview/drawable.h
save_status.o: /usr/openwin/include/xview/attrol.h
save_status.o: /usr/openwin/include/xview/svrimage.h
save_status.o: /usr/openwin/include/xview/frame.h
save_status.o: /usr/openwin/include/xview/openmenu.h
save_status.o: /usr/openwin/include/xview/canvas.h
save_status.o: /usr/openwin/include/xview/openwin.h
save_status.o: /usr/openwin/include/xview/panel.h
save_status.o: /usr/openwin/include/xview/font.h
save_status.o: /usr/openwin/include/xview/xv_xrect.h
save_status.o: /local/include/simpltsy.h /usr/include/math.h
save_status.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
save_status.o: /usr/include/bits/mathcalls.h /usr/include/values.h
save_status.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
scanpar.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
scanpar.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
scanpar.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
scanpar.o: /usr/include/bits/types.h /usr/include/libio.h
scanpar.o: /usr/include/_G_config.h /usr/include/wchar.h
scanpar.o: /usr/include/bits/wchar.h /usr/include/gconv.h
scanpar.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
scanpar.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
scanpar.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
scanpar.o: /usr/include/time.h /usr/include/X11/X.h
scanpar.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
scanpar.o: /usr/openwin/include/xview/xview.h
scanpar.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
scanpar.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
scanpar.o: /usr/openwin/include/pixrect/pixrect.h
scanpar.o: /usr/openwin/include/pixrect/pr_planegroups.h
scanpar.o: /usr/openwin/include/pixrect/pr_util.h
scanpar.o: /usr/openwin/include/pixrect/memvar.h
scanpar.o: /usr/openwin/include/pixrect/pixfont.h
scanpar.o: /usr/openwin/include/pixrect/traprop.h
scanpar.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
scanpar.o: /usr/openwin/include/xview/xv_c_types.h
scanpar.o: /usr/openwin/include/xview/generic.h
scanpar.o: /usr/openwin/include/xview/pkg_public.h
scanpar.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
scanpar.o: /usr/openwin/include/xview/base.h /usr/include/string.h
scanpar.o: /usr/include/malloc.h /usr/include/sys/param.h
scanpar.o: /usr/include/limits.h
scanpar.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
scanpar.o: /usr/include/linux/limits.h /usr/include/linux/param.h
scanpar.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
scanpar.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
scanpar.o: /usr/include/bits/resource.h /usr/include/bits/time.h
scanpar.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
scanpar.o: /usr/include/sys/time.h /usr/include/sys/select.h
scanpar.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
scanpar.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
scanpar.o: /usr/openwin/include/xview/xv_error.h
scanpar.o: /usr/openwin/include/xview/sun.h
scanpar.o: /usr/openwin/include/xview/server.h
scanpar.o: /usr/openwin/include/xview/screen.h
scanpar.o: /usr/openwin/include/xview/pixwin.h
scanpar.o: /usr/openwin/include/xview/rect.h
scanpar.o: /usr/openwin/include/xview/rectlist.h
scanpar.o: /usr/openwin/include/xview/win_input.h
scanpar.o: /usr/openwin/include/xview/win_event.h
scanpar.o: /usr/openwin/include/xview/xv_version.h
scanpar.o: /usr/openwin/include/xview/icon.h
scanpar.o: /usr/openwin/include/xview/window.h
scanpar.o: /usr/openwin/include/xview/drawable.h
scanpar.o: /usr/openwin/include/xview/attrol.h
scanpar.o: /usr/openwin/include/xview/svrimage.h
scanpar.o: /usr/openwin/include/xview/frame.h
scanpar.o: /usr/openwin/include/xview/openmenu.h
scanpar.o: /usr/openwin/include/xview/canvas.h
scanpar.o: /usr/openwin/include/xview/openwin.h
scanpar.o: /usr/openwin/include/xview/panel.h
scanpar.o: /usr/openwin/include/xview/font.h
scanpar.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
scanpar.o: /usr/include/math.h /usr/include/bits/huge_val.h
scanpar.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
scanpar.o: /usr/include/values.h
scanpar.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
setref.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
setref.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
setref.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
setref.o: /usr/include/bits/types.h /usr/include/libio.h
setref.o: /usr/include/_G_config.h /usr/include/wchar.h
setref.o: /usr/include/bits/wchar.h /usr/include/gconv.h
setref.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
setref.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
setref.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
setref.o: /usr/include/time.h /usr/include/X11/X.h
setref.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
setref.o: /usr/openwin/include/xview/xview.h
setref.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
setref.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
setref.o: /usr/openwin/include/pixrect/pixrect.h
setref.o: /usr/openwin/include/pixrect/pr_planegroups.h
setref.o: /usr/openwin/include/pixrect/pr_util.h
setref.o: /usr/openwin/include/pixrect/memvar.h
setref.o: /usr/openwin/include/pixrect/pixfont.h
setref.o: /usr/openwin/include/pixrect/traprop.h
setref.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
setref.o: /usr/openwin/include/xview/xv_c_types.h
setref.o: /usr/openwin/include/xview/generic.h
setref.o: /usr/openwin/include/xview/pkg_public.h
setref.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
setref.o: /usr/openwin/include/xview/base.h /usr/include/string.h
setref.o: /usr/include/malloc.h /usr/include/sys/param.h
setref.o: /usr/include/limits.h
setref.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
setref.o: /usr/include/linux/limits.h /usr/include/linux/param.h
setref.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
setref.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
setref.o: /usr/include/bits/resource.h /usr/include/bits/time.h
setref.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
setref.o: /usr/include/sys/time.h /usr/include/sys/select.h
setref.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
setref.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
setref.o: /usr/openwin/include/xview/xv_error.h
setref.o: /usr/openwin/include/xview/sun.h
setref.o: /usr/openwin/include/xview/server.h
setref.o: /usr/openwin/include/xview/screen.h
setref.o: /usr/openwin/include/xview/pixwin.h
setref.o: /usr/openwin/include/xview/rect.h
setref.o: /usr/openwin/include/xview/rectlist.h
setref.o: /usr/openwin/include/xview/win_input.h
setref.o: /usr/openwin/include/xview/win_event.h
setref.o: /usr/openwin/include/xview/xv_version.h
setref.o: /usr/openwin/include/xview/icon.h
setref.o: /usr/openwin/include/xview/window.h
setref.o: /usr/openwin/include/xview/drawable.h
setref.o: /usr/openwin/include/xview/attrol.h
setref.o: /usr/openwin/include/xview/svrimage.h
setref.o: /usr/openwin/include/xview/frame.h
setref.o: /usr/openwin/include/xview/openmenu.h
setref.o: /usr/openwin/include/xview/canvas.h
setref.o: /usr/openwin/include/xview/openwin.h
setref.o: /usr/openwin/include/xview/panel.h
setref.o: /usr/openwin/include/xview/font.h
setref.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
setref.o: /usr/include/math.h /usr/include/bits/huge_val.h
setref.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
setref.o: /usr/include/values.h
setref.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
show_help.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
show_help.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
show_help.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
show_help.o: /usr/include/bits/types.h /usr/include/libio.h
show_help.o: /usr/include/_G_config.h /usr/include/wchar.h
show_help.o: /usr/include/bits/wchar.h /usr/include/gconv.h
show_help.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
show_help.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
show_help.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
show_help.o: /usr/include/time.h /usr/include/X11/X.h
show_help.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
show_help.o: /usr/openwin/include/xview/xview.h
show_help.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
show_help.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
show_help.o: /usr/openwin/include/pixrect/pixrect.h
show_help.o: /usr/openwin/include/pixrect/pr_planegroups.h
show_help.o: /usr/openwin/include/pixrect/pr_util.h
show_help.o: /usr/openwin/include/pixrect/memvar.h
show_help.o: /usr/openwin/include/pixrect/pixfont.h
show_help.o: /usr/openwin/include/pixrect/traprop.h
show_help.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
show_help.o: /usr/openwin/include/xview/xv_c_types.h
show_help.o: /usr/openwin/include/xview/generic.h
show_help.o: /usr/openwin/include/xview/pkg_public.h
show_help.o: /usr/openwin/include/xview/pkg.h
show_help.o: /usr/openwin/include/xview/attr.h
show_help.o: /usr/openwin/include/xview/base.h /usr/include/string.h
show_help.o: /usr/include/malloc.h /usr/include/sys/param.h
show_help.o: /usr/include/limits.h
show_help.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
show_help.o: /usr/include/linux/limits.h /usr/include/linux/param.h
show_help.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
show_help.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
show_help.o: /usr/include/bits/resource.h /usr/include/bits/time.h
show_help.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
show_help.o: /usr/include/sys/time.h /usr/include/sys/select.h
show_help.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
show_help.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
show_help.o: /usr/openwin/include/xview/xv_error.h
show_help.o: /usr/openwin/include/xview/sun.h
show_help.o: /usr/openwin/include/xview/server.h
show_help.o: /usr/openwin/include/xview/screen.h
show_help.o: /usr/openwin/include/xview/pixwin.h
show_help.o: /usr/openwin/include/xview/rect.h
show_help.o: /usr/openwin/include/xview/rectlist.h
show_help.o: /usr/openwin/include/xview/win_input.h
show_help.o: /usr/openwin/include/xview/win_event.h
show_help.o: /usr/openwin/include/xview/xv_version.h
show_help.o: /usr/openwin/include/xview/icon.h
show_help.o: /usr/openwin/include/xview/window.h
show_help.o: /usr/openwin/include/xview/drawable.h
show_help.o: /usr/openwin/include/xview/attrol.h
show_help.o: /usr/openwin/include/xview/svrimage.h
show_help.o: /usr/openwin/include/xview/frame.h
show_help.o: /usr/openwin/include/xview/openmenu.h
show_help.o: /usr/openwin/include/xview/canvas.h
show_help.o: /usr/openwin/include/xview/openwin.h
show_help.o: /usr/openwin/include/xview/panel.h
show_help.o: /usr/openwin/include/xview/font.h
show_help.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
show_help.o: /usr/include/math.h /usr/include/bits/huge_val.h
show_help.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
show_help.o: /usr/include/values.h
show_help.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
smooth.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
smooth.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
smooth.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
smooth.o: /usr/include/bits/types.h /usr/include/libio.h
smooth.o: /usr/include/_G_config.h /usr/include/wchar.h
smooth.o: /usr/include/bits/wchar.h /usr/include/gconv.h
smooth.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
smooth.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
smooth.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
smooth.o: /usr/include/time.h /usr/include/X11/X.h
smooth.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
smooth.o: /usr/openwin/include/xview/xview.h
smooth.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
smooth.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
smooth.o: /usr/openwin/include/pixrect/pixrect.h
smooth.o: /usr/openwin/include/pixrect/pr_planegroups.h
smooth.o: /usr/openwin/include/pixrect/pr_util.h
smooth.o: /usr/openwin/include/pixrect/memvar.h
smooth.o: /usr/openwin/include/pixrect/pixfont.h
smooth.o: /usr/openwin/include/pixrect/traprop.h
smooth.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
smooth.o: /usr/openwin/include/xview/xv_c_types.h
smooth.o: /usr/openwin/include/xview/generic.h
smooth.o: /usr/openwin/include/xview/pkg_public.h
smooth.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
smooth.o: /usr/openwin/include/xview/base.h /usr/include/string.h
smooth.o: /usr/include/malloc.h /usr/include/sys/param.h
smooth.o: /usr/include/limits.h
smooth.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
smooth.o: /usr/include/linux/limits.h /usr/include/linux/param.h
smooth.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
smooth.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
smooth.o: /usr/include/bits/resource.h /usr/include/bits/time.h
smooth.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
smooth.o: /usr/include/sys/time.h /usr/include/sys/select.h
smooth.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
smooth.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
smooth.o: /usr/openwin/include/xview/xv_error.h
smooth.o: /usr/openwin/include/xview/sun.h
smooth.o: /usr/openwin/include/xview/server.h
smooth.o: /usr/openwin/include/xview/screen.h
smooth.o: /usr/openwin/include/xview/pixwin.h
smooth.o: /usr/openwin/include/xview/rect.h
smooth.o: /usr/openwin/include/xview/rectlist.h
smooth.o: /usr/openwin/include/xview/win_input.h
smooth.o: /usr/openwin/include/xview/win_event.h
smooth.o: /usr/openwin/include/xview/xv_version.h
smooth.o: /usr/openwin/include/xview/icon.h
smooth.o: /usr/openwin/include/xview/window.h
smooth.o: /usr/openwin/include/xview/drawable.h
smooth.o: /usr/openwin/include/xview/attrol.h
smooth.o: /usr/openwin/include/xview/svrimage.h
smooth.o: /usr/openwin/include/xview/frame.h
smooth.o: /usr/openwin/include/xview/openmenu.h
smooth.o: /usr/openwin/include/xview/canvas.h
smooth.o: /usr/openwin/include/xview/openwin.h
smooth.o: /usr/openwin/include/xview/panel.h
smooth.o: /usr/openwin/include/xview/font.h
smooth.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
smooth.o: /usr/include/math.h /usr/include/bits/huge_val.h
smooth.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
smooth.o: /usr/include/values.h
smooth.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
split_region.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
split_region.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
split_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
split_region.o: /usr/include/bits/types.h /usr/include/libio.h
split_region.o: /usr/include/_G_config.h /usr/include/wchar.h
split_region.o: /usr/include/bits/wchar.h /usr/include/gconv.h
split_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
split_region.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
split_region.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
split_region.o: /usr/include/time.h /usr/include/X11/X.h
split_region.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
split_region.o: /usr/openwin/include/xview/xview.h
split_region.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
split_region.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
split_region.o: /usr/openwin/include/pixrect/pixrect.h
split_region.o: /usr/openwin/include/pixrect/pr_planegroups.h
split_region.o: /usr/openwin/include/pixrect/pr_util.h
split_region.o: /usr/openwin/include/pixrect/memvar.h
split_region.o: /usr/openwin/include/pixrect/pixfont.h
split_region.o: /usr/openwin/include/pixrect/traprop.h
split_region.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
split_region.o: /usr/openwin/include/xview/xv_c_types.h
split_region.o: /usr/openwin/include/xview/generic.h
split_region.o: /usr/openwin/include/xview/pkg_public.h
split_region.o: /usr/openwin/include/xview/pkg.h
split_region.o: /usr/openwin/include/xview/attr.h
split_region.o: /usr/openwin/include/xview/base.h /usr/include/string.h
split_region.o: /usr/include/malloc.h /usr/include/sys/param.h
split_region.o: /usr/include/limits.h
split_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
split_region.o: /usr/include/linux/limits.h /usr/include/linux/param.h
split_region.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
split_region.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
split_region.o: /usr/include/bits/resource.h /usr/include/bits/time.h
split_region.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
split_region.o: /usr/include/sys/time.h /usr/include/sys/select.h
split_region.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
split_region.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
split_region.o: /usr/openwin/include/xview/xv_error.h
split_region.o: /usr/openwin/include/xview/sun.h
split_region.o: /usr/openwin/include/xview/server.h
split_region.o: /usr/openwin/include/xview/screen.h
split_region.o: /usr/openwin/include/xview/pixwin.h
split_region.o: /usr/openwin/include/xview/rect.h
split_region.o: /usr/openwin/include/xview/rectlist.h
split_region.o: /usr/openwin/include/xview/win_input.h
split_region.o: /usr/openwin/include/xview/win_event.h
split_region.o: /usr/openwin/include/xview/xv_version.h
split_region.o: /usr/openwin/include/xview/icon.h
split_region.o: /usr/openwin/include/xview/window.h
split_region.o: /usr/openwin/include/xview/drawable.h
split_region.o: /usr/openwin/include/xview/attrol.h
split_region.o: /usr/openwin/include/xview/svrimage.h
split_region.o: /usr/openwin/include/xview/frame.h
split_region.o: /usr/openwin/include/xview/openmenu.h
split_region.o: /usr/openwin/include/xview/canvas.h
split_region.o: /usr/openwin/include/xview/openwin.h
split_region.o: /usr/openwin/include/xview/panel.h
split_region.o: /usr/openwin/include/xview/font.h
split_region.o: /usr/openwin/include/xview/xv_xrect.h
split_region.o: /local/include/simpltsy.h /usr/include/math.h
split_region.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
split_region.o: /usr/include/bits/mathcalls.h /usr/include/values.h
split_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
textblock.o: /local/include/simplot.h /usr/include/X11/Xlib.h
textblock.o: /usr/include/sys/types.h /usr/include/features.h
textblock.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
textblock.o: /usr/include/bits/types.h
textblock.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
textblock.o: /usr/include/time.h /usr/include/X11/X.h
textblock.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
textblock.o: /usr/openwin/include/xview/xview.h
textblock.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
textblock.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
textblock.o: /usr/openwin/include/pixrect/pixrect.h
textblock.o: /usr/openwin/include/pixrect/pr_planegroups.h
textblock.o: /usr/openwin/include/pixrect/pr_util.h
textblock.o: /usr/openwin/include/pixrect/memvar.h
textblock.o: /usr/openwin/include/pixrect/pixfont.h
textblock.o: /usr/openwin/include/pixrect/traprop.h
textblock.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
textblock.o: /usr/openwin/include/xview/xv_c_types.h
textblock.o: /usr/openwin/include/xview/generic.h
textblock.o: /usr/openwin/include/xview/pkg_public.h
textblock.o: /usr/openwin/include/xview/pkg.h
textblock.o: /usr/openwin/include/xview/attr.h
textblock.o: /usr/openwin/include/xview/base.h /usr/include/string.h
textblock.o: /usr/include/malloc.h /usr/include/sys/param.h
textblock.o: /usr/include/limits.h
textblock.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
textblock.o: /usr/include/linux/limits.h /usr/include/linux/param.h
textblock.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
textblock.o: /usr/include/stdio.h /usr/include/libio.h
textblock.o: /usr/include/_G_config.h /usr/include/wchar.h
textblock.o: /usr/include/bits/wchar.h /usr/include/gconv.h
textblock.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
textblock.o: /usr/include/bits/stdio_lim.h /usr/include/sys/wait.h
textblock.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
textblock.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
textblock.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
textblock.o: /usr/include/sys/select.h /usr/include/bits/select.h
textblock.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
textblock.o: /usr/include/asm/sigcontext.h
textblock.o: /usr/openwin/include/xview/xv_error.h
textblock.o: /usr/openwin/include/xview/sun.h
textblock.o: /usr/openwin/include/xview/server.h
textblock.o: /usr/openwin/include/xview/screen.h
textblock.o: /usr/openwin/include/xview/pixwin.h
textblock.o: /usr/openwin/include/xview/rect.h
textblock.o: /usr/openwin/include/xview/rectlist.h
textblock.o: /usr/openwin/include/xview/win_input.h
textblock.o: /usr/openwin/include/xview/win_event.h
textblock.o: /usr/openwin/include/xview/xv_version.h
textblock.o: /usr/openwin/include/xview/icon.h
textblock.o: /usr/openwin/include/xview/window.h
textblock.o: /usr/openwin/include/xview/drawable.h
textblock.o: /usr/openwin/include/xview/attrol.h
textblock.o: /usr/openwin/include/xview/svrimage.h
textblock.o: /usr/openwin/include/xview/frame.h
textblock.o: /usr/openwin/include/xview/openmenu.h
textblock.o: /usr/openwin/include/xview/canvas.h
textblock.o: /usr/openwin/include/xview/openwin.h
textblock.o: /usr/openwin/include/xview/panel.h
textblock.o: /usr/openwin/include/xview/font.h
textblock.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
textblock.o: /usr/include/math.h /usr/include/bits/huge_val.h
textblock.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
textblock.o: /usr/include/values.h
textblock.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
toggle_yunits.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
toggle_yunits.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
toggle_yunits.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
toggle_yunits.o: /usr/include/bits/types.h /usr/include/libio.h
toggle_yunits.o: /usr/include/_G_config.h /usr/include/wchar.h
toggle_yunits.o: /usr/include/bits/wchar.h /usr/include/gconv.h
toggle_yunits.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
toggle_yunits.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
toggle_yunits.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
toggle_yunits.o: /usr/include/time.h /usr/include/X11/X.h
toggle_yunits.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
toggle_yunits.o: /usr/openwin/include/xview/xview.h
toggle_yunits.o: /usr/openwin/include/xview/xview_xvin.h
toggle_yunits.o: /usr/include/signal.h /usr/include/bits/sigset.h
toggle_yunits.o: /usr/include/bits/signum.h
toggle_yunits.o: /usr/openwin/include/pixrect/pixrect.h
toggle_yunits.o: /usr/openwin/include/pixrect/pr_planegroups.h
toggle_yunits.o: /usr/openwin/include/pixrect/pr_util.h
toggle_yunits.o: /usr/openwin/include/pixrect/memvar.h
toggle_yunits.o: /usr/openwin/include/pixrect/pixfont.h
toggle_yunits.o: /usr/openwin/include/pixrect/traprop.h
toggle_yunits.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
toggle_yunits.o: /usr/openwin/include/xview/xv_c_types.h
toggle_yunits.o: /usr/openwin/include/xview/generic.h
toggle_yunits.o: /usr/openwin/include/xview/pkg_public.h
toggle_yunits.o: /usr/openwin/include/xview/pkg.h
toggle_yunits.o: /usr/openwin/include/xview/attr.h
toggle_yunits.o: /usr/openwin/include/xview/base.h /usr/include/string.h
toggle_yunits.o: /usr/include/malloc.h /usr/include/sys/param.h
toggle_yunits.o: /usr/include/limits.h
toggle_yunits.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
toggle_yunits.o: /usr/include/linux/limits.h /usr/include/linux/param.h
toggle_yunits.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
toggle_yunits.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
toggle_yunits.o: /usr/include/bits/resource.h /usr/include/bits/time.h
toggle_yunits.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
toggle_yunits.o: /usr/include/sys/time.h /usr/include/sys/select.h
toggle_yunits.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
toggle_yunits.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
toggle_yunits.o: /usr/openwin/include/xview/xv_error.h
toggle_yunits.o: /usr/openwin/include/xview/sun.h
toggle_yunits.o: /usr/openwin/include/xview/server.h
toggle_yunits.o: /usr/openwin/include/xview/screen.h
toggle_yunits.o: /usr/openwin/include/xview/pixwin.h
toggle_yunits.o: /usr/openwin/include/xview/rect.h
toggle_yunits.o: /usr/openwin/include/xview/rectlist.h
toggle_yunits.o: /usr/openwin/include/xview/win_input.h
toggle_yunits.o: /usr/openwin/include/xview/win_event.h
toggle_yunits.o: /usr/openwin/include/xview/xv_version.h
toggle_yunits.o: /usr/openwin/include/xview/icon.h
toggle_yunits.o: /usr/openwin/include/xview/window.h
toggle_yunits.o: /usr/openwin/include/xview/drawable.h
toggle_yunits.o: /usr/openwin/include/xview/attrol.h
toggle_yunits.o: /usr/openwin/include/xview/svrimage.h
toggle_yunits.o: /usr/openwin/include/xview/frame.h
toggle_yunits.o: /usr/openwin/include/xview/openmenu.h
toggle_yunits.o: /usr/openwin/include/xview/canvas.h
toggle_yunits.o: /usr/openwin/include/xview/openwin.h
toggle_yunits.o: /usr/openwin/include/xview/panel.h
toggle_yunits.o: /usr/openwin/include/xview/font.h
toggle_yunits.o: /usr/openwin/include/xview/xv_xrect.h
toggle_yunits.o: /local/include/simpltsy.h /usr/include/math.h
toggle_yunits.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
toggle_yunits.o: /usr/include/bits/mathcalls.h /usr/include/values.h
toggle_yunits.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
undo_expansion.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
undo_expansion.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
undo_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
undo_expansion.o: /usr/include/bits/types.h /usr/include/libio.h
undo_expansion.o: /usr/include/_G_config.h /usr/include/wchar.h
undo_expansion.o: /usr/include/bits/wchar.h /usr/include/gconv.h
undo_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
undo_expansion.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
undo_expansion.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
undo_expansion.o: /usr/include/time.h /usr/include/X11/X.h
undo_expansion.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
undo_expansion.o: /usr/openwin/include/xview/xview.h
undo_expansion.o: /usr/openwin/include/xview/xview_xvin.h
undo_expansion.o: /usr/include/signal.h /usr/include/bits/sigset.h
undo_expansion.o: /usr/include/bits/signum.h
undo_expansion.o: /usr/openwin/include/pixrect/pixrect.h
undo_expansion.o: /usr/openwin/include/pixrect/pr_planegroups.h
undo_expansion.o: /usr/openwin/include/pixrect/pr_util.h
undo_expansion.o: /usr/openwin/include/pixrect/memvar.h
undo_expansion.o: /usr/openwin/include/pixrect/pixfont.h
undo_expansion.o: /usr/openwin/include/pixrect/traprop.h
undo_expansion.o: /usr/openwin/include/pixrect/pr_line.h
undo_expansion.o: /usr/include/stdlib.h
undo_expansion.o: /usr/openwin/include/xview/xv_c_types.h
undo_expansion.o: /usr/openwin/include/xview/generic.h
undo_expansion.o: /usr/openwin/include/xview/pkg_public.h
undo_expansion.o: /usr/openwin/include/xview/pkg.h
undo_expansion.o: /usr/openwin/include/xview/attr.h
undo_expansion.o: /usr/openwin/include/xview/base.h /usr/include/string.h
undo_expansion.o: /usr/include/malloc.h /usr/include/sys/param.h
undo_expansion.o: /usr/include/limits.h
undo_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
undo_expansion.o: /usr/include/linux/limits.h /usr/include/linux/param.h
undo_expansion.o: /usr/include/asm/param.h
undo_expansion.o: /usr/openwin/include/xview/notify.h /usr/include/sys/wait.h
undo_expansion.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
undo_expansion.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
undo_expansion.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
undo_expansion.o: /usr/include/sys/select.h /usr/include/bits/select.h
undo_expansion.o: /usr/include/sys/ucontext.h /usr/include/bits/sigcontext.h
undo_expansion.o: /usr/include/asm/sigcontext.h
undo_expansion.o: /usr/openwin/include/xview/xv_error.h
undo_expansion.o: /usr/openwin/include/xview/sun.h
undo_expansion.o: /usr/openwin/include/xview/server.h
undo_expansion.o: /usr/openwin/include/xview/screen.h
undo_expansion.o: /usr/openwin/include/xview/pixwin.h
undo_expansion.o: /usr/openwin/include/xview/rect.h
undo_expansion.o: /usr/openwin/include/xview/rectlist.h
undo_expansion.o: /usr/openwin/include/xview/win_input.h
undo_expansion.o: /usr/openwin/include/xview/win_event.h
undo_expansion.o: /usr/openwin/include/xview/xv_version.h
undo_expansion.o: /usr/openwin/include/xview/icon.h
undo_expansion.o: /usr/openwin/include/xview/window.h
undo_expansion.o: /usr/openwin/include/xview/drawable.h
undo_expansion.o: /usr/openwin/include/xview/attrol.h
undo_expansion.o: /usr/openwin/include/xview/svrimage.h
undo_expansion.o: /usr/openwin/include/xview/frame.h
undo_expansion.o: /usr/openwin/include/xview/openmenu.h
undo_expansion.o: /usr/openwin/include/xview/canvas.h
undo_expansion.o: /usr/openwin/include/xview/openwin.h
undo_expansion.o: /usr/openwin/include/xview/panel.h
undo_expansion.o: /usr/openwin/include/xview/font.h
undo_expansion.o: /usr/openwin/include/xview/xv_xrect.h
undo_expansion.o: /local/include/simpltsy.h /usr/include/math.h
undo_expansion.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
undo_expansion.o: /usr/include/bits/mathcalls.h /usr/include/values.h
undo_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
unsave_expansion.o: /local/include/simplot.h /usr/include/X11/Xlib.h
unsave_expansion.o: /usr/include/sys/types.h /usr/include/features.h
unsave_expansion.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
unsave_expansion.o: /usr/include/bits/types.h
unsave_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
unsave_expansion.o: /usr/include/time.h /usr/include/X11/X.h
unsave_expansion.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
unsave_expansion.o: /usr/openwin/include/xview/xview.h
unsave_expansion.o: /usr/openwin/include/xview/xview_xvin.h
unsave_expansion.o: /usr/include/signal.h /usr/include/bits/sigset.h
unsave_expansion.o: /usr/include/bits/signum.h
unsave_expansion.o: /usr/openwin/include/pixrect/pixrect.h
unsave_expansion.o: /usr/openwin/include/pixrect/pr_planegroups.h
unsave_expansion.o: /usr/openwin/include/pixrect/pr_util.h
unsave_expansion.o: /usr/openwin/include/pixrect/memvar.h
unsave_expansion.o: /usr/openwin/include/pixrect/pixfont.h
unsave_expansion.o: /usr/openwin/include/pixrect/traprop.h
unsave_expansion.o: /usr/openwin/include/pixrect/pr_line.h
unsave_expansion.o: /usr/include/stdlib.h
unsave_expansion.o: /usr/openwin/include/xview/xv_c_types.h
unsave_expansion.o: /usr/openwin/include/xview/generic.h
unsave_expansion.o: /usr/openwin/include/xview/pkg_public.h
unsave_expansion.o: /usr/openwin/include/xview/pkg.h
unsave_expansion.o: /usr/openwin/include/xview/attr.h
unsave_expansion.o: /usr/openwin/include/xview/base.h /usr/include/string.h
unsave_expansion.o: /usr/include/malloc.h /usr/include/sys/param.h
unsave_expansion.o: /usr/include/limits.h
unsave_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
unsave_expansion.o: /usr/include/linux/limits.h /usr/include/linux/param.h
unsave_expansion.o: /usr/include/asm/param.h
unsave_expansion.o: /usr/openwin/include/xview/notify.h /usr/include/stdio.h
unsave_expansion.o: /usr/include/libio.h /usr/include/_G_config.h
unsave_expansion.o: /usr/include/wchar.h /usr/include/bits/wchar.h
unsave_expansion.o: /usr/include/gconv.h
unsave_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
unsave_expansion.o: /usr/include/bits/stdio_lim.h /usr/include/sys/wait.h
unsave_expansion.o: /usr/include/sys/resource.h /usr/include/bits/resource.h
unsave_expansion.o: /usr/include/bits/time.h /usr/include/bits/waitflags.h
unsave_expansion.o: /usr/include/bits/waitstatus.h /usr/include/sys/time.h
unsave_expansion.o: /usr/include/sys/select.h /usr/include/bits/select.h
unsave_expansion.o: /usr/include/sys/ucontext.h
unsave_expansion.o: /usr/include/bits/sigcontext.h
unsave_expansion.o: /usr/include/asm/sigcontext.h
unsave_expansion.o: /usr/openwin/include/xview/xv_error.h
unsave_expansion.o: /usr/openwin/include/xview/sun.h
unsave_expansion.o: /usr/openwin/include/xview/server.h
unsave_expansion.o: /usr/openwin/include/xview/screen.h
unsave_expansion.o: /usr/openwin/include/xview/pixwin.h
unsave_expansion.o: /usr/openwin/include/xview/rect.h
unsave_expansion.o: /usr/openwin/include/xview/rectlist.h
unsave_expansion.o: /usr/openwin/include/xview/win_input.h
unsave_expansion.o: /usr/openwin/include/xview/win_event.h
unsave_expansion.o: /usr/openwin/include/xview/xv_version.h
unsave_expansion.o: /usr/openwin/include/xview/icon.h
unsave_expansion.o: /usr/openwin/include/xview/window.h
unsave_expansion.o: /usr/openwin/include/xview/drawable.h
unsave_expansion.o: /usr/openwin/include/xview/attrol.h
unsave_expansion.o: /usr/openwin/include/xview/svrimage.h
unsave_expansion.o: /usr/openwin/include/xview/frame.h
unsave_expansion.o: /usr/openwin/include/xview/openmenu.h
unsave_expansion.o: /usr/openwin/include/xview/canvas.h
unsave_expansion.o: /usr/openwin/include/xview/openwin.h
unsave_expansion.o: /usr/openwin/include/xview/panel.h
unsave_expansion.o: /usr/openwin/include/xview/font.h
unsave_expansion.o: /usr/openwin/include/xview/xv_xrect.h
unsave_expansion.o: /local/include/simpltsy.h /usr/include/math.h
unsave_expansion.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
unsave_expansion.o: /usr/include/bits/mathcalls.h /usr/include/values.h
unsave_expansion.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
update_region.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
update_region.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
update_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
update_region.o: /usr/include/bits/types.h /usr/include/libio.h
update_region.o: /usr/include/_G_config.h /usr/include/wchar.h
update_region.o: /usr/include/bits/wchar.h /usr/include/gconv.h
update_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
update_region.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
update_region.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h
update_region.o: /usr/include/time.h /usr/include/X11/X.h
update_region.o: /usr/include/X11/Xfuncproto.h /usr/include/X11/Xosdefs.h
update_region.o: /usr/openwin/include/xview/xview.h
update_region.o: /usr/openwin/include/xview/xview_xvin.h
update_region.o: /usr/include/signal.h /usr/include/bits/sigset.h
update_region.o: /usr/include/bits/signum.h
update_region.o: /usr/openwin/include/pixrect/pixrect.h
update_region.o: /usr/openwin/include/pixrect/pr_planegroups.h
update_region.o: /usr/openwin/include/pixrect/pr_util.h
update_region.o: /usr/openwin/include/pixrect/memvar.h
update_region.o: /usr/openwin/include/pixrect/pixfont.h
update_region.o: /usr/openwin/include/pixrect/traprop.h
update_region.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
update_region.o: /usr/openwin/include/xview/xv_c_types.h
update_region.o: /usr/openwin/include/xview/generic.h
update_region.o: /usr/openwin/include/xview/pkg_public.h
update_region.o: /usr/openwin/include/xview/pkg.h
update_region.o: /usr/openwin/include/xview/attr.h
update_region.o: /usr/openwin/include/xview/base.h /usr/include/string.h
update_region.o: /usr/include/malloc.h /usr/include/sys/param.h
update_region.o: /usr/include/limits.h
update_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
update_region.o: /usr/include/linux/limits.h /usr/include/linux/param.h
update_region.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
update_region.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
update_region.o: /usr/include/bits/resource.h /usr/include/bits/time.h
update_region.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
update_region.o: /usr/include/sys/time.h /usr/include/sys/select.h
update_region.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
update_region.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
update_region.o: /usr/openwin/include/xview/xv_error.h
update_region.o: /usr/openwin/include/xview/sun.h
update_region.o: /usr/openwin/include/xview/server.h
update_region.o: /usr/openwin/include/xview/screen.h
update_region.o: /usr/openwin/include/xview/pixwin.h
update_region.o: /usr/openwin/include/xview/rect.h
update_region.o: /usr/openwin/include/xview/rectlist.h
update_region.o: /usr/openwin/include/xview/win_input.h
update_region.o: /usr/openwin/include/xview/win_event.h
update_region.o: /usr/openwin/include/xview/xv_version.h
update_region.o: /usr/openwin/include/xview/icon.h
update_region.o: /usr/openwin/include/xview/window.h
update_region.o: /usr/openwin/include/xview/drawable.h
update_region.o: /usr/openwin/include/xview/attrol.h
update_region.o: /usr/openwin/include/xview/svrimage.h
update_region.o: /usr/openwin/include/xview/frame.h
update_region.o: /usr/openwin/include/xview/openmenu.h
update_region.o: /usr/openwin/include/xview/canvas.h
update_region.o: /usr/openwin/include/xview/openwin.h
update_region.o: /usr/openwin/include/xview/panel.h
update_region.o: /usr/openwin/include/xview/font.h
update_region.o: /usr/openwin/include/xview/xv_xrect.h
update_region.o: /local/include/simpltsy.h /usr/include/math.h
update_region.o: /usr/include/bits/huge_val.h /usr/include/bits/mathdef.h
update_region.o: /usr/include/bits/mathcalls.h /usr/include/values.h
update_region.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
usage.o: /usr/include/stdio.h /usr/include/features.h
usage.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
usage.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
usage.o: /usr/include/bits/types.h /usr/include/libio.h
usage.o: /usr/include/_G_config.h /usr/include/wchar.h
usage.o: /usr/include/bits/wchar.h /usr/include/gconv.h
usage.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
usage.o: /usr/include/bits/stdio_lim.h
xtoa.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
xtoa.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
xtoa.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
xtoa.o: /usr/include/bits/types.h /usr/include/libio.h
xtoa.o: /usr/include/_G_config.h /usr/include/wchar.h
xtoa.o: /usr/include/bits/wchar.h /usr/include/gconv.h
xtoa.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
xtoa.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
xtoa.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
xtoa.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
xtoa.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
xtoa.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
xtoa.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
xtoa.o: /usr/openwin/include/pixrect/pixrect.h
xtoa.o: /usr/openwin/include/pixrect/pr_planegroups.h
xtoa.o: /usr/openwin/include/pixrect/pr_util.h
xtoa.o: /usr/openwin/include/pixrect/memvar.h
xtoa.o: /usr/openwin/include/pixrect/pixfont.h
xtoa.o: /usr/openwin/include/pixrect/traprop.h
xtoa.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
xtoa.o: /usr/openwin/include/xview/xv_c_types.h
xtoa.o: /usr/openwin/include/xview/generic.h
xtoa.o: /usr/openwin/include/xview/pkg_public.h
xtoa.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
xtoa.o: /usr/openwin/include/xview/base.h /usr/include/string.h
xtoa.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
xtoa.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
xtoa.o: /usr/include/linux/limits.h /usr/include/linux/param.h
xtoa.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
xtoa.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
xtoa.o: /usr/include/bits/resource.h /usr/include/bits/time.h
xtoa.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
xtoa.o: /usr/include/sys/time.h /usr/include/sys/select.h
xtoa.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
xtoa.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
xtoa.o: /usr/openwin/include/xview/xv_error.h
xtoa.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
xtoa.o: /usr/openwin/include/xview/screen.h
xtoa.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
xtoa.o: /usr/openwin/include/xview/rectlist.h
xtoa.o: /usr/openwin/include/xview/win_input.h
xtoa.o: /usr/openwin/include/xview/win_event.h
xtoa.o: /usr/openwin/include/xview/xv_version.h
xtoa.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
xtoa.o: /usr/openwin/include/xview/drawable.h
xtoa.o: /usr/openwin/include/xview/attrol.h
xtoa.o: /usr/openwin/include/xview/svrimage.h
xtoa.o: /usr/openwin/include/xview/frame.h
xtoa.o: /usr/openwin/include/xview/openmenu.h
xtoa.o: /usr/openwin/include/xview/canvas.h
xtoa.o: /usr/openwin/include/xview/openwin.h
xtoa.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
xtoa.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
xtoa.o: /usr/include/math.h /usr/include/bits/huge_val.h
xtoa.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
xtoa.o: /usr/include/values.h
xtoa.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
xtoi.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
xtoi.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
xtoi.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
xtoi.o: /usr/include/bits/types.h /usr/include/libio.h
xtoi.o: /usr/include/_G_config.h /usr/include/wchar.h
xtoi.o: /usr/include/bits/wchar.h /usr/include/gconv.h
xtoi.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
xtoi.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
xtoi.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
xtoi.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
xtoi.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
xtoi.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
xtoi.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
xtoi.o: /usr/openwin/include/pixrect/pixrect.h
xtoi.o: /usr/openwin/include/pixrect/pr_planegroups.h
xtoi.o: /usr/openwin/include/pixrect/pr_util.h
xtoi.o: /usr/openwin/include/pixrect/memvar.h
xtoi.o: /usr/openwin/include/pixrect/pixfont.h
xtoi.o: /usr/openwin/include/pixrect/traprop.h
xtoi.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
xtoi.o: /usr/openwin/include/xview/xv_c_types.h
xtoi.o: /usr/openwin/include/xview/generic.h
xtoi.o: /usr/openwin/include/xview/pkg_public.h
xtoi.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
xtoi.o: /usr/openwin/include/xview/base.h /usr/include/string.h
xtoi.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
xtoi.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
xtoi.o: /usr/include/linux/limits.h /usr/include/linux/param.h
xtoi.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
xtoi.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
xtoi.o: /usr/include/bits/resource.h /usr/include/bits/time.h
xtoi.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
xtoi.o: /usr/include/sys/time.h /usr/include/sys/select.h
xtoi.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
xtoi.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
xtoi.o: /usr/openwin/include/xview/xv_error.h
xtoi.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
xtoi.o: /usr/openwin/include/xview/screen.h
xtoi.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
xtoi.o: /usr/openwin/include/xview/rectlist.h
xtoi.o: /usr/openwin/include/xview/win_input.h
xtoi.o: /usr/openwin/include/xview/win_event.h
xtoi.o: /usr/openwin/include/xview/xv_version.h
xtoi.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
xtoi.o: /usr/openwin/include/xview/drawable.h
xtoi.o: /usr/openwin/include/xview/attrol.h
xtoi.o: /usr/openwin/include/xview/svrimage.h
xtoi.o: /usr/openwin/include/xview/frame.h
xtoi.o: /usr/openwin/include/xview/openmenu.h
xtoi.o: /usr/openwin/include/xview/canvas.h
xtoi.o: /usr/openwin/include/xview/openwin.h
xtoi.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
xtoi.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
xtoi.o: /usr/include/math.h /usr/include/bits/huge_val.h
xtoi.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
xtoi.o: /usr/include/values.h
xtoi.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
zoom.o: SimSpec.h /usr/include/stdio.h /usr/include/features.h
zoom.o: /usr/include/sys/cdefs.h /usr/include/gnu/stubs.h
zoom.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stddef.h
zoom.o: /usr/include/bits/types.h /usr/include/libio.h
zoom.o: /usr/include/_G_config.h /usr/include/wchar.h
zoom.o: /usr/include/bits/wchar.h /usr/include/gconv.h
zoom.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/stdarg.h
zoom.o: /usr/include/bits/stdio_lim.h /local/include/simplot.h
zoom.o: /usr/include/X11/Xlib.h /usr/include/sys/types.h /usr/include/time.h
zoom.o: /usr/include/X11/X.h /usr/include/X11/Xfuncproto.h
zoom.o: /usr/include/X11/Xosdefs.h /usr/openwin/include/xview/xview.h
zoom.o: /usr/openwin/include/xview/xview_xvin.h /usr/include/signal.h
zoom.o: /usr/include/bits/sigset.h /usr/include/bits/signum.h
zoom.o: /usr/openwin/include/pixrect/pixrect.h
zoom.o: /usr/openwin/include/pixrect/pr_planegroups.h
zoom.o: /usr/openwin/include/pixrect/pr_util.h
zoom.o: /usr/openwin/include/pixrect/memvar.h
zoom.o: /usr/openwin/include/pixrect/pixfont.h
zoom.o: /usr/openwin/include/pixrect/traprop.h
zoom.o: /usr/openwin/include/pixrect/pr_line.h /usr/include/stdlib.h
zoom.o: /usr/openwin/include/xview/xv_c_types.h
zoom.o: /usr/openwin/include/xview/generic.h
zoom.o: /usr/openwin/include/xview/pkg_public.h
zoom.o: /usr/openwin/include/xview/pkg.h /usr/openwin/include/xview/attr.h
zoom.o: /usr/openwin/include/xview/base.h /usr/include/string.h
zoom.o: /usr/include/malloc.h /usr/include/sys/param.h /usr/include/limits.h
zoom.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/limits.h
zoom.o: /usr/include/linux/limits.h /usr/include/linux/param.h
zoom.o: /usr/include/asm/param.h /usr/openwin/include/xview/notify.h
zoom.o: /usr/include/sys/wait.h /usr/include/sys/resource.h
zoom.o: /usr/include/bits/resource.h /usr/include/bits/time.h
zoom.o: /usr/include/bits/waitflags.h /usr/include/bits/waitstatus.h
zoom.o: /usr/include/sys/time.h /usr/include/sys/select.h
zoom.o: /usr/include/bits/select.h /usr/include/sys/ucontext.h
zoom.o: /usr/include/bits/sigcontext.h /usr/include/asm/sigcontext.h
zoom.o: /usr/openwin/include/xview/xv_error.h
zoom.o: /usr/openwin/include/xview/sun.h /usr/openwin/include/xview/server.h
zoom.o: /usr/openwin/include/xview/screen.h
zoom.o: /usr/openwin/include/xview/pixwin.h /usr/openwin/include/xview/rect.h
zoom.o: /usr/openwin/include/xview/rectlist.h
zoom.o: /usr/openwin/include/xview/win_input.h
zoom.o: /usr/openwin/include/xview/win_event.h
zoom.o: /usr/openwin/include/xview/xv_version.h
zoom.o: /usr/openwin/include/xview/icon.h /usr/openwin/include/xview/window.h
zoom.o: /usr/openwin/include/xview/drawable.h
zoom.o: /usr/openwin/include/xview/attrol.h
zoom.o: /usr/openwin/include/xview/svrimage.h
zoom.o: /usr/openwin/include/xview/frame.h
zoom.o: /usr/openwin/include/xview/openmenu.h
zoom.o: /usr/openwin/include/xview/canvas.h
zoom.o: /usr/openwin/include/xview/openwin.h
zoom.o: /usr/openwin/include/xview/panel.h /usr/openwin/include/xview/font.h
zoom.o: /usr/openwin/include/xview/xv_xrect.h /local/include/simpltsy.h
zoom.o: /usr/include/math.h /usr/include/bits/huge_val.h
zoom.o: /usr/include/bits/mathdef.h /usr/include/bits/mathcalls.h
zoom.o: /usr/include/values.h
zoom.o: /usr/lib/gcc-lib/i486-suse-linux/2.95.3/include/float.h
