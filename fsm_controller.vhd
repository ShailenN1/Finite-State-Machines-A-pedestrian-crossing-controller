library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_controller is
    Port ( 
        TICK  : in  STD_LOGIC;
        RST   : in  STD_LOGIC;
        REQ   : in  STD_LOGIC;
        LEDS  : out STD_LOGIC_VECTOR(4 downto 0); 
        STATE : out STD_LOGIC_VECTOR(3 downto 0)  
    );
end fsm_controller;

architecture Behavioral of fsm_controller is
    type state_t is (ROAD_GREEN, ROAD_AMBER, WALK_ON, WALK_CLEAR);
    signal current_state, next_state : state_t;
begin

    
    process(TICK, RST)
    begin
  if RST = '1' then
            current_state <= ROAD_GREEN;
        elsif rising_edge(TICK) then
            current_state <= next_state;
        end if;
    end process;

   
    process(current_state, REQ)
    begin
   next_state <= current_state; 
        case current_state is
            when ROAD_GREEN =>
                if REQ = '1' then
                    next_state <= ROAD_AMBER;
                end if;
            when ROAD_AMBER =>
                next_state <= WALK_ON;
            when WALK_ON =>
                next_state <= WALK_CLEAR;
            when WALK_CLEAR =>
                next_state <= ROAD_GREEN;
            when others =>
  next_state <= ROAD_GREEN;
        end case;
    end process;

    
    process(current_state)
    begin
        case current_state is
 when ROAD_GREEN =>
                LEDS  <= "10001";
                STATE <= "0001";  
            when ROAD_AMBER =>
                LEDS  <= "10010"; 
                STATE <= "0010"; 
            when WALK_ON =>
  LEDS  <= "01100"; 
                STATE <= "0011";  
            when WALK_CLEAR =>
                LEDS  <= "10100"; 
                STATE <= "0100";  
            when others =>
     LEDS  <= "10001";
                STATE <= "0001";
        end case;
    end process;

end Behavioral;
