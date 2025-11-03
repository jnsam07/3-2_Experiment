library verilog;
use verilog.vl_types.all;
entity bin7seg is
    port(
        qout            : in     vl_logic_vector(3 downto 0);
        seg_out         : out    vl_logic_vector(6 downto 0)
    );
end bin7seg;
