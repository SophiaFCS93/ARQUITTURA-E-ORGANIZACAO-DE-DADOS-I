library verilog;
use verilog.vl_types.all;
entity muxG41 is
    port(
        SW              : in     vl_logic_vector(1 downto 0);
        HEX0            : out    vl_logic_vector(0 to 6)
    );
end muxG41;
