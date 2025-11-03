library verilog;
use verilog.vl_types.all;
entity lab1 is
    port(
        clk             : in     vl_logic;
        clr_n           : in     vl_logic;
        qout            : out    vl_logic_vector(3 downto 0);
        seg_out         : out    vl_logic_vector(6 downto 0)
    );
end lab1;
