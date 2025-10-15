----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/29/2025 05:22:31 PM
-- Design Name: 
-- Module Name: multi6bit - Behavioral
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

entity multi6bit is
Port (   clk, rst: in std_logic;
         A,B : in std_logic_vector (5 downto 0);
         Sum : out std_logic_vector(10 downto 0)
         );
end multi6bit;

architecture Behavioral of multi6bit is
           component fadder is
                   port (
                          A : in  std_logic;
                          B  : in  std_logic;
                          carry : in  std_logic;
                          sum   : out std_logic;
                          c_out : out std_logic);
                 end component fadder;
      -----------------------------------------           
                 component comp4to2_exact is
                    port( 
                        X1,X2,X3,X4,cin: in std_logic;
                       sum ,carry,cout  :out std_logic

                    );
				 end  component comp4to2_exact;
   -----------------------------------------------	
                    component comp4to2_approx is
                    port( 
                        X1,X2,X3,X4: in std_logic;
                       Sum ,Carry  :out std_logic

                    );
				 end  component comp4to2_approx;
   -----------------------------------------------				 
                  component comp5to2_exact is
             Port (    X1,X2,X3,X4,X5 : in std_logic;
                cin_1,cin_2 : in std_logic;
         sum,carry_output_inside_1   : out std_logic;
         carry,carry_output_inside_2   : out std_logic

     );
                  end component comp5to2_exact ;
                           
----------------------------------------------------------    	 
                  component comp5to2_approx is
             Port (    X1,X2,X3,X4,X5 : in std_logic;
               
         sum : out std_logic;
         carry: out std_logic

     );
                  end component comp5to2_approx ;
                           
----------------------------------------------------------   
--                  component comp6to2_appr1 is
--             Port (    X1,X2,X3,X4,X5,X6 : in std_logic;
                
--         sum,carry : out std_logic
     

--     );
--                  end component comp6to2_appr1 ;    
       component comp6to2_appr1 is
           Port (
                 p1, p2, p3, p4, p5, p6 : in STD_LOGIC;
                 W1, W2 : out STD_LOGIC
                 );
         end component comp6to2_appr1 ;
                           
---------------------------------------------------------                   
----------------------------------------------------------- 
                    component Carry_Lookahead is
                      Port (  
                             X1      :  IN   STD_LOGIC_VECTOR(7 DOWNTO 0);
                             Y1      :  IN   STD_LOGIC_VECTOR(7 DOWNTO 0);
                             Cin  :  IN   STD_LOGIC;
                             sum       :  OUT  STD_LOGIC_VECTOR(7 DOWNTO 0);
                             carry_out :  OUT  STD_LOGIC
                            );
                    end component Carry_Lookahead;
   ---------------------------------------------------------- 
   ---------------------------------------------------------- 
             
             signal first_row : std_logic_vector (5 downto 0);  
             signal second_row : std_logic_vector (5 downto 0);
             signal third_row : std_logic_vector (5 downto 0);
             signal fourth_row : std_logic_vector (5 downto 0);
             signal fifth_row : std_logic_vector (5 downto 0);
             signal sixth_row : std_logic_vector (5 downto 0);
  
      ------------------------------------------------------------------
             signal secondstage4 : std_logic_vector(1 downto 0);
             signal secondstage5 : std_logic_vector(1 downto 0);
             signal secondstage6 : std_logic_vector(1 downto 0);
		     signal secondstage7 : std_logic_vector(1 downto 0);
		     signal secondstage8 : std_logic_vector(1 downto 0);
             signal secondstage9 : std_logic_vector(1 downto 0);
             signal secondstage10 : std_logic_vector(1 downto 0);
             signal secondstage11 : std_logic_vector(1 downto 0);

		   
      -----------------------------------------------------------------
      -----------------------------------------------------------------


             signal carry_in_comp_4_bit_1: std_logic;
			 signal carry_out_comp_5_bit_1, carry_out_comp_5_bit_2, carry_out_comp_5_bit_3   :std_logic;
			 signal carry_out_comp_5_bit_4:std_logic;
             signal sum_sig  : std_logic_vector (10 downto 3);     
