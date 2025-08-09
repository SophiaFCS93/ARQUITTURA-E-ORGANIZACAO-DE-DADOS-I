library verilog;
use verilog.vl_types.all;
entity Decod is
    port(
        SW              : in     vl_logic_vector(6 downto 0);
        HEX0            : out    vl_logic_vector(0 to 6);
        DECIMAL         : out    vl_logic_vector(3 downto 0)
    );
end Decod;
