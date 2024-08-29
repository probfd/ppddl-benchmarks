
COMPILER = g++
CFLAGS += -g \
		  -std=c++11 \
		  -Wall -W -Wno-sign-compare -Wno-deprecated -pedantic -Werror \
		  -O3 -fomit-frame-pointer
#CFLAGS+=-D NDEBUG
#CFLAGS += -D DONTBFS

tpp:
	$(COMPILER) $(CFLAGS) -o tpp main.cc

clean:
	rm -rf tpp tpp.dSYM
