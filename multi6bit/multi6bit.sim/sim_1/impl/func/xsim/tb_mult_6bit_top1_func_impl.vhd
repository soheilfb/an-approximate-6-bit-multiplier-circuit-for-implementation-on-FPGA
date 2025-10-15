-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
-- Date        : Sat Jul 12 12:31:40 2025
-- Host        : DESKTOP-DCE789E running 64-bit major release  (build 9200)
-- Command     : write_vhdl -mode funcsim -nolib -force -file
--               C:/Users/SoheilFb/Desktop/multi6bit/multi6bit.sim/sim_1/impl/func/xsim/tb_mult_6bit_top1_func_impl.vhd
-- Design      : multi6bit
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity CLA_4bit is
  port (
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    sum : out STD_LOGIC_VECTOR ( 3 downto 0 );
    X1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Y1 : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
end CLA_4bit;

architecture STRUCTURE of CLA_4bit is
  signal NLW_carry_chain_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_carry_chain_O_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute OPT_MODIFIED : string;
  attribute OPT_MODIFIED of carry_chain : label is "PROPCONST ";
  attribute box_type : string;
  attribute box_type of carry_chain : label is "PRIMITIVE";
begin
  sum(0) <= 'Z';
carry_chain: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => CO(0),
      CO(2 downto 0) => NLW_carry_chain_CO_UNCONNECTED(2 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => X1(3 downto 0),
      O(3 downto 1) => sum(3 downto 1),
      O(0) => NLW_carry_chain_O_UNCONNECTED(0),
      S(3 downto 1) => Y1(2 downto 0),
      S(0) => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity CLA_4bit_9 is
  port (
    sum : out STD_LOGIC_VECTOR ( 3 downto 0 );
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    X1 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    Y1 : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of CLA_4bit_9 : entity is "CLA_4bit";
end CLA_4bit_9;

architecture STRUCTURE of CLA_4bit_9 is
  signal NLW_carry_chain_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute OPT_MODIFIED : string;
  attribute OPT_MODIFIED of carry_chain : label is "SWEEP ";
  attribute box_type : string;
  attribute box_type of carry_chain : label is "PRIMITIVE";
begin
carry_chain: unisim.vcomponents.CARRY4
     port map (
      CI => CO(0),
      CO(3 downto 0) => NLW_carry_chain_CO_UNCONNECTED(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => X1(3 downto 0),
      O(3 downto 0) => sum(3 downto 0),
      S(3 downto 0) => Y1(3 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp4to2_approx is
  port (
    Carry : out STD_LOGIC;
    Sum : out STD_LOGIC;
    first_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    second_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp4to2_approx;

architecture STRUCTURE of comp4to2_approx is
  attribute OPT_MODIFIED : string;
  attribute OPT_MODIFIED of CARRY_LUT : label is "RETARGET ";
  attribute box_type : string;
  attribute box_type of CARRY_LUT : label is "PRIMITIVE";
  attribute OPT_MODIFIED of SUM_LUT : label is "RETARGET ";
  attribute box_type of SUM_LUT : label is "PRIMITIVE";
begin
CARRY_LUT: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FD78"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      O => Carry
    );
SUM_LUT: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9996"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      O => Sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp5to2_approx is
  port (
    carry : out STD_LOGIC;
    sum : out STD_LOGIC;
    first_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    second_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp5to2_approx;

architecture STRUCTURE of comp5to2_approx is
  attribute OPT_MODIFIED : string;
  attribute OPT_MODIFIED of CARRY_LUT : label is "RETARGET ";
  attribute box_type : string;
  attribute box_type of CARRY_LUT : label is "PRIMITIVE";
  attribute OPT_MODIFIED of SUM_LUT : label is "RETARGET ";
  attribute box_type of SUM_LUT : label is "PRIMITIVE";
begin
CARRY_LUT: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88888878"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      I4 => fifth_row(0),
      O => carry
    );
SUM_LUT: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      I4 => fifth_row(0),
      O => sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp6to2_appr1 is
  port (
    carry : out STD_LOGIC;
    sum : out STD_LOGIC;
    first_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    second_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp6to2_appr1;

architecture STRUCTURE of comp6to2_appr1 is
  attribute box_type : string;
  attribute box_type of CARRY_LUT : label is "PRIMITIVE";
  attribute box_type of SUM_LUT : label is "PRIMITIVE";
begin
CARRY_LUT: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFEFEE8"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      I4 => fifth_row(0),
      I5 => sixth_row(0),
      O => carry
    );
SUM_LUT: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6900990096FF6"
    )
        port map (
      I0 => first_row(0),
      I1 => second_row(0),
      I2 => third_row(0),
      I3 => fourth_row(0),
      I4 => fifth_row(0),
      I5 => sixth_row(0),
      O => sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut is
  port (
    X1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    Y1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    cout : in STD_LOGIC
  );
end full_adder_lut;

architecture STRUCTURE of full_adder_lut is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => fifth_row(0),
      I1 => sixth_row(0),
      I2 => cout,
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => X1(0),
      O6 => Y1(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_1 is
  port (
    W_SUM : out STD_LOGIC;
    carry_output_inside_1 : out STD_LOGIC;
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_1 : entity is "full_adder_lut";
end full_adder_lut_1;

architecture STRUCTURE of full_adder_lut_1 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => third_row(0),
      I1 => fourth_row(0),
      I2 => fifth_row(0),
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => W_SUM,
      O6 => carry_output_inside_1
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_2 is
  port (
    W_SUM_2 : out STD_LOGIC;
    carry_output_inside_2 : out STD_LOGIC;
    W_SUM : in STD_LOGIC;
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    cin_1 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_2 : entity is "full_adder_lut";
end full_adder_lut_2;

architecture STRUCTURE of full_adder_lut_2 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => W_SUM,
      I1 => sixth_row(0),
      I2 => cin_1,
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => W_SUM_2,
      O6 => carry_output_inside_2
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_3 is
  port (
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    W_SUM_2 : in STD_LOGIC;
    X5 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_3 : entity is "full_adder_lut";
end full_adder_lut_3;

architecture STRUCTURE of full_adder_lut_3 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => W_SUM_2,
      I1 => X5,
      I2 => '0',
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => sum,
      O6 => carry
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_4 is
  port (
    W_SUM : out STD_LOGIC;
    carry_output_inside_1 : out STD_LOGIC;
    second_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_4 : entity is "full_adder_lut";
end full_adder_lut_4;

architecture STRUCTURE of full_adder_lut_4 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => second_row(0),
      I1 => third_row(0),
      I2 => fourth_row(0),
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => W_SUM,
      O6 => carry_output_inside_1
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_5 is
  port (
    W_SUM_2 : out STD_LOGIC;
    carry_output_inside_2 : out STD_LOGIC;
    W_SUM : in STD_LOGIC;
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_5 : entity is "full_adder_lut";
end full_adder_lut_5;

architecture STRUCTURE of full_adder_lut_5 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => W_SUM,
      I1 => fifth_row(0),
      I2 => '0',
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => W_SUM_2,
      O6 => carry_output_inside_2
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_6 is
  port (
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    W_SUM_2 : in STD_LOGIC;
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_6 : entity is "full_adder_lut";
end full_adder_lut_6;

architecture STRUCTURE of full_adder_lut_6 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => W_SUM_2,
      I1 => sixth_row(0),
      I2 => '0',
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => sum,
      O6 => carry
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_7 is
  port (
    W_SUM : out STD_LOGIC;
    cout : out STD_LOGIC;
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_7 : entity is "full_adder_lut";
end full_adder_lut_7;

architecture STRUCTURE of full_adder_lut_7 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => fourth_row(0),
      I1 => fifth_row(0),
      I2 => sixth_row(0),
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => W_SUM,
      O6 => cout
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut_8 is
  port (
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    W_SUM : in STD_LOGIC;
    carry_output_inside_1 : in STD_LOGIC;
    carry_output_inside_2 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_adder_lut_8 : entity is "full_adder_lut";
end full_adder_lut_8;

architecture STRUCTURE of full_adder_lut_8 is
  attribute box_type : string;
  attribute box_type of FA_LUT : label is "PRIMITIVE";
begin
FA_LUT: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"E8E8E8E896969696"
    )
        port map (
      I0 => W_SUM,
      I1 => carry_output_inside_1,
      I2 => carry_output_inside_2,
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => sum,
      O6 => carry
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity Carry_Lookahead is
  port (
    sum : out STD_LOGIC_VECTOR ( 7 downto 0 );
    X1 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Y1 : in STD_LOGIC_VECTOR ( 6 downto 0 )
  );
end Carry_Lookahead;

architecture STRUCTURE of Carry_Lookahead is
  signal carry_internal : STD_LOGIC;
  signal NLW_CLA_1_sum_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
begin
  sum(0) <= 'Z';
CLA_1: entity work.CLA_4bit
     port map (
      CO(0) => carry_internal,
      X1(3 downto 0) => X1(3 downto 0),
      Y1(2 downto 0) => Y1(2 downto 0),
      sum(3 downto 1) => sum(3 downto 1),
      sum(0) => NLW_CLA_1_sum_UNCONNECTED(0)
    );
CLA_2: entity work.CLA_4bit_9
     port map (
      CO(0) => carry_internal,
      X1(3 downto 0) => X1(7 downto 4),
      Y1(3 downto 0) => Y1(6 downto 3),
      sum(3 downto 0) => sum(7 downto 4)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp4to2_exact is
  port (
    cout : out STD_LOGIC;
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    carry_output_inside_1 : in STD_LOGIC;
    carry_output_inside_2 : in STD_LOGIC
  );
end comp4to2_exact;

architecture STRUCTURE of comp4to2_exact is
  signal W_SUM : STD_LOGIC;
begin
FULL_ADDER_INST: entity work.full_adder_lut_7
     port map (
      W_SUM => W_SUM,
      cout => cout,
      fifth_row(0) => fifth_row(0),
      fourth_row(0) => fourth_row(0),
      sixth_row(0) => sixth_row(0)
    );
FULL_ADDER_INST_2: entity work.full_adder_lut_8
     port map (
      W_SUM => W_SUM,
      carry => carry,
      carry_output_inside_1 => carry_output_inside_1,
      carry_output_inside_2 => carry_output_inside_2,
      sum => sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp5to2_exact is
  port (
    carry_output_inside_1 : out STD_LOGIC;
    carry_output_inside_2 : out STD_LOGIC;
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    second_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp5to2_exact;

architecture STRUCTURE of comp5to2_exact is
  signal W_SUM : STD_LOGIC;
  signal W_SUM_2 : STD_LOGIC;
begin
FULL_ADDER_INST: entity work.full_adder_lut_4
     port map (
      W_SUM => W_SUM,
      carry_output_inside_1 => carry_output_inside_1,
      fourth_row(0) => fourth_row(0),
      second_row(0) => second_row(0),
      third_row(0) => third_row(0)
    );
FULL_ADDER_INST_2: entity work.full_adder_lut_5
     port map (
      W_SUM => W_SUM,
      W_SUM_2 => W_SUM_2,
      carry_output_inside_2 => carry_output_inside_2,
      fifth_row(0) => fifth_row(0)
    );
FULL_ADDER_INST_3: entity work.full_adder_lut_6
     port map (
      W_SUM_2 => W_SUM_2,
      carry => carry,
      sixth_row(0) => sixth_row(0),
      sum => sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp5to2_exact_0 is
  port (
    carry_output_inside_1 : out STD_LOGIC;
    carry_output_inside_2 : out STD_LOGIC;
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    third_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fourth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    fifth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    sixth_row : in STD_LOGIC_VECTOR ( 0 to 0 );
    cin_1 : in STD_LOGIC;
    X5 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of comp5to2_exact_0 : entity is "comp5to2_exact";
end comp5to2_exact_0;

architecture STRUCTURE of comp5to2_exact_0 is
  signal W_SUM : STD_LOGIC;
  signal W_SUM_2 : STD_LOGIC;
begin
FULL_ADDER_INST: entity work.full_adder_lut_1
     port map (
      W_SUM => W_SUM,
      carry_output_inside_1 => carry_output_inside_1,
      fifth_row(0) => fifth_row(0),
      fourth_row(0) => fourth_row(0),
      third_row(0) => third_row(0)
    );
FULL_ADDER_INST_2: entity work.full_adder_lut_2
     port map (
      W_SUM => W_SUM,
      W_SUM_2 => W_SUM_2,
      carry_output_inside_2 => carry_output_inside_2,
      cin_1 => cin_1,
      sixth_row(0) => sixth_row(0)
    );
FULL_ADDER_INST_3: entity work.full_adder_lut_3
     port map (
      W_SUM_2 => W_SUM_2,
      X5 => X5,
      carry => carry,
      sum => sum
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity multi6bit is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 5 downto 0 );
    B : in STD_LOGIC_VECTOR ( 5 downto 0 );
    Sum : out STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of multi6bit : entity is true;
  attribute ECO_CHECKSUM : string;
  attribute ECO_CHECKSUM of multi6bit : entity is "cd21f292";
end multi6bit;

architecture STRUCTURE of multi6bit is
  signal A_IBUF : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal B_IBUF : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal Carry : STD_LOGIC;
  signal Sum_OBUF : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal X1 : STD_LOGIC;
  signal X2 : STD_LOGIC;
  signal X3 : STD_LOGIC;
  signal X4 : STD_LOGIC;
  signal X5 : STD_LOGIC;
  signal \^carry\ : STD_LOGIC;
  signal carry_in_comp_4_bit_1 : STD_LOGIC;
  signal carry_out_comp_5_bit_1 : STD_LOGIC;
  signal carry_out_comp_5_bit_2 : STD_LOGIC;
  signal carry_out_comp_5_bit_3 : STD_LOGIC;
  signal carry_out_comp_5_bit_4 : STD_LOGIC;
  signal clk_IBUF : STD_LOGIC;
  signal clk_IBUF_BUFG : STD_LOGIC;
  signal \fifth_row[0]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row[1]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row[4]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row[5]_i_1_n_0\ : STD_LOGIC;
  signal \fifth_row_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifth_row_reg_n_0_[2]\ : STD_LOGIC;
  signal \fifth_row_reg_n_0_[3]\ : STD_LOGIC;
  signal \fifth_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \fifth_row_reg_n_0_[5]\ : STD_LOGIC;
  signal \first_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \first_row_reg_n_0_[5]\ : STD_LOGIC;
  signal \fourth_row[0]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row[1]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row[4]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row[5]_i_1_n_0\ : STD_LOGIC;
  signal \fourth_row_reg_n_0_[0]\ : STD_LOGIC;
  signal \fourth_row_reg_n_0_[2]\ : STD_LOGIC;
  signal \fourth_row_reg_n_0_[3]\ : STD_LOGIC;
  signal \fourth_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \fourth_row_reg_n_0_[5]\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_7_out : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal rst_IBUF : STD_LOGIC;
  signal \second_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \second_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \second_row[4]_i_1_n_0\ : STD_LOGIC;
  signal \second_row[5]_i_1_n_0\ : STD_LOGIC;
  signal \second_row_reg_n_0_[3]\ : STD_LOGIC;
  signal \second_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \second_row_reg_n_0_[5]\ : STD_LOGIC;
  signal secondstage10_0 : STD_LOGIC;
  signal secondstage10_1 : STD_LOGIC;
  signal secondstage11_0 : STD_LOGIC;
  signal secondstage11_1 : STD_LOGIC;
  signal secondstage4 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal secondstage6_0 : STD_LOGIC;
  signal secondstage7_0 : STD_LOGIC;
  signal secondstage7_1 : STD_LOGIC;
  signal secondstage8_0 : STD_LOGIC;
  signal secondstage8_1 : STD_LOGIC;
  signal secondstage9_0 : STD_LOGIC;
  signal secondstage9_1 : STD_LOGIC;
  signal \sixth_row[0]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row[1]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row[4]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row[5]_i_1_n_0\ : STD_LOGIC;
  signal \sixth_row_reg_n_0_[0]\ : STD_LOGIC;
  signal \sixth_row_reg_n_0_[1]\ : STD_LOGIC;
  signal \sixth_row_reg_n_0_[2]\ : STD_LOGIC;
  signal \sixth_row_reg_n_0_[3]\ : STD_LOGIC;
  signal \sixth_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \^sum\ : STD_LOGIC;
  signal sum_sig : STD_LOGIC_VECTOR ( 10 downto 3 );
  signal \third_row[1]_i_1_n_0\ : STD_LOGIC;
  signal \third_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \third_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \third_row[4]_i_1_n_0\ : STD_LOGIC;
  signal \third_row[5]_i_1_n_0\ : STD_LOGIC;
  signal \third_row_reg_n_0_[2]\ : STD_LOGIC;
  signal \third_row_reg_n_0_[3]\ : STD_LOGIC;
  signal \third_row_reg_n_0_[4]\ : STD_LOGIC;
  signal \third_row_reg_n_0_[5]\ : STD_LOGIC;
  signal NLW_Carry_Lookahead_INST_sum_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute OPT_MODIFIED : string;
  attribute OPT_MODIFIED of \Sum_OBUF[3]_inst\ : label is "PROPCONST ";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fifth_row[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \fifth_row[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fifth_row[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fifth_row[4]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fifth_row[5]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \first_row[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \first_row[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \first_row[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \first_row[5]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \fourth_row[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \fourth_row[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fourth_row[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \fourth_row[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fourth_row[4]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fourth_row[5]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \second_row[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \second_row[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \second_row[4]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \second_row[5]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \sixth_row[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \sixth_row[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \sixth_row[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sixth_row[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \sixth_row[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \sixth_row[5]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \third_row[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \third_row[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \third_row[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \third_row[4]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \third_row[5]_i_1\ : label is "soft_lutpair8";
begin
\A_IBUF[0]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(0),
      O => A_IBUF(0)
    );
\A_IBUF[1]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(1),
      O => A_IBUF(1)
    );
\A_IBUF[2]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(2),
      O => A_IBUF(2)
    );
\A_IBUF[3]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(3),
      O => A_IBUF(3)
    );
\A_IBUF[4]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(4),
      O => A_IBUF(4)
    );
\A_IBUF[5]_inst\: unisim.vcomponents.IBUF
     port map (
      I => A(5),
      O => A_IBUF(5)
    );
\B_IBUF[0]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(0),
      O => B_IBUF(0)
    );
\B_IBUF[1]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(1),
      O => B_IBUF(1)
    );
\B_IBUF[2]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(2),
      O => B_IBUF(2)
    );
\B_IBUF[3]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(3),
      O => B_IBUF(3)
    );
\B_IBUF[4]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(4),
      O => B_IBUF(4)
    );
\B_IBUF[5]_inst\: unisim.vcomponents.IBUF
     port map (
      I => B(5),
      O => B_IBUF(5)
    );
Carry_Lookahead_INST: entity work.Carry_Lookahead
     port map (
      X1(7) => secondstage11_0,
      X1(6) => secondstage10_0,
      X1(5) => secondstage9_0,
      X1(4) => secondstage8_0,
      X1(3) => secondstage7_0,
      X1(2) => secondstage6_0,
      X1(1) => \^sum\,
      X1(0) => secondstage4(0),
      Y1(6) => secondstage11_1,
      Y1(5) => secondstage10_1,
      Y1(4) => secondstage9_1,
      Y1(3) => secondstage8_1,
      Y1(2) => secondstage7_1,
      Y1(1) => \^carry\,
      Y1(0) => Carry,
      sum(7 downto 1) => sum_sig(10 downto 4),
      sum(0) => NLW_Carry_Lookahead_INST_sum_UNCONNECTED(0)
    );
\Sum[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_IBUF,
      O => p_0_in(0)
    );
\Sum_OBUF[0]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(0),
      O => Sum(0)
    );
\Sum_OBUF[10]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(10),
      O => Sum(10)
    );
\Sum_OBUF[1]_inst\: unisim.vcomponents.OBUF
     port map (
      I => '1',
      O => Sum(1)
    );
\Sum_OBUF[2]_inst\: unisim.vcomponents.OBUF
     port map (
      I => '1',
      O => Sum(2)
    );
\Sum_OBUF[3]_inst\: unisim.vcomponents.OBUF
     port map (
      I => '0',
      O => Sum(3)
    );
\Sum_OBUF[4]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(4),
      O => Sum(4)
    );
\Sum_OBUF[5]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(5),
      O => Sum(5)
    );
\Sum_OBUF[6]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(6),
      O => Sum(6)
    );
\Sum_OBUF[7]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(7),
      O => Sum(7)
    );
\Sum_OBUF[8]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(8),
      O => Sum(8)
    );
\Sum_OBUF[9]_inst\: unisim.vcomponents.OBUF
     port map (
      I => Sum_OBUF(9),
      O => Sum(9)
    );
\Sum_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => p_0_in(0),
      D => p_1_in(0),
      Q => Sum_OBUF(0),
      R => '0'
    );
\Sum_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(10),
      Q => Sum_OBUF(10)
    );
\Sum_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(4),
      Q => Sum_OBUF(4)
    );
\Sum_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(5),
      Q => Sum_OBUF(5)
    );
\Sum_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(6),
      Q => Sum_OBUF(6)
    );
\Sum_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(7),
      Q => Sum_OBUF(7)
    );
\Sum_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(8),
      Q => Sum_OBUF(8)
    );
\Sum_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => sum_sig(9),
      Q => Sum_OBUF(9)
    );
clk_IBUF_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => clk_IBUF,
      O => clk_IBUF_BUFG
    );
clk_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => clk,
      O => clk_IBUF
    );
comp4to2_approx_INST1: entity work.comp4to2_approx
     port map (
      Carry => Carry,
      Sum => secondstage4(0),
      first_row(0) => X1,
      fourth_row(0) => \fourth_row_reg_n_0_[0]\,
      second_row(0) => X2,
      third_row(0) => X3
    );
comp5to2_approx_INST2: entity work.comp5to2_approx
     port map (
      carry => \^carry\,
      fifth_row(0) => \fifth_row_reg_n_0_[0]\,
      first_row(0) => \first_row_reg_n_0_[4]\,
      fourth_row(0) => X4,
      second_row(0) => \second_row_reg_n_0_[3]\,
      sum => \^sum\,
      third_row(0) => \third_row_reg_n_0_[2]\
    );
compressor4to2_exact2: entity work.comp4to2_exact
     port map (
      carry => secondstage10_1,
      carry_output_inside_1 => carry_out_comp_5_bit_3,
      carry_output_inside_2 => carry_out_comp_5_bit_4,
      cout => carry_in_comp_4_bit_1,
      fifth_row(0) => \fifth_row_reg_n_0_[4]\,
      fourth_row(0) => \fourth_row_reg_n_0_[5]\,
      sixth_row(0) => \sixth_row_reg_n_0_[3]\,
      sum => secondstage9_0
    );
compressor5to2_exact_INST3: entity work.comp5to2_exact
     port map (
      carry => secondstage8_1,
      carry_output_inside_1 => carry_out_comp_5_bit_1,
      carry_output_inside_2 => carry_out_comp_5_bit_2,
      fifth_row(0) => \fifth_row_reg_n_0_[2]\,
      fourth_row(0) => \fourth_row_reg_n_0_[3]\,
      second_row(0) => \second_row_reg_n_0_[5]\,
      sixth_row(0) => \sixth_row_reg_n_0_[1]\,
      sum => secondstage7_0,
      third_row(0) => \third_row_reg_n_0_[4]\
    );
compressor5to2_exact_INST4: entity work.comp5to2_exact_0
     port map (
      X5 => carry_out_comp_5_bit_1,
      carry => secondstage9_1,
      carry_output_inside_1 => carry_out_comp_5_bit_3,
      carry_output_inside_2 => carry_out_comp_5_bit_4,
      cin_1 => carry_out_comp_5_bit_2,
      fifth_row(0) => \fifth_row_reg_n_0_[3]\,
      fourth_row(0) => \fourth_row_reg_n_0_[4]\,
      sixth_row(0) => \sixth_row_reg_n_0_[2]\,
      sum => secondstage8_0,
      third_row(0) => \third_row_reg_n_0_[5]\
    );
compressor6to2_one: entity work.comp6to2_appr1
     port map (
      carry => secondstage7_1,
      fifth_row(0) => X5,
      first_row(0) => \first_row_reg_n_0_[5]\,
      fourth_row(0) => \fourth_row_reg_n_0_[2]\,
      second_row(0) => \second_row_reg_n_0_[4]\,
      sixth_row(0) => \sixth_row_reg_n_0_[0]\,
      sum => secondstage6_0,
      third_row(0) => \third_row_reg_n_0_[3]\
    );
\fifth_row[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(0),
      I1 => B_IBUF(4),
      O => \fifth_row[0]_i_1_n_0\
    );
\fifth_row[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(1),
      I1 => B_IBUF(4),
      O => \fifth_row[1]_i_1_n_0\
    );
\fifth_row[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(2),
      I1 => B_IBUF(4),
      O => \fifth_row[2]_i_1_n_0\
    );
\fifth_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(4),
      O => \fifth_row[3]_i_1_n_0\
    );
\fifth_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(4),
      O => \fifth_row[4]_i_1_n_0\
    );
\fifth_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(4),
      O => \fifth_row[5]_i_1_n_0\
    );
\fifth_row_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[0]_i_1_n_0\,
      Q => \fifth_row_reg_n_0_[0]\
    );
\fifth_row_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[1]_i_1_n_0\,
      Q => X5
    );
\fifth_row_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[2]_i_1_n_0\,
      Q => \fifth_row_reg_n_0_[2]\
    );
\fifth_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[3]_i_1_n_0\,
      Q => \fifth_row_reg_n_0_[3]\
    );
\fifth_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[4]_i_1_n_0\,
      Q => \fifth_row_reg_n_0_[4]\
    );
\fifth_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fifth_row[5]_i_1_n_0\,
      Q => \fifth_row_reg_n_0_[5]\
    );
\first_row[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(0),
      I1 => B_IBUF(0),
      O => p_7_out(0)
    );
\first_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(0),
      O => p_7_out(3)
    );
\first_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(0),
      O => p_7_out(4)
    );
\first_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(0),
      O => p_7_out(5)
    );
\first_row_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => p_7_out(0),
      Q => p_1_in(0)
    );