begin
           process(clk, rst)
           begin
           
           if rst = '1' then
           first_row   <= ("000000");
           second_row  <= ("000000");
           third_row   <= ("000000");
           fourth_row  <= ("000000");
           fifth_row   <= ("000000");
           sixth_row   <= ("000000");
	---------------------------------------------------			 
        elsif rising_edge(clk) then      
           first_row(0) <= A(0) and b(0);
           first_row(1) <= A(1) and b(0);
           first_row(2) <= A(2) and b(0);
           first_row(3) <= A(3) and b(0);
           first_row(4) <= A(4) and b(0);
           first_row(5) <= A(5) and b(0);
		  
---------------------------------------------------
           second_row(0) <= A(0) and b(1);
           second_row(1) <= A(1) and b(1);
           second_row(2) <= A(2) and b(1);
           second_row(3) <= A(3) and b(1);
           second_row(4) <= A(4) and b(1);
           second_row(5) <= A(5) and b(1);

---------------------------------------------------
           third_row(0) <= A(0) and b(2);
           third_row(1) <= A(1) and b(2);
           third_row(2) <= A(2) and b(2);
           third_row(3) <= A(3) and b(2);
           third_row(4) <= A(4) and b(2);
           third_row(5) <= A(5) and b(2);

 --------------------------------------------------      
           fourth_row(0) <= A(0) and b(3);
           fourth_row(1) <= A(1) and b(3);
           fourth_row(2) <= A(2) and b(3);
           fourth_row(3) <= A(3) and b(3);
           fourth_row(4) <= A(4) and b(3);
           fourth_row(5) <= A(5) and b(3);

---------------------------------------------------           
           fifth_row(0) <= A(0) and b(4);
           fifth_row(1) <= A(1) and b(4);
           fifth_row(2) <= A(2) and b(4);
           fifth_row(3) <= A(3) and b(4);
           fifth_row(4) <= A(4) and b(4);
           fifth_row(5) <= A(5) and b(4);

----------------------------------------------------           
           sixth_row(0) <= A(0) and b(5);
           sixth_row(1) <= A(1) and b(5);
           sixth_row(2) <= A(2) and b(5);
           sixth_row(3) <= A(3) and b(5);
           sixth_row(4) <= A(4) and b(5);
           sixth_row(5) <= A(5) and b(5);
    end if;
    end process;


 ----------------------------------------------------   
    ---------------------------------------------------
 comp4to2_approx_INST1 : comp4to2_approx
     port map (
                      X1 =>  first_row(3) ,
                      X2 =>  second_row(2) ,
                      X3 =>  third_row(1) ,
                      X4 =>  fourth_row(0),  
                     Sum =>  secondstage4(0) ,
                   Carry =>  secondstage5(1)                        
                    );
                     

	--------------------------------------------------- 
	---------------------------------------------------
	 comp5to2_approx_INST2 : comp5to2_approx
                      port map (
                       X1  =>  first_row(4) ,
                       X2  => second_row(3) ,
                       X3 => third_row(2) ,
                       X4 => fourth_row(1),
	                   X5 => fifth_row(0),
                       Sum   => secondstage5(0) ,
                       carry => secondstage6(1)
                        );
	---------------------------------------------------
--	 compressor6to2_one : comp6to2_appr1
--                      port map (
--                      X1  => first_row(5)  ,
--                      X2  => second_row(4) ,
--                      X3  => third_row(3)  ,
--                      X4  => fourth_row(2) ,
--                      X5  => fifth_row(1)  ,
--                      X6  => sixth_row(0)  ,
--                      sum  => secondstage6(0) ,
--                      carry => secondstage7(1)
                           
--                        );
     compressor6to2_one : comp6to2_appr1
                      port map (
                      p1  => first_row(5)  ,
                      p2  => second_row(4) ,
                      p3  => third_row(3)  ,
                      p4  => fourth_row(2) ,
                      p5  => fifth_row(1)  ,
                      p6  => sixth_row(0)  ,
                      w1  => secondstage6(0) ,
                      w2 => secondstage7(1)
                           
                        );
	---------------------------------------------------
