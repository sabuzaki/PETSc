program petsc_hello
  use petscsys
  implicit none

  integer :: ierr

  call PetscInitialize(PETSC_NULL_CHARACTER, ierr)
  if (ierr /= 0) stop "PETSc init failed"

  call PetscPrintf(PETSC_COMM_WORLD, "Hello world from PETSc Fortran\n", ierr)

  call PetscFinalize(ierr)
end program petsc_hello
