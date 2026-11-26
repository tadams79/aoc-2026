# 🎄 Advent of Code 2026 — Fortran 2023 build sleigh
#
#   make new DAY=1        scaffold days/day01.f90 from the template
#   make run DAY=1        build and run against inputs/day01.txt
#   make example DAY=1    build and run against inputs/day01_example.txt
#   make all              build every day that exists
#   make clean            sweep the chimney

ifeq ($(origin FC),default)
  FC := gfortran
endif
FFLAGS  ?= -std=f2023 -O2 -Wall -Wextra -pedantic -fimplicit-none -fcheck=bounds
BUILD   := build


DD      := $(shell printf '%02d' $(DAY) 2>/dev/null)
UTILS_O := $(BUILD)/aoc_utils.o
DAYS    := $(patsubst days/%.f90,$(BUILD)/%,$(wildcard days/day*.f90))

.PHONY: all new run example clean

all: $(DAYS)

$(BUILD):
	@mkdir -p $(BUILD)

$(UTILS_O): src/aoc_utils.f90 | $(BUILD)
	$(FC) $(FFLAGS) -J$(BUILD) -c $< -o $@

$(BUILD)/day%: days/day%.f90 $(UTILS_O)
	$(FC) $(FFLAGS) -I$(BUILD) $< $(UTILS_O) -o $@

new:
	@test -n "$(DAY)" || (echo "Usage: make new DAY=n" && exit 1)
	@test ! -f days/day$(DD).f90 || (echo "days/day$(DD).f90 already exists" && exit 1)
	@sed -e 's/XX/$(DD)/g' -e 's/NN/$(DAY)/g' templates/dayXX.f90 > days/day$(DD).f90
	@echo "🎁 Created days/day$(DD).f90 — put your input in inputs/day$(DD).txt"

run: $(BUILD)/day$(DD)
	@./$(BUILD)/day$(DD)

example: $(BUILD)/day$(DD)
	@./$(BUILD)/day$(DD) example

clean:
	rm -rf $(BUILD)
