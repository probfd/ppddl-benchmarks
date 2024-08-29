HEADERS = solver.h open_list.h search_space.h state.h globals.h successor_generator.h

SOURCES = $(HEADERS:%.h=%.cc)
OBJECTS = $(SOURCES:%.cc=%.o)
RELEASE_OBJECTS = $(SOURCES:%.cc=%.release.o)

CC = g++
DEPEND = g++ -MM
CCOPT =      -std=c++11 -Wall -W -Wno-sign-compare -pedantic -O3 -Wno-deprecated
RELEASEOPT = -std=c++11 -Wall -W -Wno-sign-compare -pedantic -DNDEBUG -O3 -m32 -Wno-deprecated
LINKOPT =

## debug, don't optimize
CCOPT += -g
LINKOPT += -g

nomystery: $(OBJECTS)
	$(CC) $(LINKOPT) $(OBJECTS:%=%) -o nomystery

release: release-search

release-search: $(RELEASE_OBJECTS)
	$(CC) $(RELEASEOPT) $(RELEASE_OBJECTS:%=%) \
	  -o release-search

$(OBJECTS): %.o: %.cc
	$(CC) $(CCOPT) -c $< -o $@

$(RELEASE_OBJECTS): %.release.o: %.cc
	$(CC) $(RELEASEOPT) -c $< -o $@

clean:
	rm -f $(OBJECTS:%=%) $(RELEASE_OBJECTS:%=%) *~ *.pyc
	rm -f Makefile.depend
	rm -f sas_plan
	rm -f nomystery

Makefile.depend: $(SOURCES) $(HEADERS)
	$(DEPEND) $(SOURCES) > Makefile.depend

ifneq ($(MAKECMDGOALS),clean)
-include Makefile.depend
endif

.PHONY: release clean
