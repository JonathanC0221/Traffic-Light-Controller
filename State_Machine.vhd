library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

Entity State_Machine IS Port
(
 clk_input, sm_clken, reset : IN std_logic;
 hld_reg_ns, hld_reg_ew 	 : IN std_logic;
 ns_crossing, ew_crossing	 : OUT std_logic;
 ns_reg_clear, ew_reg_clear : OUT std_logic;
 ns_output, ew_output		 : OUT std_logic_vector(2 downto 0); -- GSOLID, ASOLID, RSOLID
 state_num						 : OUT std_logic_vector(3 downto 0)
 );
END ENTITY;
 

 Architecture SM of State_Machine is
 
 
 TYPE STATE_NAMES IS (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15);   -- list all the STATE_NAMES values

 
 SIGNAL current_state, next_state	:  STATE_NAMES;     	-- signals of type STATE_NAMES



 BEGIN

 -------------------------------------------------------------------------------
 --State Machine:
 -------------------------------------------------------------------------------

 -- REGISTER_LOGIC PROCESS EXAMPLE
 
Register_Section: PROCESS (clk_input)  -- this process updates with a clock
BEGIN
	IF(rising_edge(clk_input) AND sm_clken = '1') THEN
		IF (reset = '1') THEN
			current_state <= S0;
		ELSIF (reset = '0') THEN
			current_state <= next_State;
		END IF;
	END IF;
END PROCESS;	



-- TRANSITION LOGIC PROCESS EXAMPLE

Transition_Section: PROCESS (current_state) 

BEGIN
  CASE current_state IS
			WHEN S0 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN -- jump if
					next_state <= S6;
				ELSE
					next_state <= S1;
				END IF;

         WHEN S1 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN
					next_state <= S6;
				ELSE
					next_state <= S2;
				END IF;
				
         WHEN S2 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN
					next_state <= S6;
				ELSE
					next_state <= S3;
				END IF;
				
         WHEN S3 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN
					next_state <= S6;
				ELSE
					next_state <= S4;
				END IF;
				
         WHEN S4 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN
					next_state <= S6;
				ELSE
					next_state <= S5;
				END IF;
				
         WHEN S5 =>
				IF (hld_reg_ew = '1' AND hld_reg_ns = '0') THEN
					next_state <= S6;
				ELSE
					next_state <= S6;
				END IF;
				
         WHEN S6 =>		
				next_state <= S7;
				
         WHEN S7 =>		
				next_state <= S8;
			
			WHEN S8 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S9;
				END IF;
				
			WHEN S9 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S10;
				END IF;
				
			WHEN S10 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S11;
				END IF;
				
			WHEN S11 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S12;
				END IF;
				
			WHEN S12 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S13;
				END IF;
				
			WHEN S13 =>
				IF (hld_reg_ns = '1' AND hld_reg_ew = '0') THEN
					next_state <= S14;
				ELSE
					next_state <= S14;
				END IF;
				
			WHEN S14 =>		
				next_state <= S15;
				
			WHEN S15 =>		
				next_state <= S0;
				
			WHEN OTHERS => -- SHOULD NEVER HIT THIS
				next_state <= S0;
	  END CASE;
 END PROCESS;
 

-- DECODER SECTION PROCESS EXAMPLE (MOORE FORM SHOWN)

Decoder_Section: PROCESS (current_state) 

BEGIN
     CASE current_state IS
	  
         WHEN S0 =>
				-- GFLASH
				ns_crossing <= '0';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0000";
         
			WHEN S1 =>
				-- GFLASH
				ns_crossing <= '0';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";

				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0001";
				
			WHEN S2 =>
				-- GSOLID
				ns_crossing <= '1';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0010";
				
         WHEN S3 =>
				-- GSOLID
				ns_crossing <= '1';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0011";
				
         WHEN S4 =>
				-- GSOLID
				ns_crossing <= '1';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0100";
				
	
         WHEN S5 =>
				-- GSOLID
				ns_crossing <= '1';
				ns_output <= "100";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0101";

				
         WHEN S6 =>
				-- ASOLID
				ns_crossing <= '0';
				ns_output <= "010";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '1';
				
				state_num <= "0110";
				
	
         WHEN S7 =>
				-- ASOLID
				ns_crossing <= '0';
				ns_output <= "010";
				
				-- RSOLID
				ew_crossing <= '0';
				ew_output <= "001";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "0111";
				
	
			WHEN S8 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GFLASH
				ew_crossing <= '0';
				ew_output <= "100";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1000";
				
	
         WHEN S9 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GFLASH
				ew_crossing <= '0';
				ew_output <= "100";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1001";
				
	
         WHEN S10 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GSOLID
				ew_crossing <= '1';
				ew_output <= "100";
			
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				
				state_num <= "1010";
				
	
         WHEN S11 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GSOLID
				ew_crossing <= '1';
				ew_output <= "100";
	
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1011";
				
	
         WHEN S12 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GSOLID
				ew_crossing <= '1';
				ew_output <= "100";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1100";
				
	
         WHEN S13 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- GSOLID
				ew_crossing <= '1';
				ew_output <= "100";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1101";
				
	
         WHEN S14 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- ASOLID
				ew_crossing <= '0';
				ew_output <= "010";
				
				ns_reg_clear <= '1';
				ew_reg_clear <= '0';
				
				state_num <= "1110";
				
	
         WHEN S15 =>
				-- RSOLID
				ns_crossing <= '0';
				ns_output <= "001";
				
				-- ASOLID
				ew_crossing <= '0';
				ew_output <= "010";
			
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				state_num <= "1111";
				
	
         WHEN others => -- SHOULD NEVER HIT THIS
				ns_crossing <= '0';
				ns_output <= "000";
			
				ew_crossing <= '0';
				ew_output <= "000";
				
				ns_reg_clear <= '0';
				ew_reg_clear <= '0';
				
				
				state_num <= "0000";
				
	
	  END CASE;
 END PROCESS;

 END ARCHITECTURE SM;
