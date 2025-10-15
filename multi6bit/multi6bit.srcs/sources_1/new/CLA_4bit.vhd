
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;
entity CLA_4bit is
 Port (  
         X1        :  IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
         Y1        :  IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
         Cin       :  IN   STD_LOGIC;
         sum       :  OUT  STD_LOGIC_VECTOR(3 DOWNTO 0);
         carry_out :  OUT  STD_LOGIC
        );
end CLA_4bit;

architecture Behavioral of CLA_4bit is

signal cout : STD_LOGIC_VECTOR(3 downto 0);
begin

    carry_chain : CARRY4
        port map (
            CI     => Cin,       -- initial carry in
            CYINIT => '0',       -- first stage init carry
            DI     => X1,         -- input directly to carry logic
            S      => Y1,         -- input to sum XOR logic
            CO     => cout, -- carry out
            O      => SUM        -- sum output
        );

    carry_out <= cout(3);        -- final carry output

end Behavioral;