HEADERS = solver.h rover_generator.h logger.h

SOURCES = $(HEADERS:%.h=%.cc)
OBJECTS = $(SOURCES:%.cc=%.o)
PROFILE_OBJECTS = $(SOURCES:%.cc=%.profile.o)
RELEASE_OBJECTS = $(SOURCES:%.cc=%.release.o)

CC = g++
CCOPT = -g -std=c++11 -Wall -W -Wno-sign-compare -pedantic -O3 -Wno-deprecated
RELEASEOPT = -g -std=c++11 -Wall -W -Wno-sign-compare -pedantic -DNDEBUG -O3 -Wno-deprecated
LINKOPT =

search: $(OBJECTS)
	$(CC) $(LINKOPT) $(OBJECTS:%=%) -o rovers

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
	rm -f sas_plan
	rm -f rovers

.PHONY: release clean
