----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.02.2026 15:53:35
-- Design Name: 
-- Module Name: NO2 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity NO2 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Y : out STD_LOGIC);
end NO2;

architecture Behavioral of NO2 is
    component N is
    Port (input: in STD_LOGIC;
          output: out STD_LOGIC 
    );
    end component;
    
      component or_gate is
    Port (input1: in STD_LOGIC;
          input2: in STD_LOGIC;
          output: out STD_LOGIC 
    );
    end component;
    
    signal sym: std_logic;
begin
    gate1: or_gate port map (input1=> A, input2 =>B, output=>sym);
    gate2: N port map (input=> sym, output => Y);

end Behavioral;
