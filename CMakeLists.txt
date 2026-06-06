# net-utils - Miscellaneous Networking Utilities.
cmake_minimum_required(VERSION 3.16)

if(NOT DEFINED XEMACS_PKG_INSTALL_PREFIX)
  project(xemacs-pkg-net-utils VERSION 1.61 LANGUAGES NONE)
  list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../../cmake")
  find_package(XEmacs REQUIRED)
  include(XEmacsPackage)
  set(XEMACS_PKG_INSTALL_PREFIX "share/xemacs/xemacs-packages")
  set(XEMACS_PKG_SOURCE_DIR_net-utils "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
endif()

# ELCS uses $(wildcard *.el) minus DONTCOMPILE in original Makefile
file(GLOB _el_files "${CMAKE_CURRENT_SOURCE_DIR}/*.el")
list(FILTER _el_files EXCLUDE REGEX "(auto-autoloads|custom-load|custom-defines|_pkg)\\.el$")
set(_elcs "")
foreach(_f ${_el_files})
  get_filename_component(_name "${_f}" NAME)
  string(REGEX REPLACE "\\.el$" ".elc" _elc "${_name}")
  list(APPEND _elcs "${_elc}")
endforeach()

xemacs_add_package(
  NAME net-utils
  VERSION 1.61
  PKG_TYPE single-file
  CATEGORY standard
  REQUIRES mail-lib gnus bbdb xemacs-base efs
  MAINTAINER "Steve Youngs <steve@youngs.au.com>"

  ELCS ${_elcs}
)
