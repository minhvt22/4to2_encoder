library ieee;
use ieee.std_logic_1164.all;

entity encoder_4to2 is
    port (
        D : in std_logic_vector(3 downto 0);
        Y : out std_logic_vector(1 downto 0)
    );
end encoder_4to2;

architecture dataflow of encoder_4to2 is
begin
    Y(0) <= D(1) or D(3);
    Y(1) <= D(2) or D(3);
end dataflow;