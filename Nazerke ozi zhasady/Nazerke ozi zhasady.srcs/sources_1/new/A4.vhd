----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.02.2026 15:53:35
-- Design Name: 
-- Module Name: A4 - Behavioral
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

entity A4 is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C : in STD_LOGIC;
           D : in STD_LOGIC;
           Y : out STD_LOGIC);
end A4;

architecture Behavioral of A4 is
component and_gate is		
    port(   input1:	in std_logic;
    	    input2:	in std_logic;
            output:	out std_logic
    );
end component;

signal sym_and1: std_logic;
signal sym_and2: std_logic;


begin
gate1: and_gate port map (input1=> A, input2 =>B, output=> sym_and1);
gate2: and_gate port map (input1=> C, input2 =>D, output=> sym_and2);
gate3: and_gate port map (input1=> sym_and1, input2 =>sym_and2, output=> Y);
end Behavioral;
