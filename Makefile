# Header and Object Files
_DEPS = tsh.h
_OBJ = tsh.o
_MOBJ = main.o
_TOBJ = test.o

# Binaries
APPBIN = tsh_app
TESTBIN = tsh_test

# Debugging Mode
DEBUG = -DDEBUGMODE

# Directories
IDIR = include
CC = g++
CFLAGS = -std=c++14 -I$(IDIR) -Wall $(DEBUG) -Wextra -g -pthread
ODIR = obj
SDIR = src
LDIR = lib
TDIR = test

# Google Test Local Paths
GTEST_DIR = googletest/1.16.0
GTEST_LIB_PATH = -L$(GTEST_DIR)/lib
GTEST_INCLUDE = -I$(GTEST_DIR)/include

# Libraries
LIBS = -lm
XXLIBS = $(LIBS) -lstdc++ $(GTEST_LIB_PATH) -lgtest_main -lgtest -lpthread

# Dependencies & Object Files
DEPS = $(patsubst %,$(IDIR)/%,$(_DEPS))
OBJ = $(patsubst %,$(ODIR)/%,$(_OBJ))
MOBJ = $(patsubst %,$(ODIR)/%,$(_MOBJ))
TOBJ = $(patsubst %,$(ODIR)/%,$(_TOBJ))

# Compilation Rules
$(ODIR)/%.o: $(SDIR)/%.cpp $(DEPS)
	$(CC) -c -o $@ $< $(CFLAGS)

$(ODIR)/%.o: $(TDIR)/%.cpp $(DEPS)
	$(CC) -c -o $@ $< $(CFLAGS) $(GTEST_INCLUDE)

# Build Targets
all: $(APPBIN) $(TESTBIN) submission

$(APPBIN): $(OBJ) $(MOBJ)
	$(CC) -o $@ $^ $(CFLAGS) $(LIBS)

$(TESTBIN): $(TOBJ) $(OBJ)
	$(CC) -o $@ $^ $(CFLAGS) $(GTEST_INCLUDE) $(XXLIBS)

# Create Submission Zip
submission:
	find . -name "*~" -exec rm -rf {} \;
	zip -r submission src lib include

# Cleanup
.PHONY: clean
clean:
	rm -f $(ODIR)/*.o *~ core $(INCDIR)/*~
	rm -f $(APPBIN) $(TESTBIN)
	rm -f submission.zip