\first_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => p_7_out(3),
      Q => X1
    );
\first_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => p_7_out(4),
      Q => \first_row_reg_n_0_[4]\
    );
\first_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => p_7_out(5),
      Q => \first_row_reg_n_0_[5]\
    );
\fourth_row[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(0),
      I1 => B_IBUF(3),
      O => \fourth_row[0]_i_1_n_0\
    );
\fourth_row[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(1),
      I1 => B_IBUF(3),
      O => \fourth_row[1]_i_1_n_0\
    );
\fourth_row[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(2),
      I1 => B_IBUF(3),
      O => \fourth_row[2]_i_1_n_0\
    );
\fourth_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(3),
      O => \fourth_row[3]_i_1_n_0\
    );
\fourth_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(3),
      O => \fourth_row[4]_i_1_n_0\
    );
\fourth_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(3),
      O => \fourth_row[5]_i_1_n_0\
    );
\fourth_row_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[0]_i_1_n_0\,
      Q => \fourth_row_reg_n_0_[0]\
    );
\fourth_row_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[1]_i_1_n_0\,
      Q => X4
    );
\fourth_row_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[2]_i_1_n_0\,
      Q => \fourth_row_reg_n_0_[2]\
    );
\fourth_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[3]_i_1_n_0\,
      Q => \fourth_row_reg_n_0_[3]\
    );
