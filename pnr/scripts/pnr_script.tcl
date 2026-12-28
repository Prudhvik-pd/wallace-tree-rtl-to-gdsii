# Wallace Tree Multiplier - SCL 180 nm - CIO150
# Start a fresh Innovus Common UI session in scripts/ and source this file.
# Keep the existing mmmc.tcl and 7.7 ns SDC. Run 5 is a layout trial.

# 1. Design and paths
set DESIGN chip_top_pad_frame
set PDK_PATH /home/administrator/vlsi/cadence/scl/SCLPDK/scl_pdk
set NETLIST_PATH ../io/syn_io
set REPORTS_PATH ../pnr_cio150_run5/reports
set DB_PATH ../pnr_cio150_run5/database
set RESULTS_PATH ../pnr_cio150_run5/results

file mkdir $REPORTS_PATH
file mkdir $DB_PATH
file mkdir $RESULTS_PATH

set TECH_LEF $PDK_PATH/stdlib/fs120/tech_data/lef/tsl180l4.lef
set CELL_LEF $PDK_PATH/stdlib/fs120/lef/tsl18fs120_scl.lef
set IO_LEF $PDK_PATH/iolib/cio150/cds/lef/tsl18cio150_4lm.lef
set MAP_FILE $PDK_PATH/stdlib/fs120/tech_data/lef/gds2_fe_4l.map

# 2. Read the design
read_mmmc mmmc.tcl
read_physical -lef [list $TECH_LEF $CELL_LEF $IO_LEF]
read_netlist $NETLIST_PATH/$DESIGN.v

set_db init_power_nets {VDD VDDO}
set_db init_ground_nets {VSS VSSO}

init_design
set_db design_process_node 180
check_design -type timing
check_design -type hierarchical
report_qor -format text -out_file $REPORTS_PATH/init_qor.rpt
redirect $REPORTS_PATH/init_timing.rpt {report_timing}

# 3. Floorplan in microns
# Core sizing estimate = 27482 x 1.25 = 34352.5 square microns.
# 297 sites x 37 rows gives 34461.504 square microns.
# Prior placed and final cell areas imply 56.23% and 61.34% density.
# Margin = 250 pad depth + 10 for rings and offset + 10.48 spare.
create_floorplan -site CoreSite \
    -core_size {166.32 207.20 270.48 270.48 270.48 270.48} \
    -core_margins_by die

write_db $DB_PATH/floorplan.db
write_def $RESULTS_PATH/pre_io.def
redirect $REPORTS_PATH/floorplan_area.rpt {report_area}

# The manual pad positions require this exact die size.
set die [concat {*}[get_db [get_db current_design] .bbox]]
puts "Die boundary = $die"
if {[llength $die] != 4 || [lindex $die 0] != 0 || [lindex $die 1] != 0 ||
    [lindex $die 2] != 707.28 || [lindex $die 3] != 748.16} {
    error "Check DIEAREA in pre_io.def before placing the pads."
}

# 4. I/O pad placement
source io_pad_placement.tcl
check_place
write_def $RESULTS_PATH/io_floorplan.def
write_db $DB_PATH/io_floorplan.db

# Uncomment the line below to pause at the pad ring.
# return

# 5. Power planning
connect_global_net VDD  -type pgpin -pin_base_name VDD  -all
connect_global_net VSS  -type pgpin -pin_base_name VSS  -all
connect_global_net VDDO -type pgpin -pin_base_name VDDO -all
connect_global_net VSSO -type pgpin -pin_base_name VSSO -all
connect_global_net VDD -type tiehi -all
connect_global_net VSS -type tielo -all

# Follow the preferred directions in tsl180l4.lef.
# Starting widths for trial routing. Check IR drop and EM before signoff.
add_rings -nets {VDD VSS} -type core_rings -follow core \
    -layer {top M3 bottom M3 left TOP_M right TOP_M} \
    -width {top 3 bottom 3 left 3 right 3} \
    -spacing {top 2 bottom 2 left 2 right 2} \
    -offset {top 2 bottom 2 left 2 right 2}

