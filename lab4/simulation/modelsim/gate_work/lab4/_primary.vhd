library verilog;
use verilog.vl_types.all;
entity lab4 is
    port(
        led             : out    vl_logic_vector(3 downto 0);
        clk             : in     vl_logic;
        clr_n           : in     vl_logic;
        mode_ext        : in     vl_logic
    );
end lab4;
