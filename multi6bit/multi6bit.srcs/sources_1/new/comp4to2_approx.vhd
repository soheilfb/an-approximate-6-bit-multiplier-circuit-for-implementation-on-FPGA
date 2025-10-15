library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VComponents.all;

entity comp4to2_approx is
  port( 
    X1, X2, X3, X4 : in std_logic;
    Sum, Carry     : out std_logic
  );
end comp4to2_approx;

architecture Structural of comp4to2_approx is
 -- Carry LUT6: carry = (X1 AND X2) OR (X1 AND X3) OR (X1 AND X4) OR (X2 AND X3) OR (X3 AND X4)
  -- INIT = 0xFD78FD78FD78FD78 (repeated pattern for 64 bits)
    signal W1_1,W2_2,W : std_logic ;
begin
W1_1<=X1 xor X2;
W2_2<=X3 or x4;
W<=(X1 and X2)or(X1 and X2)or(X1 and X3)or(X1 and X4) or(X2 and X3)or(X3 and X4);
sum<=W1_1 xor W2_2;
carry<=w; 
end Structural;