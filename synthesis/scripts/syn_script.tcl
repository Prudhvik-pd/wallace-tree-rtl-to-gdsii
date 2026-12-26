################################################## 3 stage pipeline   Wallace tree #################################################


##################################wallace tree script#####################3333

####----------------------design and path variables ------------------------
 set DESIGN chip_top_pad_frame


#setting up files path

set RTL_PATH ../rtl


set REPORTS_PATH ../io/reports_syn_io
set OUTPUTS_PATH ../io/syn_io

set SDC_PATH ../constraints
set LOGS_PATH ../io/logs_io
set PDK_LIB /home/administrator/vlsi/cadence/scl/SCLPDK/scl_pdk/stdlib/fs120/liberty/lib_flow_ss

set IO_LIB /home/administrator/vlsi/cadence/scl/SCLPDK/scl_pdk/iolib/cio250/synopsys/2002.05/models/tsl18cio250_max.lib

set_db init_lib_search_path $PDK_LIB

set_db library [list \
    $PDK_LIB/tsl18fs120_scl_ss.lib \
    $IO_LIB \
]
#####--- setting up libraries ---###############


############ -- output directory setups------####################3

file mkdir $REPORTS_PATH
file mkdir $LOGS_PATH

############-- read and elaborate the design ---#######
read_hdl -language v2001 \
../rtl/half_adder.v \
../rtl/full_adder.v \
../rtl/CLA_4bit.v \
../rtl/CLA_16bit.v \
../rtl/partial_products_generator.v \
../rtl/wallace_tree.v \
../rtl/spio.v \
../rtl/piso.v \
../rtl/chip_top.v \
../rtl/controller.v \
../rtl/chip_top_pad_frame.v

elaborate $DESIGN

current_design $DESIGN

#--------------------------------------------------------------------------------------------
#applying timing constraints 
#-------------------------------------------------------------------------------------------
 read_sdc $SDC_PATH/constraint.sdc


#--------------------------------------------------------------------------------------------
#optimization constraints
#-------------------------------------------------------------------------------------------

set_db auto_ungroup none


#-------------------------------------------------------------------------------------------
#pre_synthesis check 
#------------------------------------------------------------------------------------------

check_design > $REPORTS_PATH/check_design_pre.rpt

#-------------------------------------------------------------------------------------------
#path groups 
#----------------------------------------------------------------------------------------
group_path -name f2f -from [all_registers] -to [all_registers]

group_path -name i2f -from [all_inputs] -to [all_registers]

group_path -name f2o -from [all_registers] -to [all_outputs]

group_path -name i2o -from [all_inputs] -to [all_outputs]

#----------------------------------------------------------------------------------------
#generic _synthesis
#---------------------------------------------------------------------------------------

 syn_generic
 

#-----------------------------------------------------------------------------------------
#technology maping 
#--------------------------------------------------------------------------- 
syn_map

#========================================================================================
#timing area and optimization
#-------------------------------------------------------------------------------------------
syn_opt



#--------------------------------------------------------------------------------------------
#write outputs
#-----------------------------------------------------------------------------------------

write_hdl > $OUTPUTS_PATH/${DESIGN}.v

write_sdc > $OUTPUTS_PATH/${DESIGN}.sdc

write_design -base_name $OUTPUTS_PATH/${DESIGN}

write_db $OUTPUTS_PATH/${DESIGN}.db
#-------------------------------------------------------------------------------------------
#pre_synthesis check 
#------------------------------------------------------------------------------------------

check_design > $REPORTS_PATH/check_design_post.rpt


#---------------------------------------------------------------------------------------------
#reports 
#--------------------------------------------------------------------------------------------
report qor >$REPORTS_PATH/qor.rpt

report_area > $REPORTS_PATH/area.rpt

report power >$REPORTS_PATH/power.rpt

# Register ¿ Register
report_timing -group f2f -max_paths 10 \
> $REPORTS_PATH/timing_f2f.rpt

# Input ¿ Register
report_timing -group i2f -max_paths 10 \
> $REPORTS_PATH/timing_i2f.rpt

# Register ¿ Output
report_timing -group f2o -max_paths 10 \
> $REPORTS_PATH/timing_f2o.rpt

