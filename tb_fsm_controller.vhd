
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fsm_controller is
end tb_fsm_controller;

architecture Behavioral of tb_fsm_controller is

    component fsm_controller is
        Port ( 
            TICK  : in  STD_LOGIC;
            RST   : in  STD_LOGIC;
            REQ   : in  STD_LOGIC;
            LEDS  : out STD_LOGIC_VECTOR(4 downto 0);
            STATE : out STD_LOGIC_VECTOR(3 downto 0)
   );
    end component;

    signal TICK  : STD_LOGIC := '0';
    signal RST   : STD_LOGIC := '0';
    signal REQ   : STD_LOGIC := '0';
    signal LEDS  : STD_LOGIC_VECTOR(4 downto 0);
    signal STATE : STD_LOGIC_VECTOR(3 downto 0);

    constant TICK_PERIOD : time := 20 ns;

begin

    uut: fsm_controller
        port map (
            TICK  => TICK,
            RST   => RST,
            REQ   => REQ,
            LEDS  => LEDS,
            STATE => STATE
        );
 -- Generate simulated TICK pulses
    tick_process: process
    begin
        TICK <= '0';
        wait for TICK_PERIOD / 2;
        TICK <= '1';
        wait for TICK_PERIOD / 2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
 -- 1. Apply asynchronous reset
        RST <= '1';
        REQ <= '0';
        wait for 30 ns;
        RST <= '0';

        -- 2. Remain in ROAD_GREEN while REQ = '0' for 2 ticks
        wait for TICK_PERIOD * 2;

        -- 3. Trigger pedestrian request (pulse REQ = '1' for 1 tick)
        REQ <= '1';
        wait for TICK_PERIOD;
        REQ <= '0';
  -- 4. Observe automatic progression through ROAD_AMBER -> WALK_ON -> WALK_CLEAR -> ROAD_GREEN
        wait for TICK_PERIOD * 4;

        -- 5. Test continuous REQ = '1' (should cycle through all states and start another cycle)
        REQ <= '1';
        wait for TICK_PERIOD * 5;

        -- 6. Test mid-cycle asynchronous reset
        RST <= '1';
        wait for 15 ns;
        RST <= '0';
        REQ <= '0';

        wait;
    end process;

end Behavioral;


