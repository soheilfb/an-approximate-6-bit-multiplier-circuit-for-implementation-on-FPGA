-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
-- Date        : Mon Jun  9 11:38:01 2025
-- Host        : DESKTOP-DCE789E running 64-bit major release  (build 9200)
-- Command     : write_vhdl -mode funcsim -nolib -force -file
--               C:/Users/SoheilFb/Desktop/multi6bit/multi6bit.sim/sim_1/synth/func/xsim/tb_mult_6bit_top_func_synth.vhd
-- Design      : mult_6bit_top
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity KoggeStoneAdder8 is
  port (
    D : out STD_LOGIC_VECTOR ( 6 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[5]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[6]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[7]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[8]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[9]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \Sum_reg[10]\ : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
end KoggeStoneAdder8;

architecture STRUCTURE of KoggeStoneAdder8 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of P : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \Sum[5]_i_1\ : label is "soft_lutpair0";
begin
P: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(1),
      I1 => Q(0),
      O => D(0)
    );
\Sum[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E88817771777E888"
    )
        port map (
      I0 => \Sum_reg[9]\(0),
      I1 => \Sum_reg[9]\(1),
      I2 => \Sum_reg[8]\(1),
      I3 => \Sum_reg[8]\(0),
      I4 => \Sum_reg[10]\(0),
      I5 => \Sum_reg[10]\(1),
      O => D(6)
    );
\Sum[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => Q(1),
      I1 => Q(0),
      I2 => \Sum_reg[5]\(0),
      I3 => \Sum_reg[5]\(1),
      O => D(1)
    );
\Sum[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E88817771777E888"
    )
        port map (
      I0 => \Sum_reg[5]\(0),
      I1 => \Sum_reg[5]\(1),
      I2 => Q(1),
      I3 => Q(0),
      I4 => \Sum_reg[6]\(0),
      I5 => \Sum_reg[6]\(1),
      O => D(2)
    );
\Sum[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E88817771777E888"
    )
        port map (
      I0 => \Sum_reg[6]\(0),
      I1 => \Sum_reg[6]\(1),
      I2 => \Sum_reg[5]\(1),
      I3 => \Sum_reg[5]\(0),
      I4 => \Sum_reg[7]\(0),
      I5 => \Sum_reg[7]\(1),
      O => D(3)
    );
\Sum[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E88817771777E888"
    )
        port map (
      I0 => \Sum_reg[7]\(0),
      I1 => \Sum_reg[7]\(1),
      I2 => \Sum_reg[6]\(1),
      I3 => \Sum_reg[6]\(0),
      I4 => \Sum_reg[8]\(0),
      I5 => \Sum_reg[8]\(1),
      O => D(4)
    );
\Sum[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E88817771777E888"
    )
        port map (
      I0 => \Sum_reg[8]\(0),
      I1 => \Sum_reg[8]\(1),
      I2 => \Sum_reg[7]\(1),
      I3 => \Sum_reg[7]\(0),
      I4 => \Sum_reg[9]\(0),
      I5 => \Sum_reg[9]\(1),
      O => D(5)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp4to2_approx_LUT is
  port (
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    secondstage4 : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage5_r_reg[1]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage5_r_reg[1]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage5_r_reg[1]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp4to2_approx_LUT;

architecture STRUCTURE of comp4to2_approx_LUT is
  attribute box_type : string;
  attribute box_type of LUT6_2_inst : label is "PRIMITIVE";
begin
LUT6_2_inst: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"000FFFF0FF00F000"
    )
        port map (
      I0 => Q(0),
      I1 => \secondstage5_r_reg[1]\(0),
      I2 => \secondstage5_r_reg[1]_0\(0),
      I3 => \secondstage5_r_reg[1]_1\(0),
      I4 => '0',
      I5 => '0',
      O5 => D(0),
      O6 => secondstage4(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp5to2_approx is
  port (
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \first_row_r_reg[4]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage6_r_reg[1]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage6_r_reg[1]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage6_r_reg[1]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage6_r_reg[1]_2\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp5to2_approx;

architecture STRUCTURE of comp5to2_approx is
  attribute box_type : string;
  attribute box_type of LUT6_2_inst : label is "PRIMITIVE";
begin
LUT6_2_inst: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"000000000003FFFC"
    )
        port map (
      I0 => Q(0),
      I1 => \secondstage6_r_reg[1]\(0),
      I2 => \secondstage6_r_reg[1]_0\(0),
      I3 => \secondstage6_r_reg[1]_1\(0),
      I4 => \secondstage6_r_reg[1]_2\(0),
      I5 => '0',
      O5 => D(0),
      O6 => \first_row_r_reg[4]\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity comp6to2_appr1 is
  port (
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \first_row_r_reg[5]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[1]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[1]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[1]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[1]_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[1]_3\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp6to2_appr1;

architecture STRUCTURE of comp6to2_appr1 is
  attribute box_type : string;
  attribute box_type of LUT6_2_inst : label is "PRIMITIVE";
begin
LUT6_2_inst: unisim.vcomponents.LUT6_2
    generic map(
      INIT => X"99996996FFFEFEE8"
    )
        port map (
      I0 => Q(0),
      I1 => \secondstage7_r_reg[1]\(0),
      I2 => \secondstage7_r_reg[1]_0\(0),
      I3 => \secondstage7_r_reg[1]_1\(0),
      I4 => \secondstage7_r_reg[1]_2\(0),
      I5 => \secondstage7_r_reg[1]_3\(0),
      O5 => D(0),
      O6 => \first_row_r_reg[5]\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_adder_lut is
  port (
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \fifth_row_r_reg[5]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage10_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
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
      I0 => Q(0),
      I1 => \secondstage10_r_reg[0]\(0),
      I2 => cout,
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O5 => D(0),
      O6 => \fifth_row_r_reg[5]\(0)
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
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
      I0 => Q(0),
      I1 => \secondstage9_r_reg[0]\(0),
      I2 => \secondstage9_r_reg[0]_0\(0),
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
    \secondstage8_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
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
      I1 => \secondstage8_r_reg[0]\(0),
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
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage8_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage8_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
      I0 => Q(0),
      I1 => \secondstage8_r_reg[0]\(0),
      I2 => \secondstage8_r_reg[0]_0\(0),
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
    \secondstage7_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
      I1 => \secondstage7_r_reg[0]\(0),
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
    \secondstage7_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
      I1 => \secondstage7_r_reg[0]\(0),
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
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
      I0 => Q(0),
      I1 => \secondstage9_r_reg[0]\(0),
      I2 => \secondstage9_r_reg[0]_0\(0),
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
entity comp4to2_exact is
  port (
    cout : out STD_LOGIC;
    sum : out STD_LOGIC;
    carry : out STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    carry_output_inside_1 : in STD_LOGIC;
    carry_output_inside_2 : in STD_LOGIC
  );
end comp4to2_exact;

architecture STRUCTURE of comp4to2_exact is
  signal W_SUM : STD_LOGIC;
begin
FULL_ADDER_INST: entity work.full_adder_lut_7
     port map (
      Q(0) => Q(0),
      W_SUM => W_SUM,
      cout => cout,
      \secondstage9_r_reg[0]\(0) => \secondstage9_r_reg[0]\(0),
      \secondstage9_r_reg[0]_0\(0) => \secondstage9_r_reg[0]_0\(0)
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
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage8_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage8_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage7_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end comp5to2_exact;

architecture STRUCTURE of comp5to2_exact is
  signal W_SUM : STD_LOGIC;
  signal W_SUM_2 : STD_LOGIC;
begin
FULL_ADDER_INST: entity work.full_adder_lut_4
     port map (
      Q(0) => Q(0),
      W_SUM => W_SUM,
      carry_output_inside_1 => carry_output_inside_1,
      \secondstage8_r_reg[0]\(0) => \secondstage8_r_reg[0]\(0),
      \secondstage8_r_reg[0]_0\(0) => \secondstage8_r_reg[0]_0\(0)
    );
FULL_ADDER_INST_2: entity work.full_adder_lut_5
     port map (
      W_SUM => W_SUM,
      W_SUM_2 => W_SUM_2,
      carry_output_inside_2 => carry_output_inside_2,
      \secondstage7_r_reg[0]\(0) => \secondstage7_r_reg[0]\(0)
    );
FULL_ADDER_INST_3: entity work.full_adder_lut_6
     port map (
      W_SUM_2 => W_SUM_2,
      carry => carry,
      \secondstage7_r_reg[0]\(0) => \secondstage7_r_reg[0]_0\(0),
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
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage9_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \secondstage8_r_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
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
      Q(0) => Q(0),
      W_SUM => W_SUM,
      carry_output_inside_1 => carry_output_inside_1,
      \secondstage9_r_reg[0]\(0) => \secondstage9_r_reg[0]\(0),
      \secondstage9_r_reg[0]_0\(0) => \secondstage9_r_reg[0]_0\(0)
    );
FULL_ADDER_INST_2: entity work.full_adder_lut_2
     port map (
      W_SUM => W_SUM,
      W_SUM_2 => W_SUM_2,
      carry_output_inside_2 => carry_output_inside_2,
      cin_1 => cin_1,
      \secondstage8_r_reg[0]\(0) => \secondstage8_r_reg[0]\(0)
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
    D : out STD_LOGIC_VECTOR ( 8 downto 0 );
    CLK : in STD_LOGIC;
    AR : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \sixth_row_r_reg[0]_0\ : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end multi6bit;

architecture STRUCTURE of multi6bit is
  signal Carry : STD_LOGIC;
  signal \^d\ : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal Kogge_INST_n_0 : STD_LOGIC;
  signal Kogge_INST_n_1 : STD_LOGIC;
  signal Kogge_INST_n_2 : STD_LOGIC;
  signal Kogge_INST_n_3 : STD_LOGIC;
  signal Kogge_INST_n_4 : STD_LOGIC;
  signal Kogge_INST_n_5 : STD_LOGIC;
  signal \Sum[0]_i_1_n_0\ : STD_LOGIC;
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
  signal comp5to2_approx_INST2_n_0 : STD_LOGIC;
  signal comp5to2_approx_INST2_n_1 : STD_LOGIC;
  signal compressor5to2_exact_INST3_n_2 : STD_LOGIC;
  signal fifth_row : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \fifth_row_r_reg_n_0_[0]\ : STD_LOGIC;
  signal \fifth_row_r_reg_n_0_[2]\ : STD_LOGIC;
  signal \fifth_row_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \fifth_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \fifth_row_r_reg_n_0_[5]\ : STD_LOGIC;
  signal first_row : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \first_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \first_row_r_reg_n_0_[5]\ : STD_LOGIC;
  signal fourth_row : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \fourth_row_r_reg_n_0_[0]\ : STD_LOGIC;
  signal \fourth_row_r_reg_n_0_[2]\ : STD_LOGIC;
  signal \fourth_row_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \fourth_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \fourth_row_r_reg_n_0_[5]\ : STD_LOGIC;
  signal p_0_in0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal second_row : STD_LOGIC_VECTOR ( 5 downto 2 );
  signal \second_row_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \second_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \second_row_r_reg_n_0_[5]\ : STD_LOGIC;
  signal secondstage10 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage10_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage11 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal secondstage11_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage4 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal secondstage4_r : STD_LOGIC_VECTOR ( 0 to 0 );
  signal secondstage5_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage6_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage7_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage8 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage8_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage9 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal secondstage9_r : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal sixth_row : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \sixth_row_r_reg_n_0_[0]\ : STD_LOGIC;
  signal \sixth_row_r_reg_n_0_[1]\ : STD_LOGIC;
  signal \sixth_row_r_reg_n_0_[2]\ : STD_LOGIC;
  signal \sixth_row_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \sixth_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \sixth_row_r_reg_n_0_[5]\ : STD_LOGIC;
  signal sum : STD_LOGIC;
  signal third_row : STD_LOGIC_VECTOR ( 5 downto 1 );
  signal \third_row_r_reg_n_0_[2]\ : STD_LOGIC;
  signal \third_row_r_reg_n_0_[3]\ : STD_LOGIC;
  signal \third_row_r_reg_n_0_[4]\ : STD_LOGIC;
  signal \third_row_r_reg_n_0_[5]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fifth_row_r[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fifth_row_r[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fifth_row_r[3]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fifth_row_r[4]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \fifth_row_r[5]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \first_row_r[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \first_row_r[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \first_row_r[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \first_row_r[5]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \fourth_row_r[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fourth_row_r[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fourth_row_r[2]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \fourth_row_r[3]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fourth_row_r[4]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \fourth_row_r[5]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \second_row_r[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \second_row_r[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \second_row_r[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \second_row_r[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \sixth_row_r[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \sixth_row_r[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sixth_row_r[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \sixth_row_r[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \sixth_row_r[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \sixth_row_r[5]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \third_row_r[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \third_row_r[2]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \third_row_r[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \third_row_r[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \third_row_r[5]_i_1\ : label is "soft_lutpair9";
begin
  D(8 downto 0) <= \^d\(8 downto 0);
Kogge_INST: entity work.KoggeStoneAdder8
     port map (
      D(6) => Kogge_INST_n_0,
      D(5) => Kogge_INST_n_1,
      D(4) => Kogge_INST_n_2,
      D(3) => Kogge_INST_n_3,
      D(2) => Kogge_INST_n_4,
      D(1) => Kogge_INST_n_5,
      D(0) => p_0_in0_in,
      Q(1 downto 0) => secondstage5_r(1 downto 0),
      \Sum_reg[10]\(1 downto 0) => secondstage11_r(1 downto 0),
      \Sum_reg[5]\(1 downto 0) => secondstage6_r(1 downto 0),
      \Sum_reg[6]\(1 downto 0) => secondstage7_r(1 downto 0),
      \Sum_reg[7]\(1 downto 0) => secondstage8_r(1 downto 0),
      \Sum_reg[8]\(1 downto 0) => secondstage9_r(1 downto 0),
      \Sum_reg[9]\(1 downto 0) => secondstage10_r(1 downto 0)
    );
\Sum[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^d\(0),
      I1 => AR(0),
      I2 => p_1_in(0),
      O => \Sum[0]_i_1_n_0\
    );
\Sum_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      D => \Sum[0]_i_1_n_0\,
      Q => \^d\(0),
      R => '0'
    );
\Sum_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_0,
      Q => \^d\(8)
    );
\Sum_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage4_r(0),
      Q => \^d\(1)
    );
\Sum_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => p_0_in0_in,
      Q => \^d\(2)
    );
\Sum_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_5,
      Q => \^d\(3)
    );
\Sum_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_4,
      Q => \^d\(4)
    );
\Sum_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_3,
      Q => \^d\(5)
    );
\Sum_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_2,
      Q => \^d\(6)
    );
\Sum_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Kogge_INST_n_1,
      Q => \^d\(7)
    );
comp4to2_approx_INST1: entity work.comp4to2_approx_LUT
     port map (
      D(0) => Carry,
      Q(0) => X1,
      secondstage4(0) => secondstage4(0),
      \secondstage5_r_reg[1]\(0) => X2,
      \secondstage5_r_reg[1]_0\(0) => X3,
      \secondstage5_r_reg[1]_1\(0) => \fourth_row_r_reg_n_0_[0]\
    );
comp5to2_approx_INST2: entity work.comp5to2_approx
     port map (
      D(0) => comp5to2_approx_INST2_n_0,
      Q(0) => \first_row_r_reg_n_0_[4]\,
      \first_row_r_reg[4]\(0) => comp5to2_approx_INST2_n_1,
      \secondstage6_r_reg[1]\(0) => \second_row_r_reg_n_0_[3]\,
      \secondstage6_r_reg[1]_0\(0) => \third_row_r_reg_n_0_[2]\,
      \secondstage6_r_reg[1]_1\(0) => X4,
      \secondstage6_r_reg[1]_2\(0) => \fifth_row_r_reg_n_0_[0]\
    );
compressor4to2_exact2: entity work.comp4to2_exact
     port map (
      Q(0) => \fourth_row_r_reg_n_0_[5]\,
      carry => secondstage10(1),
      carry_output_inside_1 => carry_out_comp_5_bit_3,
      carry_output_inside_2 => carry_out_comp_5_bit_4,
      cout => carry_in_comp_4_bit_1,
      \secondstage9_r_reg[0]\(0) => \fifth_row_r_reg_n_0_[4]\,
      \secondstage9_r_reg[0]_0\(0) => \sixth_row_r_reg_n_0_[3]\,
      sum => secondstage9(0)
    );
compressor5to2_exact_INST3: entity work.comp5to2_exact
     port map (
      Q(0) => \second_row_r_reg_n_0_[5]\,
      carry => secondstage8(1),
      carry_output_inside_1 => carry_out_comp_5_bit_1,
      carry_output_inside_2 => carry_out_comp_5_bit_2,
      \secondstage7_r_reg[0]\(0) => \fifth_row_r_reg_n_0_[2]\,
      \secondstage7_r_reg[0]_0\(0) => \sixth_row_r_reg_n_0_[1]\,
      \secondstage8_r_reg[0]\(0) => \third_row_r_reg_n_0_[4]\,
      \secondstage8_r_reg[0]_0\(0) => \fourth_row_r_reg_n_0_[3]\,
      sum => compressor5to2_exact_INST3_n_2
    );
compressor5to2_exact_INST4: entity work.comp5to2_exact_0
     port map (
      Q(0) => \third_row_r_reg_n_0_[5]\,
      X5 => carry_out_comp_5_bit_1,
      carry => secondstage9(1),
      carry_output_inside_1 => carry_out_comp_5_bit_3,
      carry_output_inside_2 => carry_out_comp_5_bit_4,
      cin_1 => carry_out_comp_5_bit_2,
      \secondstage8_r_reg[0]\(0) => \sixth_row_r_reg_n_0_[2]\,
      \secondstage9_r_reg[0]\(0) => \fourth_row_r_reg_n_0_[4]\,
      \secondstage9_r_reg[0]_0\(0) => \fifth_row_r_reg_n_0_[3]\,
      sum => secondstage8(0)
    );
compressor6to2_one: entity work.comp6to2_appr1
     port map (
      D(0) => \^carry\,
      Q(0) => \first_row_r_reg_n_0_[5]\,
      \first_row_r_reg[5]\(0) => sum,
      \secondstage7_r_reg[1]\(0) => \second_row_r_reg_n_0_[4]\,
      \secondstage7_r_reg[1]_0\(0) => \third_row_r_reg_n_0_[3]\,
      \secondstage7_r_reg[1]_1\(0) => \fourth_row_r_reg_n_0_[2]\,
      \secondstage7_r_reg[1]_2\(0) => X5,
      \secondstage7_r_reg[1]_3\(0) => \sixth_row_r_reg_n_0_[0]\
    );
\fifth_row_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(0),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(0)
    );
\fifth_row_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(1)
    );
\fifth_row_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(2)
    );
\fifth_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(3)
    );
\fifth_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(4)
    );
\fifth_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(4),
      O => fifth_row(5)
    );
\fifth_row_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(0),
      Q => \fifth_row_r_reg_n_0_[0]\
    );
\fifth_row_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(1),
      Q => X5
    );
\fifth_row_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(2),
      Q => \fifth_row_r_reg_n_0_[2]\
    );
\fifth_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(3),
      Q => \fifth_row_r_reg_n_0_[3]\
    );
\fifth_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(4),
      Q => \fifth_row_r_reg_n_0_[4]\
    );
\fifth_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fifth_row(5),
      Q => \fifth_row_r_reg_n_0_[5]\
    );
\first_row_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(0),
      I1 => \sixth_row_r_reg[0]_0\(0),
      O => first_row(0)
    );
\first_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(0),
      O => first_row(3)
    );
\first_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(0),
      O => first_row(4)
    );
\first_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(0),
      O => first_row(5)
    );
\first_row_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => first_row(0),
      Q => p_1_in(0)
    );
\first_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => first_row(3),
      Q => X1
    );
\first_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => first_row(4),
      Q => \first_row_r_reg_n_0_[4]\
    );
\first_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => first_row(5),
      Q => \first_row_r_reg_n_0_[5]\
    );
