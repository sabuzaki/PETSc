cmake_minimum_required(VERSION 3.18)
project(petsc_hello LANGUAGES Fortran)

find_package(PkgConfig REQUIRED)
pkg_check_modules(PETSC REQUIRED IMPORTED_TARGET petsc)

add_executable(petsc_hello petsc_hello.f90)
target_link_libraries(petsc_hello PRIVATE PkgConfig::PETSC)
