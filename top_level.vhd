----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    14:23:04 11/19/2026 
-- Design Name: 
-- Module Name:    top_level - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_level is
    Port ( CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           REQ : in  STD_LOGIC;
           LEDS : out  STD_LOGIC_VECTOR(4 downto 0);
           SEG : out  STD_LOGIC_VECTOR(6 downto 0);
           AN : out  STD_LOGIC_VECTOR(3 downto 0)
			  );
end top_level;

architecture Structural of top_level is

component clock_divider is
Port ( 
CLK : in STD_LOGIC;
TICK : out STD_LOGIC
);
end component;

component fsm_controller is 
Port (
TICK : in STD_LOGIC;
RST : in STD_LOGIC;
REQ : in STD_LOGIC;
LEDS : out STD_LOGIC_VECTOR(4 downto 0);
STATE : out STD_LOGIC_VECTOR(3 downto 0)
);
end component;

component seven_seg_decoder is
Port (
DIGIT : in STD_LOGIC_VECTOR(3 downto 0);
SEG : out STD_LOGIC_VECTOR(6 downto 0);
AN : out STD_LOGIC_VECTOR(3 downto 0)
);
end component;

signal tick_sig : STD_LOGIC;
signal state_sig : STD_LOGIC_VECTOR(3 downto 0);

begin

U1_CLK_DIV: clock_divider
port map (
CLK => CLK,
TICK => tick_sig
);

U2_FSM: fsm_controller
port map (
TICK => tick_sig,
RST => RST,
REQ => REQ,
LEDS => LEDS,
STATE => state_sig
);

U3_7SEG: seven_seg_decoder
port map (
DIGIT => state_sig,
SEG => SEG,
AN => AN
);

end Structural;

