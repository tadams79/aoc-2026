# 🎄 Advent of Code 2026, in Fortran 2023 🎄

```
            *
           /.\
          /..'\          Twas the night before Christmas, and all through the HPC,
          /'.'\           not a compiler was stirring... except gfortran-15.
         /.''.'\
         /.'.'.\              PROGRAM ADVENT
  "'""""/'.''.'.\""'"'"""       IMPLICIT NONE
        ^^^[_]^^^             END PROGRAM ADVENT
```

My solutions to [Advent of Code 2026](https://adventofcode.com/2026). It's the yearly advent calendar of
programming puzzles, and every puzzle here is solved in **modern Fortran, the 2023 standard**
(ISO/IEC 1539-1:2023).

People reach for Python, Rust or Go for this sort of thing. This year I'm writing it in the language
that was already running on IBM mainframes before Rudolph got his first TV special.

---

## 🎅 Why Fortran? Isn't it older than Santa's sleigh?

Close. FORTRAN (*FORmula TRANslation*) shipped from IBM in **1957**, led by John Backus. It was the
first widely used high-level programming language and the first optimising compiler. It is close to
70 years old, and it is still very much at work.

### 🌨️ It still forecasts whether you'll get a white Christmas

Most of the world's major weather and climate models are written largely in Fortran: ECMWF's IFS,
the US NCAR/UCAR community models (CESM, WRF), and the UK Met Office's Unified Model. If you check a
forecast before travelling home for the holidays, a lot of Fortran ran to produce it.

### 🎁 It's hidden inside the presents you already use

When you call `numpy.linalg.solve` or `scipy.optimize`, you often end up in **BLAS and LAPACK**,
linear-algebra libraries that were written in Fortran and are still maintained in it. Much of
data science and machine learning sits on Fortran underneath.

### ⚡ It's built for speed, like a reindeer on Christmas Eve

- **Arrays are first-class.** Whole-array operations, slicing, and intrinsics like `sum`, `count`,
  `maxloc` and `matmul` are built in, and because the language is strict about aliasing, compilers
  can optimise them aggressively.
- **Parallelism is part of the language.** `do concurrent` and coarrays are in the standard itself,
  so you don't need a library to write parallel code.
- **The world's fastest computers still run it.** National labs and supercomputing centres keep
  large Fortran codebases in production for physics, chemistry, astrophysics and engineering.
- **It's back in the charts.** Fortran returned to the TIOBE Index top 10 in 2024, the first time
  in about two decades.

### 🦌 It isn't your grandparents' FORTRAN anymore

Modern Fortran has modules, derived types, object-oriented programming, generic interfaces,
allocatable and deferred-length strings, C interoperability, and an active open-source community
([fortran-lang.org](https://fortran-lang.org), the Fortran Package Manager, and the stdlib project).
The **Fortran 2023** standard adds more, including:

| Feature | What it gives you |
|---|---|
| Conditional expressions `( a > b ? a : b )` | Inline if/else values *(not yet supported in gfortran 15)* |
| `enumeration type` | Proper typed enumerations |
| `typeof` / `classof` | Declare a variable with the same type as another |
| `split` / `tokenize` intrinsics | Built-in string tokenising, useful for AoC parsing |
| `sind`, `cosd`, `tand`, … | Trig functions that take degrees |
| Free-form lines up to 10,000 characters | Long expressions without `&` continuations |

---

## ⭐ Why I'm doing this in Fortran

- **To learn properly.** Advent of Code is a good way to learn a language for real. It gives you
  twelve days of puzzles (the true Twelve Days of Christmas) covering parsing, data structures, grids, graphs and number crunching, which is far more
  than a hello-world tutorial covers.
- **To work against the language a little.** Fortran makes number-crunching easy and string
  parsing awkward. AoC needs a lot of both, so I'll have to understand the language well instead of
  leaning on whatever is most convenient.
- **To give an old language its due.** A lot of computing history and present-day science runs on
  Fortran, and I want to understand why it has lasted so long.
- **To try modern Fortran on its own terms.** I want to write idiomatic Fortran 2023, with
  `implicit none`, modules, allocatables and whole-array operations, instead of FORTRAN 77 with
  newer syntax.
- **Because it's fun.** Solving 2026's puzzles in a language from 1957 seemed like a good
  Christmas project.

---

## 🛠️ Building and running

### Requirements

- **gfortran 15+** (or another compiler that supports `-std=f2023`)
- `make`

### Workflow

```bash
make new DAY=1        # 🎁 scaffold days/day01.f90 from the template
make example DAY=1    # 🧪 run against inputs/day01_example.txt
make run DAY=1        # 🌟 run against inputs/day01.txt
make all              # 🎄 build every day
make clean            # 🧹 sweep the chimney
```

Everything compiles with `-std=f2023 -Wall -Wextra -pedantic -fimplicit-none -fcheck=bounds`, so
the compiler keeps an eye on my code the way Santa keeps an eye on his list.

### Layout

```
.
├── days/            # one program per puzzle: day01.f90, day02.f90, …
├── src/
│   └── aoc_utils.f90  # shared helpers: input reading, string_t, parsing
├── templates/
│   └── dayXX.f90    # starting point for each new day
├── inputs/          # puzzle inputs (git-ignored, see below)
└── Makefile
```

### 🔒 About puzzle inputs

Advent of Code asks that puzzle inputs and puzzle text are **not** shared publicly, so `inputs/`
is git-ignored. To run the solutions yourself, download your own input from the site and save it
as `inputs/dayNN.txt`.

---

## 📅 Progress

| Day | Puzzle | Part 1 | Part 2 | Solution |
|:---:|---|:---:|:---:|---|
| 1  | – | | | |
| 2  | – | | | |
| 3  | – | | | |
| 4  | – | | | |
| 5  | – | | | |
| 6  | – | | | |
| 7  | – | | | |
| 8  | – | | | |
| 9  | – | | | |
| 10 | – | | | |
| 11 | – | | | |
| 12 | – | | | |

⭐ = solved &nbsp;&nbsp; 🎄 = solved and I'm proud of it &nbsp;&nbsp; 🧦 = got coal this time

---

## 🎶 Acknowledgements

- [Eric Wastl](https://was.tl/) for creating Advent of Code and keeping it going every December.
- The [fortran-lang](https://fortran-lang.org) community for keeping Fortran current.
- John Backus and the original IBM FORTRAN team, without whom none of this would compile.

*Merry Christmas, and may all your arrays be in bounds.* 🎅✨

Licensed under the [MIT License](LICENSE).
