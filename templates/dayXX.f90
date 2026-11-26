!> Advent of Code 2026 — Day XX
!> https://adventofcode.com/2026/day/NN
program dayXX
  use aoc_utils
  implicit none

  type(string_t), allocatable :: lines(:)
  character(len=64) :: arg

  arg = ''
  if (command_argument_count() > 0) call get_command_argument(1, arg)
  call read_lines(input_path(NN, trim(arg)), lines)

  print '(a,i0)', 'Part 1: ', part1(lines)
  print '(a,i0)', 'Part 2: ', part2(lines)

contains

  function part1(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer
    answer = size(lines, kind=int64)
  end function part1

  function part2(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer
    answer = 0 * size(lines, kind=int64)
  end function part2

end program dayXX
