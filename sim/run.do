# Create the work library inside /sim
vlib work
vmap work work

# Compile the design files from the parent's src folder
vlog ../src/adder.v
vlog ../src/d_register.v
vlog ../src/shift_add_multiplier.v
vlog ../src/subtractor.v
vlog ../src/alu_top.v

# Compile the testbench from the parent's tb folder
vlog ../tb/alu_tb.v

# Run the simulation
vsim work.alu_tb
add wave *
run -all