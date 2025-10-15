library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VComponents.all;

entity fadder is
  Port (
    A, B, Carry : in  std_logic;
    Sum, C_out : out std_logic
  );
end fadder;

architecture Behavioral of fadder is
  signal zero : std_logic := '0';
--  FA_LUT : LUT6_2
--    generic map (
--      -- O5: Sum (XOR), O6: Cout (Majority)
--      INIT => X"E8E8E8E896969696"
--    )
--    port map (
--      I0 => A,
--      I1 => B,
--      I2 => Carry,
--      I3 => zero,
--      I4 => zero,
--      I5 => zero,
--      O5 => Sum,     -- XOR output (Sum)
--      O6 => C_out    -- Majority output (Cout)
--    );
 signal A_1 : std_logic;
  signal A_2 : std_logic;
  signal A_3 : std_logic;
   
begin
 
  A_1 <= A xor B;
  A_2 <= A_1 and Carry;
  A_3 <= A and B;
 
  sum   <= A_1 xor carry;
  C_out <= A_2 or A_3;
   
    -- sum   <= A xor B xor carry;
    -- C_out <= (A xor B) and carry) or (A and B);
 
end Behavioral;