\fourth_row_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(0),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(0)
    );
\fourth_row_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(1)
    );
\fourth_row_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(2)
    );
\fourth_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(3)
    );
\fourth_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(4)
    );
\fourth_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(3),
      O => fourth_row(5)
    );
\fourth_row_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(0),
      Q => \fourth_row_r_reg_n_0_[0]\
    );
\fourth_row_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(1),
      Q => X4
    );
\fourth_row_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(2),
      Q => \fourth_row_r_reg_n_0_[2]\
    );
\fourth_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(3),
      Q => \fourth_row_r_reg_n_0_[3]\
    );
\fourth_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(4),
      Q => \fourth_row_r_reg_n_0_[4]\
    );
\fourth_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => fourth_row(5),
      Q => \fourth_row_r_reg_n_0_[5]\
    );
full_ADDER_INST2: entity work.full_adder_lut
     port map (
      D(0) => secondstage10(0),
      Q(0) => \fifth_row_r_reg_n_0_[5]\,
      cout => carry_in_comp_4_bit_1,
      \fifth_row_r_reg[5]\(0) => secondstage11(1),
      \secondstage10_r_reg[0]\(0) => \sixth_row_r_reg_n_0_[4]\
    );
\second_row_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => \sixth_row_r_reg[0]_0\(1),
      O => second_row(2)
    );
