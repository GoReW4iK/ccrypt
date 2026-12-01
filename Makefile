CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wno-sign-compare

ifeq ($(OS),Windows_NT)
TARGET := Custom.exe
else
TARGET := Custom
endif

SRCS := $(wildcard *.cpp)
OBJS := $(SRCS:.cpp=.o)

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS)
	rm -f $(OBJS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)