\fourth_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[4]_i_1_n_0\,
      Q => \fourth_row_reg_n_0_[4]\
    );
\fourth_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \fourth_row[5]_i_1_n_0\,
      Q => \fourth_row_reg_n_0_[5]\
    );
full_ADDER_INST2: entity work.full_adder_lut
     port map (
      X1(0) => secondstage10_0,
      Y1(0) => secondstage11_1,
      cout => carry_in_comp_4_bit_1,
      fifth_row(0) => \fifth_row_reg_n_0_[5]\,
      sixth_row(0) => \sixth_row_reg_n_0_[4]\
    );
rst_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => rst,
      O => rst_IBUF
    );
\second_row[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(2),
      I1 => B_IBUF(1),
      O => \second_row[2]_i_1_n_0\
    );
\second_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(1),
      O => \second_row[3]_i_1_n_0\
    );
\second_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(1),
      O => \second_row[4]_i_1_n_0\
    );
\second_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(1),
      O => \second_row[5]_i_1_n_0\
    );
\second_row_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \second_row[2]_i_1_n_0\,
      Q => X2
    );
\second_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \second_row[3]_i_1_n_0\,
      Q => \second_row_reg_n_0_[3]\
    );
\second_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \second_row[4]_i_1_n_0\,
      Q => \second_row_reg_n_0_[4]\
    );
