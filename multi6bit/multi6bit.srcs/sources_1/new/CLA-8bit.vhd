
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Carry_Lookahead is
  Port (  
         X1      :  IN   STD_LOGIC_VECTOR(7 DOWNTO 0);
         Y1      :  IN   STD_LOGIC_VECTOR(7 DOWNTO 0);
         Cin  :  IN   STD_LOGIC;
         sum       :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
         carry_out :  OUT  STD_LOGIC
        );
end Carry_Lookahead;

architecture Behavioral of Carry_Lookahead is
             component CLA_4bit is
                    Port (  
                            X1      :  IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
                            Y1      :  IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
                            Cin  :  IN   STD_LOGIC;
                            sum       :  OUT  STD_LOGIC_VECTOR(3 DOWNTO 0);
                            carry_out :  OUT  STD_LOGIC
                                    );
                end component CLA_4bit;
             signal sum_sig : std_logic_vector(7 downto 0):= "00000000";
             signal carry_internal : std_logic:= '0';
             signal carry_out_sig : std_logic:= '0';
            BEGIN
    
           CLA_1 : CLA_4bit 
           port map (
           X1         =>  X1(3 downto 0)        ,
           Y1         =>  Y1(3 downto 0)        ,
           CIN        =>  cin                   ,
           SUM        =>  sum_sig(3 downto 0)   , 
           CARRY_OUT  =>  carry_internal        
              );
           CLA_2 : CLA_4bit 
           port map (
           X1         =>  X1(7 downto 4)        ,
           Y1         =>  Y1(7 downto 4)        ,
           CIN        =>  carry_internal        ,
           SUM        =>  sum_sig(7 downto 4)   , 
           CARRY_OUT  =>  carry_out_sig       
              );
          
    sum(0) <= sum_sig(0);
    sum(3 DOWNTO 1) <= sum_sig(3 DOWNTO 1);
    sum(7 DOWNTO 4) <= sum_sig(7 DOWNTO 4);
    CARRY_OUT  <=  carry_out_sig;
    
    
    
end Behavioral;