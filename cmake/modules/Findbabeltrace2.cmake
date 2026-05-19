# - Find babeltrace2
# Sets the following:
#
# BABELTRACE2_INCLUDE_DIR
# BABELTRACE2_LIBRARIES
# BABELTRACE2_VERSION
# BABELTRACE2_FOUND

find_package(PkgConfig QUIET REQUIRED)
pkg_search_module(PC_babeltrace2 babeltrace2)

find_path(BABELTRACE2_INCLUDE_DIR
        NAMES babeltrace2/babeltrace.h
        PATHS ${PC_babeltrace2_INCLUDE_DIRS})

find_library(BABELTRACE2_LIBRARIES
        NAMES libbabeltrace2.so
        PATHS ${PC_babeltrace2_LIBRARY_DIRS})

set(BABELTRACE2_VERSION ${PC_babeltrace2_VERSION})

include(FindPackageHandleStandardArgs)

find_package_handle_standard_args(babeltrace2
        REQUIRED_VARS
        BABELTRACE2_INCLUDE_DIR
        BABELTRACE2_LIBRARIES
        VERSION_VAR BABELTRACE2_VERSION)

mark_as_advanced(
  BABELTRACE2_LIBRARIES
  BABELTRACE2_INCLUDE_DIR
  BABELTRACE2_VERSION)
