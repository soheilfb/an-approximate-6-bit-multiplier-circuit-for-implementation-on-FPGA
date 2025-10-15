
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


 entity comp4to2_exact is
   port( 
         X1,X2,X3,X4,cin: in std_logic;
         sum ,cout,carry  :out std_logic

     );
end comp4to2_exact;

architecture Behavioral of comp4to2_exact is
           
           
    component fadder is
    port (
      A : in  std_logic;
      B  : in  std_logic;
      Carry : in  std_logic;
      sum   : out std_logic;
      C_out : out std_logic);
  end component fadder;
  
      signal W_SUM,W_CARRY,W_SUM_2,W_CARRY_2   : std_logic ;
begin
         FULL_ADDER_INST : fadder
      port map (
       A  =>  x1 ,
       B  =>  x2 ,
       carry => x3 ,
       Sum   => w_SUM ,
       C_out => w_CARRY
        );
           FULL_ADDER_INST_2 : fadder
      port map (
       A  =>  w_SUM ,
       B  =>  x4 ,
       carry => cin ,
       Sum   => w_SUM_2 ,
       C_out => w_CARRY_2
        );
          sum  <=  w_SUM_2         ;
          cout   <=  w_CARRY  ;
          carry  <= w_CARRY_2 ;
       end Behavioral;