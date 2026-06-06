library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart_rx is
    Port (
        clk        : in STD_LOGIC;
        reset      : in STD_LOGIC;
        rx         : in STD_LOGIC;
        data_out   : out STD_LOGIC_VECTOR(7 downto 0);
        data_valid : out STD_LOGIC
    );
end uart_rx;

architecture Behavioral of uart_rx is

begin

end Behavioral;