\second_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(1),
      O => second_row(3)
    );
\second_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(1),
      O => second_row(4)
    );
\second_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(1),
      O => second_row(5)
    );
\second_row_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => second_row(2),
      Q => X2
    );
\second_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => second_row(3),
      Q => \second_row_r_reg_n_0_[3]\
    );
\second_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => second_row(4),
      Q => \second_row_r_reg_n_0_[4]\
    );
\second_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => second_row(5),
      Q => \second_row_r_reg_n_0_[5]\
    );
\secondstage10_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage10(0),
      Q => secondstage10_r(0)
    );
\secondstage10_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage10(1),
      Q => secondstage10_r(1)
    );
\secondstage11_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => \sixth_row_r_reg_n_0_[5]\,
      Q => secondstage11_r(0)
    );
\secondstage11_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage11(1),
      Q => secondstage11_r(1)
    );
\secondstage4_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage4(0),
      Q => secondstage4_r(0)
    );
\secondstage5_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => comp5to2_approx_INST2_n_1,
      Q => secondstage5_r(0)
    );
\secondstage5_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => Carry,
      Q => secondstage5_r(1)
    );
\secondstage6_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sum,
      Q => secondstage6_r(0)
    );
\secondstage6_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => comp5to2_approx_INST2_n_0,
      Q => secondstage6_r(1)
    );
