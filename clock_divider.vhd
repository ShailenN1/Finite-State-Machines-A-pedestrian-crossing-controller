
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    Port ( 
        CLK  : in  STD_LOGIC;
        TICK : out STD_LOGIC
    );
end clock_divider;
architecture Behavioral of clock_divider is
    signal divider : unsigned(25 downto 0) := (others => '0');
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            divider <= divider + 1;
        end if;
    end process;
  -- Bit 25 of a 100 MHz clock toggles every ~0.335 s (period ~0.671 s)
    -- Note: Change 25 to a smaller index (e.g., 2) when running behavioral simulation!
    TICK <= std_logic(divider(25));
end Behavioral;
