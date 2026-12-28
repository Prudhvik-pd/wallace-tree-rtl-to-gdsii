##############################################################################
# Wallace Tree Multiplier
# SCL 180nm - CIO150
# MMMC Configuration
###############################################################################

set PDK_PATH /home/administrator/vlsi/cadence/scl/SCLPDK/scl_pdk

set STD_LIB $PDK_PATH/stdlib/fs120/liberty

set IO_LIB $PDK_PATH/iolib/cio150/synopsys/2002.05/models

#------------------------------------------------------------------------------
# 1. Timing libraries
#------------------------------------------------------------------------------

set STD_SS $STD_LIB/lib_flow_ss/tsl18fs120_scl_ss.lib
set STD_FF $STD_LIB/lib_flow_ff/tsl18fs120_scl_ff.lib

set IO_MAX $IO_LIB/tsl18cio150_max.lib
set IO_MIN $IO_LIB/tsl18cio150_min.lib

set SDC_FILE ../constraints/constraint.sdc

#------------------------------------------------------------------------------
# 2. Verify library and constraint files
#------------------------------------------------------------------------------

foreach f [list $STD_SS $STD_FF $IO_MAX $IO_MIN $SDC_FILE] {

    if {![file readable $f]} {
        error "Missing or unreadable file: $f"
    }
}

#------------------------------------------------------------------------------
# 3. Library sets
#------------------------------------------------------------------------------

create_library_set -name LIB_SS \
    -timing [list $STD_SS $IO_MAX]

create_library_set -name LIB_FF \
    -timing [list $STD_FF $IO_MIN]

#------------------------------------------------------------------------------
# 4. RC corner - initial implementation trial
#------------------------------------------------------------------------------

create_rc_corner -name RC_TYP

#------------------------------------------------------------------------------
# 5. Timing conditions
#------------------------------------------------------------------------------

create_timing_condition \
    -name COND_SS \
    -library_set LIB_SS

create_timing_condition \
    -name COND_FF \
    -library_set LIB_FF

#------------------------------------------------------------------------------
# 6. Delay corners
#------------------------------------------------------------------------------

create_delay_corner \
    -name DELAY_SS \
    -timing_condition COND_SS \
    -rc_corner RC_TYP

create_delay_corner \
    -name DELAY_FF \
    -timing_condition COND_FF \
    -rc_corner RC_TYP

#------------------------------------------------------------------------------
# 7. Functional constraint mode
#------------------------------------------------------------------------------

create_constraint_mode \
    -name FUNC \
    -sdc_files [list $SDC_FILE]

#------------------------------------------------------------------------------
# 8. Analysis views
#------------------------------------------------------------------------------

create_analysis_view \
    -name SETUP_VIEW \
    -constraint_mode FUNC \
    -delay_corner DELAY_SS

create_analysis_view \
    -name HOLD_VIEW \
    -constraint_mode FUNC \
    -delay_corner DELAY_FF

#------------------------------------------------------------------------------
# 9. Activate views
#------------------------------------------------------------------------------

set_analysis_view \
    -setup {SETUP_VIEW} \
    -hold {HOLD_VIEW}
