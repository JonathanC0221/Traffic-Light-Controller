Library IEEE;
USE IEEE.Std_logic_1164.all;

entity dff_rst is port(
      clk 	: in std_logic;  
		rst 	: in std_logic;  
      din 	: in  std_logic;    
		dout	: out std_logic
   );
end dff_rst;

architecture Behavioral of dff_rst is  
begin  

process (clk) begin 
	if(rising_edge(clk)) then
		if(rst = '1') then 
			dout <= '0';
		else 
			dout <= din; 
		end if;
	end if;       
end process;  
end Behavioral; 