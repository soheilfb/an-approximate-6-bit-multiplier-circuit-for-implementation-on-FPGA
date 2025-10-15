library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VComponents.all;  -- For LUT6 primitive

entity comp5to2_approx is
  Port (
    X1, X2, X3, X4, X5 : in std_logic;
    sum, carry          : out std_logic
  );
end comp5to2_approx;

architecture Behavioral of comp5to2_approx is
begin
  -- Carry LUT6: carry = (X1 OR X2) XOR (X3 OR X4 OR X5)
  -- INIT = 0x8888887888888878 (repeated pattern for 64 bits)
  CARRY_LUT : LUT6
    generic map (
      INIT => X"8888887888888878"
    )
    port map (
      O  => carry,
      I0 => X1,
      I1 => X2,
      I2 => X3,
      I3 => X4,
      I4 => X5,
      I5 => '0'
    );

  -- Sum LUT6: sum = (X1 AND X2) AND (X3 AND X4 AND X5)
  -- INIT = 0x8000000080000000 (only j=31 is '1')
  SUM_LUT : LUT6
    generic map (
      INIT => X"8000000080000000"
    )
    port map (
      O  => sum,
      I0 => X1,
      I1 => X2,
      I2 => X3,
      I3 => X4,
      I4 => X5,
      I5 => '0'
    );
end Behavioral;


