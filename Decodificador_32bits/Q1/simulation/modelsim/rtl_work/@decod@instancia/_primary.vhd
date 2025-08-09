library verilog;
use verilog.vl_types.all;
entity DecodInstancia is
    port(
        entradaBin      : in     vl_logic_vector(6 downto 0);
        outputSegmentos : out    vl_logic_vector(0 to 6)
    );
end DecodInstancia;
