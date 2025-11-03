library verilog;
use verilog.vl_types.all;
entity fsm is
    generic(
        TIME            : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        ALARM           : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        SW              : vl_logic_vector(0 to 1) := (Hi1, Hi0);
        TC              : vl_logic_vector(0 to 1) := (Hi1, Hi1)
    );
    port(
        led             : out    vl_logic_vector(3 downto 0);
        clk             : in     vl_logic;
        clr_n           : in     vl_logic;
        mode_ext        : in     vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of TIME : constant is 1;
    attribute mti_svvh_generic_type of ALARM : constant is 1;
    attribute mti_svvh_generic_type of SW : constant is 1;
    attribute mti_svvh_generic_type of TC : constant is 1;
end fsm;
