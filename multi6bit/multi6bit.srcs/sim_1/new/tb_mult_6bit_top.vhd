library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_mult_6bit_top is
end tb_mult_6bit_top;

architecture Behavioral of tb_mult_6bit_top is

    -- Component Declaration
    component mult_6bit_top is
        Port (
            clk   : in  std_logic;
            rst   : in  std_logic;
            A     : in  std_logic_vector(5 downto 0);
            B     : in  std_logic_vector(5 downto 0);
            PROD  : out std_logic_vector(10 downto 0)
        );
    end component;

    -- Internal signals
    signal clk   : std_logic := '0';
    signal rst   : std_logic := '1';
    signal A     : std_logic_vector(5 downto 0) := (others => '0');
    signal B     : std_logic_vector(5 downto 0) := (others => '0');
    signal PROD  : std_logic_vector(10 downto 0);

    constant clk_period : time := 10 ns;

    -- Sample Inputs Array
    type input_array is array (0 to 999) of std_logic_vector(11 downto 0); -- 6 bits A + 6 bits B
    signal samples : input_array := (
        -- Manually include edge and interesting values
        0 => "000000000000",  -- A=0, B=0
        1 => "000000111111",  -- A=0, B=63
        2 => "111111000000",  -- A=63, B=0
        3 => "111111111111",  -- A=63, B=63
        4 => "000001000001",  -- A=1, B=1
        5 => "100000100000",  -- A=32, B=32
        6 => "001100110011",  -- A=12, B=12
        7 => "010101010101",  -- A=21, B=21
        8 => "000111111000",  -- A=7, B=56
        9 => "111000000111",  -- A=56, B=7

        -- Fill remaining with systematic pattern
        others => std_logic_vector(to_unsigned((now / clk_period) mod 64, 6)) & std_logic_vector(to_unsigned((now / clk_period * 7) mod 64, 6))
    );

begin

    -- Clock process
    clk_process : process
    begin
        while now < 10000 us loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    -- Instantiate the Unit Under Test (UUT)
    uut: mult_6bit_top
        port map (
            clk  => clk,
            rst  => rst,
            A    => A,
            B    => B,
            PROD => PROD
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Reset pulse
        wait for 20 ns;
        rst <= '0';

        -- Apply 1000 inputs, 1 per clock
        for i in 0 to 999 loop
            A <= samples(i)(11 downto 6);
            B <= samples(i)(5 downto 0);
            wait for clk_period;
        end loop;

        wait;
    end process;

end Behavioral;
