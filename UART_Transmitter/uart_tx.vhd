library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart_tx is
    Port (
        clk      : in STD_LOGIC;
        reset    : in STD_LOGIC;
        tx_start : in STD_LOGIC;
        data_in  : in STD_LOGIC_VECTOR(7 downto 0);
        tx       : out STD_LOGIC
    );
end uart_tx;

architecture Behavioral of uart_tx is

    -- UART State Machine States
    type state_type is (
        IDLE,
        START_BIT,
        DATA_BITS,
        STOP_BIT
    );

    signal state : state_type := IDLE;

    signal bit_index : integer range 0 to 7 := 0;

    signal tx_reg : STD_LOGIC := '1';

begin

    tx <= tx_reg;

end Behavioral;