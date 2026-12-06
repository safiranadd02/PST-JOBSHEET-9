library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_fixed_mul_q8_8 is
-- Testbench tidak memiliki port eksternal
end tb_fixed_mul_q8_8;

architecture Behavioral of tb_fixed_mul_q8_8 is
    component fixed_mul_q8_8
        Port (
            a      : in  STD_LOGIC_VECTOR (15 downto 0);
            b      : in  STD_LOGIC_VECTOR (15 downto 0);
            result : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    signal a_tb      : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal b_tb      : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal result_tb : STD_LOGIC_VECTOR(15 downto 0);

begin
    uut: fixed_mul_q8_8
        port map (
            a      => a_tb,
            b      => b_tb,
            result => result_tb
        );

    stim_proc: process
    begin
        -- Uji 1: 2.0 x 3.0 = 6.0
        -- Q8.8: 2.0 = 0x0200, 3.0 = 0x0300, Ekspektasi Hasil = 0x0600
        a_tb <= x"0200";
        b_tb <= x"0300";
        wait for 20 ns;
        assert result_tb = x"0600" report "Uji 1 Gagal!" severity failure;

        -- Uji 2: 1.5 x 4.0 = 6.0
        -- Q8.8: 1.5 = 0x0180 (384), 4.0 = 0x0400 (1024), Hasil = 0x0600 (1536)
        a_tb <= x"0180";
        b_tb <= x"0400";
        wait for 20 ns;
        assert result_tb = x"0600" report "Uji 2 Gagal!" severity failure;

        -- Uji 3: 0.5 x 0.5 = 0.25
        -- Q8.8: 0.5 = 0x0080 (128), Hasil = 0x0040 (64)
        a_tb <= x"0080";
        b_tb <= x"0080";
        wait for 20 ns;
        assert result_tb = x"0040" report "Uji 3 Gagal!" severity failure;

        report "--- Semua pengujian fixed_mul_q8_8 BERHASIL! ---";
        wait;
    end process;

end Behavioral;