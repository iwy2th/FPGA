library verilog;
use verilog.vl_types.all;
entity led_control is
    port(
        A               : in     vl_logic;
        B               : in     vl_logic;
        C               : in     vl_logic;
        LED             : out    vl_logic
    );
end led_control;