\second_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \second_row[5]_i_1_n_0\,
      Q => \second_row_reg_n_0_[5]\
    );
\sixth_row[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(0),
      I1 => B_IBUF(5),
      O => \sixth_row[0]_i_1_n_0\
    );
\sixth_row[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(1),
      I1 => B_IBUF(5),
      O => \sixth_row[1]_i_1_n_0\
    );
\sixth_row[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(2),
      I1 => B_IBUF(5),
      O => \sixth_row[2]_i_1_n_0\
    );
\sixth_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(5),
      O => \sixth_row[3]_i_1_n_0\
    );
\sixth_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(5),
      O => \sixth_row[4]_i_1_n_0\
    );
\sixth_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(5),
      O => \sixth_row[5]_i_1_n_0\
    );
\sixth_row_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[0]_i_1_n_0\,
      Q => \sixth_row_reg_n_0_[0]\
    );
\sixth_row_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[1]_i_1_n_0\,
      Q => \sixth_row_reg_n_0_[1]\
    );
\sixth_row_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[2]_i_1_n_0\,
      Q => \sixth_row_reg_n_0_[2]\
    );
\sixth_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[3]_i_1_n_0\,
      Q => \sixth_row_reg_n_0_[3]\
    );
\sixth_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[4]_i_1_n_0\,
      Q => \sixth_row_reg_n_0_[4]\
    );
