library ieee;
use ieee.std_logic_1164.all;

entity tb_encoder is
end tb_encoder;

architecture behavior of tb_encoder is
    -- Khai bao linh kien khop voi ten port trong bai cua ban (A thay vi Y)
    component encoder_4to2
        port(D : in std_logic_vector(3 downto 0); A : out std_logic_vector(1 downto 0));
    end component;
    
    signal D_in : std_logic_vector(3 downto 0) := "0000";
    signal A_out : std_logic_vector(1 downto 0);
begin
    uut: encoder_4to2 port map (D => D_in, A => A_out);
    
    stim_proc: process
    begin
        -- Chu ky 1: D0 active (0-10ns)
        D_in <= "0001"; wait for 10 ns;
        -- Chu ky 2: D1 active (10-20ns)
        D_in <= "0010"; wait for 10 ns;
        -- Chu ky 3: D2 active (20-30ns)
        D_in <= "0100"; wait for 10 ns;
        -- Chu ky 4: D3 active (30-40ns)
        D_in <= "1000"; wait for 10 ns;
        -- Chu ky 5: LOI DA TRANG THAI (40-50ns)
        D_in <= "0110"; wait for 10 ns; 
        
        D_in <= "0000"; -- Ket thuc ve 0 de de quan sat
        wait;
    end process;
end behavior;