\secondstage7_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => compressor5to2_exact_INST3_n_2,
      Q => secondstage7_r(0)
    );
\secondstage7_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => \^carry\,
      Q => secondstage7_r(1)
    );
\secondstage8_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage8(0),
      Q => secondstage8_r(0)
    );
\secondstage8_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage8(1),
      Q => secondstage8_r(1)
    );
\secondstage9_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage9(0),
      Q => secondstage9_r(0)
    );
\secondstage9_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => secondstage9(1),
      Q => secondstage9_r(1)
    );
\sixth_row_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(0),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(0)
    );
\sixth_row_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(1)
    );
\sixth_row_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(2)
    );
\sixth_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(3)
    );
\sixth_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(4)
    );
\sixth_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(5),
      O => sixth_row(5)
    );
\sixth_row_r_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(0),
      Q => \sixth_row_r_reg_n_0_[0]\
    );
\sixth_row_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(1),
      Q => \sixth_row_r_reg_n_0_[1]\
    );
\sixth_row_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(2),
      Q => \sixth_row_r_reg_n_0_[2]\
    );
\sixth_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(3),
      Q => \sixth_row_r_reg_n_0_[3]\
    );
\sixth_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(4),
      Q => \sixth_row_r_reg_n_0_[4]\
    );
