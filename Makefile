#Source code
SOURCES = src/main.c
SOURCES += src/utils.c
SOURCES += src/database.c

CC = gcc
DBG = gdb

LIBS = -lX11
LIBS += -lXext
LIBS += -lXcomposite
LIBS += -lXrender
LIBS += -lsqlite3
LIBS += -lXft

TARGET = build/main
INC = -I/usr/include/freetype2

run :
	mkdir -p build && $(CC) $(SOURCES) $(LIBS) $(INC) -o $(TARGET) && ./$(TARGET)

build :
	mkdir -p build && $(CC) $(SOURCES) $(LIBS) $(INC) -o $(TARGET)

debug :
	$(CC) -g -o $(SOURCES) $(INC) && $(DBG) $(TARGET)