--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--library UNISIM;
--use UNISIM.VComponents.all;  -- For LUT6 primitive

--entity comp6to2_appr1 is
--  Port (
--    X1, X2, X3, X4, X5, X6 : in std_logic;
--    sum, carry : out std_logic
--  );
--end comp6to2_appr1;

--architecture Behavioral of comp6to2_appr1 is
--begin
--  -- Carry LUT6: OR of all input pairs (at least two 1s)
--  -- INIT = X"FFFFFFFEFFFEFEE8"
--  CARRY_LUT : LUT6
--    generic map (
--      INIT => X"FFFFFFFEFFFEFEE8"
--    )
--    port map (
--      O  => carry,
--      I0 => X1,
--      I1 => X2,
--      I2 => X3,
--      I3 => X4,
--      I4 => X5,
--      I5 => X6
--    );

--  -- Sum LUT6: sum = ((X1 XOR X2) OR (X3 XOR X4)) XOR (X5 XOR X6)
--  -- INIT = X"6FF6900990096FF6"
--  SUM_LUT : LUT6
--    generic map (
--      INIT => X"6FF6900990096FF6"
--    )
--    port map (
--      O  => sum,
--      I0 => X1,
--      I1 => X2,
--      I2 => X3,
--      I3 => X4,
--      I4 => X5,
--      I5 => X6
--    );

--end Behavioral;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comp6to2_appr1 is
    Port (
        p1, p2, p3, p4, p5, p6 : in STD_LOGIC;
        W1, W2 : out STD_LOGIC
    );
end comp6to2_appr1;

architecture Behavioral of comp6to2_appr1 is
    signal temp1, temp2, temp3, temp4, temp5 : STD_LOGIC;
begin
    -- W1^6 = p1 + p2 + p3 + p4 + p5 + p6 (OR operation)
    W1 <= p1 or p2 or p3 or p4 or p5 or p6;
    
    -- W2^6 = p1·(p2+p3+p4+p5+p6) + p2·(p3+p4+p5+p6) + 
    --         p3·(p4+p5+p6) + p4·(p5+p6) + p5·p6
    
    -- Calculate intermediate terms
    temp1 <= p2 or p3 or p4 or p5 or p6;
    temp2 <= p3 or p4 or p5 or p6;
    temp3 <= p4 or p5 or p6;
    temp4 <= p5 or p6;
    
    -- Final W2 calculation using AND-OR logic
    W2 <= (p1 and temp1) or 
          (p2 and temp2) or 
          (p3 and temp3) or 
          (p4 and temp4) or 
          (p5 and p6);

end Behavioral;