route_special -connect {corePin padPin} -nets {VDD VSS}
write_db $DB_PATH/power_plan.db
write_def $RESULTS_PATH/power_plan.def

# Inspect the pad and core supplies separately from timing.
# This core route does not implement VDDO/VSSO ring continuity.
check_connectivity -type special -nets {VDD VSS VDDO VSSO} \
    -out_file $REPORTS_PATH/pg_before_place.rpt
# Review the initial power geometry and supply checks before continuing.
check_drc -out_file $REPORTS_PATH/drc_before_place.rpt
# Uncomment the next line to stop at this checkpoint.
# return

# 6. Placement
place_design
redirect $REPORTS_PATH/place_density.rpt {check_place}
opt_design -pre_cts
check_place
report_qor -format text -out_file $REPORTS_PATH/preCTS_qor.rpt
write_db $DB_PATH/placement.db

# 7. Clock tree synthesis
# Keep the SDC source reference unchanged during this trial.
set_db cts_update_clock_latency false
ccopt_design
opt_design -post_cts
opt_design -post_cts -hold
redirect $REPORTS_PATH/cts_density.rpt {check_place}
write_db $DB_PATH/cts.db
time_design -post_cts -report_dir $REPORTS_PATH/postCTS_setup
time_design -post_cts -hold -report_dir $REPORTS_PATH/postCTS_hold
report_qor -format text -out_file $REPORTS_PATH/postCTS_qor.rpt

# 8. Routing
route_design
write_db $DB_PATH/routing.db

set_db timing_analysis_type ocv
opt_design -post_route
opt_design -post_route -hold
write_db $DB_PATH/postRoute.db

# 9. Timing and physical checks
time_design -post_route -report_dir $REPORTS_PATH/postRoute_setup
time_design -post_route -hold -report_dir $REPORTS_PATH/postRoute_hold

report_qor -format text -out_file $REPORTS_PATH/final_qor.rpt
set_db timing_analysis_check_type setup
redirect $REPORTS_PATH/final_setup.rpt {
    report_timing -check_type setup -path_type full_clock -max_paths 10
}
set_db timing_analysis_check_type hold
redirect $REPORTS_PATH/final_hold.rpt {
    report_timing -check_type hold -path_type full_clock -max_paths 10
}
set_db timing_analysis_check_type setup
redirect $REPORTS_PATH/final_area.rpt {report_area}
redirect $REPORTS_PATH/final_power.rpt {report_power}

redirect $REPORTS_PATH/final_density.rpt {check_place}

# Read the actual placement density printed by Innovus 20.14.
# Trial warning threshold, independent of the floorplan area multiplier.
set target 70.0
set fp [open $REPORTS_PATH/final_density.rpt r]
set summary [read $fp]
close $fp
if {[regexp {Placement Density:\s*([0-9.]+)%} $summary match density]} {
    puts "Final placement density = $density%"
    if {$density > $target} {
        puts "WARNING - Final density exceeds the $target% planning target."
    }
} else {
    puts "Check final density manually with check_place."
}

check_connectivity -type special -nets {VDD VSS VDDO VSSO} \
    -out_file $REPORTS_PATH/pg_connectivity.rpt
check_connectivity -type all -out_file $REPORTS_PATH/connectivity.rpt
check_drc -out_file $REPORTS_PATH/drc.rpt

# 10. Trial outputs only. Verify supply connectivity, extraction, DRC and LVS.
write_db $DB_PATH/final.db
write_def $RESULTS_PATH/wallace_tree.def
write_netlist $RESULTS_PATH/wallace_tree_pnr.v
write_stream -map_file $MAP_FILE -lib_name $DESIGN \
    $RESULTS_PATH/wallace_tree_trial.gds

puts "Run 5 trial finished. Review final_density, final_setup, final_hold, pg_connectivity, connectivity and drc reports."
