library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_mult_6bit_top1 is
end tb_mult_6bit_top1;

architecture Behavioral of tb_mult_6bit_top1 is
 component multi6bit
      Port (
          clk   : in  std_logic;
          rst   : in  std_logic;
          A     : in  std_logic_vector(5 downto 0);
          B     : in  std_logic_vector(5 downto 0);
          Sum  : out std_logic_vector(10 downto 0)
      );
  end component;

  signal clk: std_logic;
  signal rst: std_logic;
  signal A: std_logic_vector(5 downto 0);
  signal B: std_logic_vector(5 downto 0);
  signal PROD: std_logic_vector(10 downto 0) ;

  constant clock_period: time := 10 ns;
  signal stop_the_clock: boolean;

begin

  uut: multi6bit port map ( clk  => clk,
                                rst  => rst,
                                A    => A,
                                B    => B,
                                Sum => PROD );


  stimulus: process
  begin
    rst <= '1';
    wait for 5 ns;
    rst <= '0';
    wait for 5 ns;

    -- 1000 
    for i in 0 to 999 loop
      A <= std_logic_vector(to_unsigned(i mod 64, 6));       
      B <= std_logic_vector(to_unsigned((999 - i) mod 64, 6)); 
      wait for 10 ns;   
    end loop;

    stop_the_clock <= true;
    wait;
  end process;

  clocking: process
  begin
    clk <= '0';
    wait for 5 ns;
    while not stop_the_clock loop
      clk <= '1';
      wait for 5 ns;
      clk <= '0';
      wait for 5 ns;
    end loop;
    wait;
  end process;

end Behavioral;