\sixth_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => sixth_row(5),
      Q => \sixth_row_r_reg_n_0_[5]\
    );
\third_row_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \sixth_row_r_reg[0]_0\(2),
      O => third_row(1)
    );
\third_row_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => \sixth_row_r_reg[0]_0\(2),
      O => third_row(2)
    );
\third_row_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => \sixth_row_r_reg[0]_0\(2),
      O => third_row(3)
    );
\third_row_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \sixth_row_r_reg[0]_0\(2),
      O => third_row(4)
    );
\third_row_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => \sixth_row_r_reg[0]_0\(2),
      O => third_row(5)
    );
\third_row_r_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => third_row(1),
      Q => X3
    );
\third_row_r_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => third_row(2),
      Q => \third_row_r_reg_n_0_[2]\
    );
\third_row_r_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => third_row(3),
      Q => \third_row_r_reg_n_0_[3]\
    );
\third_row_r_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => third_row(4),
      Q => \third_row_r_reg_n_0_[4]\
    );
\third_row_r_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => CLK,
      CE => '1',
      CLR => AR(0),
      D => third_row(5),
      Q => \third_row_r_reg_n_0_[5]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity mult_6bit_top is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 5 downto 0 );
    B : in STD_LOGIC_VECTOR ( 5 downto 0 );
    PROD : out STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of mult_6bit_top : entity is true;
