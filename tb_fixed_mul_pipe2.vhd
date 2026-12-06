library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_fixed_mul_pipe2 is
end tb_fixed_mul_pipe2;

architecture Behavioral of tb_fixed_mul_pipe2 is
    component fixed_mul_pipe2
        Port (
            clk    : in  STD_LOGIC;
            a      : in  STD_LOGIC_VECTOR (15 downto 0);
            b      : in  STD_LOGIC_VECTOR (15 downto 0);
            result : out STD_LOGIC_VECTOR (15 downto 0)
        );
    end component;

    signal clk_tb    : STD_LOGIC := '0';
    signal a_tb      : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal b_tb      : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal result_tb : STD_LOGIC_VECTOR(15 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin
    uut: fixed_mul_pipe2
        port map (
            clk    => clk_tb,
            a      => a_tb,
            b      => b_tb,
            result => result_tb
        );

    -- Pembangkit Clock 100 MHz
    clk_process : process
    begin
        clk_tb <= '0';
        wait for CLK_PERIOD/2;
        clk_tb <= '1';
        wait for CLK_PERIOD/2;
    end process;

    -- Stimulus Data Berurutan
    stim_proc: process
    begin
        wait for CLK_PERIOD;

        -- Siklus 1: Masukkan 2.0 x 3.0 (Hasil 0x0600 baru muncul di siklus 3)
        a_tb <= x"0200";
        b_tb <= x"0300";
        wait for CLK_PERIOD;

        -- Siklus 2: Masukkan 1.5 x 4.0
        a_tb <= x"0180";
        b_tb <= x"0400";
        wait for CLK_PERIOD;

        -- Siklus 3: Masukkan 0.5 x 0.5
        a_tb <= x"0080";
        b_tb <= x"0080";
        wait for CLK_PERIOD;

        -- Siklus 4 & 5: Menunggu seluruh pipa mengalirkan hasil
        wait for CLK_PERIOD * 3;

        report "--- Simulasi Pipeline 2 Tahap Selesai ---";
        wait;
    end process;

end Behavioral;