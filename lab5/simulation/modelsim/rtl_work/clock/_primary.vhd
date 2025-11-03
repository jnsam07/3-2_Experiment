library verilog;
use verilog.vl_types.all;
entity clock is
    port(
        h1              : out    vl_logic_vector(3 downto 0);
        h0              : out    vl_logic_vector(3 downto 0);
        m1              : out    vl_logic_vector(3 downto 0);
        m0              : out    vl_logic_vector(3 downto 0);
        s1              : out    vl_logic_vector(3 downto 0);
        s0              : out    vl_logic_vector(3 downto 0);
        clr_n           : in     vl_logic;
        clk             : in     vl_logic;
        load            : in     vl_logic;
        num             : in     vl_logic_vector(3 downto 0);
        sel             : in     vl_logic_vector(2 downto 0)
    );
end clock;