end mult_6bit_top;

architecture STRUCTURE of mult_6bit_top is
  signal A_IBUF : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal A_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal B_IBUF : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal B_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal PROD_OBUF : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal U_MULT_n_0 : STD_LOGIC;
  signal U_MULT_n_1 : STD_LOGIC;
  signal U_MULT_n_2 : STD_LOGIC;
  signal U_MULT_n_3 : STD_LOGIC;
  signal U_MULT_n_4 : STD_LOGIC;
  signal U_MULT_n_5 : STD_LOGIC;
  signal U_MULT_n_6 : STD_LOGIC;
  signal U_MULT_n_7 : STD_LOGIC;
  signal U_MULT_n_8 : STD_LOGIC;
  signal clk_IBUF : STD_LOGIC;
  signal clk_IBUF_BUFG : STD_LOGIC;
  signal rst_IBUF : STD_LOGIC;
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
\A_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(0),
      Q => A_reg(0)
    );
\A_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(1),
      Q => A_reg(1)
    );
\A_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(2),
      Q => A_reg(2)
    );
\A_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(3),
      Q => A_reg(3)
    );
\A_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(4),
      Q => A_reg(4)
    );
\A_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => A_IBUF(5),
      Q => A_reg(5)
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
\B_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(0),
      Q => B_reg(0)
    );
