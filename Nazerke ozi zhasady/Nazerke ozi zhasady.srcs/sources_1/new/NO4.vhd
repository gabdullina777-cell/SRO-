----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.02.2026 15:53:35
-- Design Name: 
-- Module Name: NO4 - Behavioral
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

entity NO4 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : in STD_LOGIC;
           D : in STD_LOGIC;
           Y : out STD_LOGIC);
end NO4;

architecture Behavioral of NO4 is
component N is
    Port(   input : in STD_LOGIC;
            output : out STD_LOGIC
    );
end component;

component or_gate is		
    port(   input1:	in std_logic;
    	    input2:	in std_logic;
    	    output: out std_logic
    );
end component;

    
    signal sym1: std_logic;
    signal sym2: std_logic;
    signal sym3: std_logic;
begin
    gate1: or_gate port map(input1=>A, input2=>B, output=>sym1);
    gate2: or_gate port map(input1=>C, input2=>D, output=>sym2);
    gate3: or_gate port map(input1=>sym1, input2=>sym2, output=>sym3);
    gate4: N port map(input=>sym3, output=>Y);

end Behavioral;
