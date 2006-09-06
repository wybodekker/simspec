# $Id$
PROG		= SimSpec
LIBDIR		= -L. -L/usr/local/lib -L/usr/X11R6/lib -L/usr/lib -L/usr/openwin/lib
LIBS            = -l$(PROG) -lsimplot -lxview -lolgx -lX11 -lm
INCLUDE		= -I$(HOME)/include -I/usr/openwin/include -I/local/include 
DBXFLAGS	= -g
CFLAGS  	= -g -Wall $(DBXFLAGS) -Dlinux $(INCLUDE)
CPPFLAGS   	= -g -Dlinux -Wall $(DBXFLAGS) $(INCLUDE)
LDFLAGS		= $(LIBDIR) $(LIBS)
BIN             = $(HOME)/bin/chemie/$(PROG)

include Objects

$(PROG): lib$(PROG).a $(PROG).o plevent.o;	cc -o $@ $(PROG).o plevent.o $(LDFLAGS)
lib$(PROG).a: $(OBJ)
	ar rv lib$(PROG).a $?
	ranlib lib$(PROG).a

jcamp:		jcamp.o; 	$(CC) -o $@ jcamp.o $(LDFLAGS)
t:		t.o; 		$(CC) -o $@ t.o $(LDFLAGS)
clean:		;		rm -f *.o *~ *.bak core libSimSpec.a SimSpec
install:	SimSpec;	strip $(PROG); mv -f $(PROG) $(BIN)
depend:
	makedepend -m $(INCLUDE)  *.c 2>&1 #| grep -v simplot.h
# DO NOT DELETE
