library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart_tb is
end uart_tb;

architecture Behavioral of uart_tb is

    signal clk      : STD_LOGIC := '0';
    signal reset    : STD_LOGIC := '0';
    signal tx_start : STD_LOGIC := '0';
    signal data_in  : STD_LOGIC_VECTOR(7 downto 0) := "01000001";
    signal tx       : STD_LOGIC;
    signal busy     : STD_LOGIC;

begin

    uut : entity work.uart_tx
        port map (
            clk      => clk,
            reset    => reset,
            tx_start => tx_start,
            data_in  => data_in,
            tx       => tx,
            busy     => busy
        );

    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for 10 ns;
            clk <= '1';
            wait for 10 ns;
        end loop;
    end process;

    stimulus : process
    begin

        reset <= '1';
        wait for 20 ns;

        reset <= '0';
        wait for 20 ns;

        tx_start <= '1';
        wait for 20 ns;

        tx_start <= '0';

        wait;

    end process;

end Behavioral;