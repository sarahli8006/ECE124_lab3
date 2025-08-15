library ieee;
use ieee.std_logic_1164.all;

entity Compx1 is port(
	INPUT_A, INPUT_B							: in std_logic;
	output_1, output_2, output_3			: out std_logic

);

end Compx1;

architecture comparator of Compx1 is

begin
output_1 <= ((NOT INPUT_B) AND (INPUT_A); 	-- A>B

output_2 <= ((INPUT_A) XNOR (INPUT_B));		-- A=B

output_3 <= ((NOT INPUT_A) AND (INPUT_B));	-- A<B




end comparator;