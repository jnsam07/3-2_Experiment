library verilog;
use verilog.vl_types.all;
entity lab5 is
    port(
        seg_h1          : out    vl_logic_vector(6 downto 0);
        seg_h0          : out    vl_logic_vector(6 downto 0);
        seg_m1          : out    vl_logic_vector(6 downto 0);
        seg_m0          : out    vl_logic_vector(6 downto 0);
        seg_s1          : out    vl_logic_vector(6 downto 0);
        seg_s0          : out    vl_logic_vector(6 downto 0);
        clk             : in     vl_logic;
        clr_n           : in     vl_logic;
        load            : in     vl_logic;
        num             : in     vl_logic_vector(3 downto 0);
        sel             : in     vl_logic_vector(2 downto 0)
    );
end lab5;
