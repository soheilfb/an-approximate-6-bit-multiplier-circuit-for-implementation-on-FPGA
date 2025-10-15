----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/09/2021 04:31:44 PM
-- Design Name: 
-- Module Name: compressor_5_bit - Behavioral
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

entity comp5to2_exact is
  Port (        X1,X2,X3,X4,X5,cin_1,cin_2: in std_logic;
         sum,carry_output_inside_1 :out std_logic;
         carry,carry_output_inside_2   :out std_logic

     );
end comp5to2_exact;

architecture Behavioral of comp5to2_exact is
 component fadder is
    port (
      A : in  std_logic;
      B  : in  std_logic;
      Carry : in  std_logic;
      sum   : out std_logic;
      C_out : out std_logic);
  end component fadder;
  
   signal W_SUM,W_CARRY,W_SUM_2,W_CARRY_2,W_SUM_3,W_CARRY_3   : std_logic ;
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
       carry => cin_1 ,
       Sum   => w_SUM_2 ,
       C_out => w_CARRY_2
        );
            FULL_ADDER_INST_3 : fadder
      port map (
       A  =>  w_SUM_2 ,
       B  =>  x5 ,
       carry => cin_2 ,
       Sum   => w_SUM_3 ,
       C_out => w_CARRY_3
        );
         sum  <=  w_SUM_3    ;
          carry_output_inside_1  <=  w_CARRY  ;
          carry_output_inside_2 <=  w_CARRY_2 ;
          carry  <= w_CARRY_3 ;
end Behavioral;
