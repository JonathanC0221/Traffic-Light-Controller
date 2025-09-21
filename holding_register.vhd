library ieee;
use ieee.std_logic_1164.all;


entity holding_register is port (
			clk					: in std_logic;
			reset					: in std_logic;
			register_clr		: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
);
end holding_register;
 
 architecture circuit of holding_register is
	
	component dff is port(
		clk 	: in std_logic;   
		d	: in  std_logic; 
		q	: out std_logic   
	);
	end component;

	Signal sreg				: std_logic;
begin
	dout <= sreg;
	INST1: dff port map(clk, ((NOT (register_clr OR reset)) AND (sreg OR din)), sreg);
end;