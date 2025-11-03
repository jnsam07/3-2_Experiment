library verilog;
use verilog.vl_types.all;
entity counter4 is
    port(
        clk             : in     vl_logic;
        clr_n           : in     vl_logic;
        qout            : out    vl_logic_vector(3 downto 0)
    );
end counter4;
