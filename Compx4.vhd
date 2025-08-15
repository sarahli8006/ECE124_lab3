library ieee;
use ieee.std_logic_1164.all;

entity Compx4 is port (
	A, B	                        : in std_logic_vector(3 downto 0);
	AGTB_out, AEQB_out, ALTB_out	: out std_logic
);
end Compx4;

architecture comparator_four of Compx4 is

component Compx1 port (
	INPUT_A, INPUT_B							: in std_logic;
	output_1, output_2, output_3			: out std_logic
);
end component Compx1;

signal AGTB	: in std_logic_vector(3 downto 0);
signal AEQB	: in std_logic_vector(3 downto 0);
signal ALTB	: in std_logic_vector(3 downto 0);

begin

INST1: Compx1 port map (A(0), B(0), AGTB(0), AEQB(0), ALTB(0));
INST2: Compx1 port map (A(1), B(1), AGTB(1), AEQB(1), ALTB(1));
INST3: Compx1 port map (A(2), B(2), AGTB(2), AEQB(2), ALTB(2));
INST4: Compx1 port map (A(3), B(3), AGTB(3), AEQB(3), ALTB(3));


AGTB_OUT <= (AGBT(3) OR (AEQB(3) AND AGBT(2)) OR (AEQB(3) AND AEQB(2) AND AGTB(1)) OR (AEQB(3) AND AEQB(2) AND AEQB(1) AND AGTB(0));	-- A>B
AEQB_OUT <= ((AEQB(3) AND AEQB(2) AND AEQB(1) AND AEQB(0)); 																									-- A=B


end comparator_four;