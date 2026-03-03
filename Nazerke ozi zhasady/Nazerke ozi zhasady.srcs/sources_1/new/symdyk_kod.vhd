----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.02.2026 15:53:35
-- Design Name: 
-- Module Name: symdyk_kod - Behavioral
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

entity symdyk_kod is
    Port ( x1 : in STD_LOGIC;
           x2 : in STD_LOGIC;
           x3 : in STD_LOGIC;
           x4 : in STD_LOGIC;
           y1 : out STD_LOGIC;
           y2 : out STD_LOGIC;
           y3 : out STD_LOGIC;
           y4 : out STD_LOGIC);
end symdyk_kod;

architecture Behavioral of symdyk_kod is
component NO2 is		
    port(   A:	in std_logic;
    	    B:	in std_logic;
            Y:	out std_logic
    );
end component;

component N is		
    port(   input:	in std_logic;
            output:	out std_logic
    );
end component;

component NOA2 is		
    port(   A:	in std_logic;
    	    B:	in std_logic;
    	    C:	in std_logic;
            Y:	out std_logic
    );
end component;

component NA3O2 is		
    port(   A:	in std_logic;
    	    B:	in std_logic;
    	    C:	in std_logic;
    	    D:  in std_logic;
            Y:	out std_logic
    );
end component;

component NO4 is	
    port(   A:	in std_logic;
    	    B:	in std_logic;
    	    C:	in std_logic;
    	    D:  in std_logic;
            Y:	out std_logic
    );
end component;

component A4 is		
    port(   A:	in std_logic;
    	    B:	in std_logic;
    	    C:	in std_logic;
    	    D:  in std_logic;
            Y:	out std_logic
    );
end component;
signal sym_Adilet1, sym_Nazerke1, sym_Nazerke2, sym_Aibek1, sym_Aibek2, sym_Aibek3, sym_Aibek4, sym_Aibek5: std_logic;
signal sym_Arman1, sym_Arman2, sym_Arman3, sym_Arman4, sym_Arman5, sym_Magzhan1, sym_Magzhan3: std_logic;
begin
    gate_Adilet1: NO2 port map (A=>x4, B=>x2, Y=>sym_Adilet1);
    gate_Nazerke1: N port map (input=>x4, output =>sym_Nazerke1);
    gate_Nazerke2: N port map(input=>sym_Adilet1, output=>sym_Nazerke2);
    gate_Aibek1: N port map(input=>sym_Nazerke2, output=>sym_Aibek1);
    gate_Aibek2: N port map(input=>sym_Nazerke2, output=>sym_Aibek2);
    gate_Aibek4: NOA2 port map(A=>x3, B=>x2, C=>sym_Nazerke1, Y=>sym_Aibek4);
    gate_Aibek5: N port map(input=>x2, output=> sym_Aibek5);
    gate_Arman1: NOA2 port map(A=>sym_Aibek4, B=>x1, C=>sym_Aibek1, Y=>sym_Arman1);
    gate_Arman3: N port map(input=>x1, output=>sym_Arman3);
    gate_Magzhan1: N port map(input=>sym_Arman1, output=>sym_Magzhan1);
    y1 <= sym_Magzhan1;
    gate_Aibek3: N port map(input=>sym_Magzhan1, output=>sym_Aibek3);
    gate_Arman2: NOA2 port map(A=>sym_Aibek2, B=>x2, C=>sym_Magzhan1, Y=>sym_Arman2);
    gate_Arman4: NA3O2 port map(A=>x1, B=>sym_Aibek3, C=> sym_Aibek5, D=>sym_Nazerke1, Y=>sym_Arman4);
    gate_Magzhan2: NO4 port map(A=>x4, B=>x2, C=>x3, D=>sym_Arman3, Y=>y2);
    gate_Magzhan3: A4 port map(A=>x3, B=>sym_Nazerke1, C=>sym_Arman3, D=>x2, Y=>sym_Magzhan3);
    y3 <= sym_Magzhan3;
    gate_Arman5: N port map(input=>sym_Magzhan3, output=>sym_Arman5);
    gate_Magzhan4: NA3O2 port map(A=>sym_Arman4, B=>sym_Arman5, C=>x1, D=>sym_Arman2, Y=>y4);
    

end Behavioral;
