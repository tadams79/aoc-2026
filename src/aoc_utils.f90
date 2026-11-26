!> Shared helpers for Advent of Code 2026 — the elves' toolbox.
module aoc_utils
  use, intrinsic :: iso_fortran_env, only: int64, real64, iostat_end, iostat_eor
  implicit none
  private

  public :: int64, real64
  public :: string_t, read_lines, input_path, to_int

  !> A variable-length string, so we can hold an array of ragged lines.
  type :: string_t
    character(len=:), allocatable :: s
  end type string_t

contains

  !> Build the input path for a given day, e.g. inputs/day01.txt.
  !> Pass a non-empty suffix (e.g. "example") to get inputs/day01_example.txt.
  function input_path(day, suffix) result(path)
    integer, intent(in) :: day
    character(len=*), intent(in), optional :: suffix
    character(len=:), allocatable :: path
    character(len=2) :: dd

    write (dd, '(i2.2)') day
    path = 'inputs/day' // dd
    if (present(suffix)) then
      if (len_trim(suffix) > 0) path = path // '_' // trim(suffix)
    end if
    path = path // '.txt'
  end function input_path

  !> Read every line of a file into an array of strings.
  subroutine read_lines(path, lines)
    character(len=*), intent(in) :: path
    type(string_t), allocatable, intent(out) :: lines(:)
    type(string_t), allocatable :: tmp(:)
    character(len=4096) :: buf
    character(len=:), allocatable :: line
    integer :: unit, ios, nread, n

    open (newunit=unit, file=path, status='old', action='read', iostat=ios)
    if (ios /= 0) error stop 'Could not open ' // path // ' - did the elves misplace it?'

    allocate (lines(64))
    n = 0
    do
      line = ''
      do
        read (unit, '(a)', advance='no', size=nread, iostat=ios) buf
        line = line // buf(:nread)
        if (ios /= 0) exit
      end do
      if (ios == iostat_end) exit
      if (ios /= iostat_eor .and. ios /= 0) error stop 'Error reading ' // path
      n = n + 1
      if (n > size(lines)) then
        allocate (tmp(2 * size(lines)))
        tmp(:size(lines)) = lines
        call move_alloc(tmp, lines)
      end if
      lines(n)%s = line
    end do
    close (unit)
    lines = lines(:n)
  end subroutine read_lines

  !> Convert a string to a 64-bit integer.
  elemental function to_int(str) result(val)
    character(len=*), intent(in) :: str
    integer(int64) :: val
    read (str, *) val
  end function to_int

end module aoc_utils
