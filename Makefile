CXX ?= g++
CXXFLAGS ?= -std=c++17 -Wall -O2
SRC = $(wildcard Trader/*.cpp)

trader: $(SRC) $(wildcard Trader/*.h)
	$(CXX) $(CXXFLAGS) $(SRC) -o $@

clean:
	rm -f trader

.PHONY: clean
