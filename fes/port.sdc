# The pixel divider toggles on every rising 12 MHz edge and starts at zero.
# Time its register output as a divide-by-two clock, including paths to and
# from the master clock. Both collections must resolve on every build.
set tank_pixel_reg [get_registers "${base}|emu|ultra_tank|Vid_sync|clk_6"]
set tank_pixel_source [get_pins -compatibility_mode -nocase "${base}|emu|ultra_tank|Vid_sync|clk_6|clk"]
if {[get_collection_size $tank_pixel_reg] != 1 || [get_collection_size $tank_pixel_source] != 1} {
    error "Ultra Tank pixel divider register or source clock changed"
}
create_generated_clock -name ultratank_pixel -source $tank_pixel_source -divide_by 2 $tank_pixel_reg