\B_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(1),
      Q => B_reg(1)
    );
\B_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(2),
      Q => B_reg(2)
    );
\B_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(3),
      Q => B_reg(3)
    );
\B_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(4),
      Q => B_reg(4)
    );
\B_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => B_IBUF(5),
      Q => B_reg(5)
    );
\PROD_OBUF[0]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(0),
      O => PROD(0)
    );
\PROD_OBUF[10]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(10),
      O => PROD(10)
    );
\PROD_OBUF[1]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(1),
      O => PROD(1)
    );
\PROD_OBUF[2]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(1),
      O => PROD(2)
    );
\PROD_OBUF[3]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(3),
      O => PROD(3)
    );
\PROD_OBUF[4]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(4),
      O => PROD(4)
    );
\PROD_OBUF[5]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(5),
      O => PROD(5)
    );
\PROD_OBUF[6]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(6),
      O => PROD(6)
    );
\PROD_OBUF[7]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(7),
      O => PROD(7)
    );
\PROD_OBUF[8]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(8),
      O => PROD(8)
    );
\PROD_OBUF[9]_inst\: unisim.vcomponents.OBUF
     port map (
      I => PROD_OBUF(9),
      O => PROD(9)
    );
\PROD_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_8,
      Q => PROD_OBUF(0)
    );
\PROD_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_0,
      Q => PROD_OBUF(10)
    );
\PROD_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => '1',
      Q => PROD_OBUF(1)
    );
\PROD_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_7,
      Q => PROD_OBUF(3)
    );
\PROD_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_6,
      Q => PROD_OBUF(4)
    );
\PROD_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_5,
      Q => PROD_OBUF(5)
    );
\PROD_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_4,
      Q => PROD_OBUF(6)
    );
\PROD_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_3,
      Q => PROD_OBUF(7)
    );
\PROD_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_2,
      Q => PROD_OBUF(8)
    );
\PROD_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk_IBUF_BUFG,
      CE => '1',
      CLR => rst_IBUF,
      D => U_MULT_n_1,
      Q => PROD_OBUF(9)
    );
U_MULT: entity work.multi6bit
     port map (
      AR(0) => rst_IBUF,
      CLK => clk_IBUF_BUFG,
      D(8) => U_MULT_n_0,
      D(7) => U_MULT_n_1,
      D(6) => U_MULT_n_2,
      D(5) => U_MULT_n_3,
      D(4) => U_MULT_n_4,
      D(3) => U_MULT_n_5,
      D(2) => U_MULT_n_6,
      D(1) => U_MULT_n_7,
      D(0) => U_MULT_n_8,
      Q(5 downto 0) => A_reg(5 downto 0),
      \sixth_row_r_reg[0]_0\(5 downto 0) => B_reg(5 downto 0)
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
rst_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => rst,
      O => rst_IBUF
    );
end STRUCTURE;