compressor5to2_exact_INST3: comp5to2_exact
                      port map (
                       X1  => second_row(5) ,
                       X2  => third_row(4)  ,
                       X3  => fourth_row(3) ,
                       X4  => fifth_row(2)  ,
                       X5  => sixth_row(1)  ,
                       cin_1 => '0',
                       cin_2 => '0',
                       sum  => secondstage7(0) ,
                       carry => secondstage8(1),
                       carry_output_inside_1 =>carry_out_comp_5_bit_1,
                        carry_output_inside_2 =>carry_out_comp_5_bit_2               
                        
                        );
	--------------------------------------------------- 
	--compressor4to2_exact1 : comp4to2_exact
	compressor5to2_exact_INST4: comp5to2_exact
                      port map (
                       X1  => third_row(5)  ,
                       X2  => fourth_row(4) ,
                       X3  => fifth_row(3)  ,
                       X4  => sixth_row(2)  ,
                       X5  => carry_out_comp_5_bit_1,
                       cin_1 => carry_out_comp_5_bit_2,
                       cin_2 => '0',
                       sum  => secondstage8(0) ,
                       carry => secondstage9(1),
                  --     cout=>carry_in_comp_4_bit_1
                       carry_output_inside_1 => carry_out_comp_5_bit_3,
                       carry_output_inside_2 => carry_out_comp_5_bit_4                                    
                        );

	---------------------------------------------------
		compressor4to2_exact2 : comp4to2_exact
                      port map (
                       X1  => fourth_row(5)  ,
                       X2  => fifth_row(4) ,
                       X3  => sixth_row(3)  ,
                       X4  => carry_out_comp_5_bit_3,
                       cin => carry_out_comp_5_bit_4,
                       sum  => secondstage9(0) ,
                       carry => secondstage10(1) ,
                       cout => carry_in_comp_4_bit_1          
                        );
--------------------------------------------------------
               full_ADDER_INST2 : fadder
                  port map (
                   A  =>  fifth_row(5) ,
                   B  =>  sixth_row(4),
                   carry => carry_in_comp_4_bit_1, 
                   Sum   => secondstage10(0),
                   c_out => secondstage11(1)
                    );
                    
  ----------------------------------------------------
               secondstage11(0)<= sixth_row(5);
  ----------------------------------------------------

--process(clk, rst)
--begin
--    if rst = '1' then
--        secondstage4_r  <= (others => '0');
--        secondstage5_r  <= (others => '0');
--        secondstage6_r  <= (others => '0');
--        secondstage7_r  <= (others => '0');
--        secondstage8_r  <= (others => '0');
--        secondstage9_r  <= (others => '0');
--        secondstage10_r  <= (others => '0');
--        secondstage11_r <= (others => '0');
--    elsif rising_edge(clk) then
--        secondstage4_r  <= secondstage4;
--        secondstage5_r  <= secondstage5;
--        secondstage6_r  <= secondstage6;
--        secondstage7_r  <= secondstage7;
--        secondstage8_r  <= secondstage8;
--        secondstage9_r  <= secondstage9;
--        secondstage10_r  <= secondstage10;
--        secondstage11_r <= secondstage11;
--    end if;
--end process;
    ------------------CPA--------------------------------
        
           Carry_Lookahead_INST : Carry_Lookahead
                      port map (
                              X1(0)      =>   secondstage4(0)     ,
                              X1(1)      =>   secondstage5(0)      ,
                              X1(2)      =>   secondstage6(0)    ,
                              X1(3)      =>   secondstage7(0)     ,
                              X1(4)      =>   secondstage8(0)      ,
                              X1(5)      =>   secondstage9(0)      ,
                              X1(6)      =>   secondstage10(0)      ,
                              X1(7)      =>   secondstage11(0)      ,
  
                              Y1(0)      =>   '0'    ,
                              Y1(1)      =>   secondstage5(1)    ,
                              Y1(2)      =>   secondstage6(1)    ,
                              Y1(3)      =>   secondstage7(1)  ,
                              Y1(4)      =>   secondstage8(1)   ,
                              Y1(5)      =>   secondstage9(1)   ,
                              Y1(6)      =>   secondstage10(1)    ,
                              Y1(7)      =>   secondstage11(1)    ,
        
                                                    
     Cin => '0',
    Sum => sum_sig(10 downto 3),
    carry_out => open
                                 );
  -------------------------result---------------------           
  -----------------------result-----------------------       
  --------------------result--------------------------         
  process(clk, rst)
begin
    if rst = '1' then
        Sum(10 downto 3) <= (others => '0');
        sum(1)<= '1';
        sum(2)<= '1';
  elsif rising_edge(clk) then
        Sum(0) <= first_row(0);
        sum(1)<= '1';
        sum(2)<= '1';
        Sum(10 downto 3) <= sum_sig(10 downto 3);
    end if;
end process;
            
                   
 
end Behavioral;