\sixth_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \sixth_row[5]_i_1_n_0\,
      Q => secondstage11_0
    );
\third_row[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(1),
      I1 => B_IBUF(2),
      O => \third_row[1]_i_1_n_0\
    );
\third_row[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(2),
      I1 => B_IBUF(2),
      O => \third_row[2]_i_1_n_0\
    );
\third_row[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(3),
      I1 => B_IBUF(2),
      O => \third_row[3]_i_1_n_0\
    );
\third_row[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(4),
      I1 => B_IBUF(2),
      O => \third_row[4]_i_1_n_0\
    );
\third_row[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => A_IBUF(5),
      I1 => B_IBUF(2),
      O => \third_row[5]_i_1_n_0\
    );
\third_row_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \third_row[1]_i_1_n_0\,
      Q => X3
    );
\third_row_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \third_row[2]_i_1_n_0\,
      Q => \third_row_reg_n_0_[2]\
    );
\third_row_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \third_row[3]_i_1_n_0\,
      Q => \third_row_reg_n_0_[3]\
    );
\third_row_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \third_row[4]_i_1_n_0\,
      Q => \third_row_reg_n_0_[4]\
    );
\third_row_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => \third_row[5]_i_1_n_0\,
      Q => \third_row_reg_n_0_[5]\
    );
end STRUCTURE;
