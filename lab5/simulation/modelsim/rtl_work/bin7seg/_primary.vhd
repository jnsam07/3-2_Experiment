library verilog;
use verilog.vl_types.all;
entity bin7seg is
    port(
        seg_out         : out    vl_logic_vector(6 downto 0);
        qout            : in     vl_logic_vector(3 downto 0)
    );
end bin7seg;
