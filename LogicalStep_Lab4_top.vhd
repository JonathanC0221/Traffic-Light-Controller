
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY LogicalStep_Lab4_top IS
   PORT
	(
   clkin_50		: in	std_logic;							-- The 50 MHz FPGA Clockinput
	rst_n			: in	std_logic;							-- The RESET input (ACTIVE LOW)
	pb_n			: in	std_logic_vector(3 downto 0); -- The push-button inputs (ACTIVE LOW)
 	sw   			: in  std_logic_vector(7 downto 0); -- The switch inputs
   leds			: out std_logic_vector(7 downto 0);	-- for displaying the the lab4 project details
	-------------------------------------------------------------
	-- you can add temporary output ports here if you need to debug your design 
	-- or to add internal signals for your simulations
	sm_clken_out		: out std_logic;
	blink_sig_out	   : out std_logic;
	
	NS_a, NS_d, NS_g : out std_logic;
	EW_a, EW_d, EW_g : out std_logic;
	-------------------------------------------------------------
	
   seg7_data 	: out std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  : out	std_logic;							-- seg7 digi selectors
	seg7_char2  : out	std_logic							-- seg7 digi selectors
	);
END LogicalStep_Lab4_top;

ARCHITECTURE SimpleCircuit OF LogicalStep_Lab4_top IS

   component segment7_mux port (
          clk        : in  std_logic := '0';
			 DIN2 		: in  std_logic_vector(6 downto 0);	--bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DIN1 		: in  std_logic_vector(6 downto 0); --bits 6 to 0 represent segments G,F,E,D,C,B,A
			 DOUT			: out	std_logic_vector(6 downto 0);
			 DIG2			: out	std_logic;
			 DIG1			: out	std_logic
   );
   end component;

   component clock_generator port (
			sim_mode			: in boolean;
			reset				: in std_logic;
         clkin      		: in  std_logic;
			sm_clken			: out	std_logic;
			blink		  		: out std_logic
  );
   end component;

   component pb_inverters port (
			pb_n	: in  std_logic_vector (3 downto 0);
			rst_n : in std_logic;
	
			pb	: out	std_logic_vector(3 downto 0);
			rst : out std_logic
	);
   end component;

	
	component synchronizer port(
			clk					: in std_logic;
			reset					: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
	);
   end component;
 
	component holding_register port (
			clk					: in std_logic;
			reset					: in std_logic;
			register_clr		: in std_logic;
			din					: in std_logic;
			dout					: out std_logic
	);
	end component;

	component PB_filters is port (
		clkin				: in std_logic;
		rst_n				: in std_logic;
		pb_n				: in  std_logic_vector (3 downto 0);
		rst_n_filtered	: out std_logic;
		pb_n_filtered	: out	std_logic_vector(3 downto 0)							 
	); 
	end component;
			
	component State_Machine is port (
	 clk_input, sm_clken, reset : IN std_logic;
	 hld_reg_ns, hld_reg_ew 	 : IN std_logic;
	 ns_crossing, ew_crossing	 : OUT std_logic;
	 ns_reg_clear, ew_reg_clear : OUT std_logic;
	 ns_output, ew_output		 : OUT std_logic_vector(2 downto 0); -- GFLASH, GSOLID, ASOLID, RSOLID
	 state_num						 : OUT std_logic_vector(3 downto 0)
	);
	end component;
	
----------------------------------------------------------------------------------------------------
	CONSTANT	sim_mode						: boolean := TRUE; -- set to FALSE for LogicalStep board downloads
	                                                     -- set to TRUE for SIMULATIONS
	
	signal hexNS_7seg, hexEW_7seg	: std_logic_vector(6 downto 0);
	
	SIGNAL sm_clken, blink_sig			: std_logic; 
	
	SIGNAL pb, pb_n_filtered	: std_logic_vector(3 downto 0); -- pb(3) is used as an active-high reset for all registers
	SIGNAL rst, rst_n_filtered	: 	std_logic;
	
	SIGNAL synch_ew, synch_rst, synch_ns : std_logic; -- synch outputs
	
	
	SIGNAL NS_CROSSING, EW_CROSSING: std_logic;
	SIGNAL NS_OUTPUT, EW_OUTPUT : std_logic_vector(2 downto 0); -- GFLASH, GSOLID, ASOLID, RSOLID
	
	SIGNAL hld_reg_ns, hld_reg_ew : std_logic;
	
	SIGNAL ns_reg_clear, ew_reg_clear : std_logic;
	SIGNAL state_num : std_logic_vector(3 downto 0);
BEGIN
----------------------------------------------------------------------------------------------------

sm_clken_out <= sm_clken;
blink_sig_out <= blink_sig;

-- LEDS
leds(1) <= hld_reg_ns;
leds(0) <= NS_CROSSING OR EW_CROSSING;
leds(2) <= sm_clken;
leds(3) <= hld_reg_ew;

--STATE NUMBER
leds(7 downto 4) <= state_num;


INST0: clock_generator 	port map (sim_mode, synch_rst, clkin_50, sm_clken, blink_sig);

INST1: pb_inverters		port map (pb_n_filtered, rst_n_filtered, pb, rst);
INST2: PB_filters 		port map (clkin_50, rst_n, pb_n, rst_n_filtered, pb_n_filtered);

INST3: synchronizer 		port map (clkin_50, synch_rst, pb(1), synch_ew); -- EW
INST4: synchronizer 		port map (clkin_50, synch_rst, rst, synch_rst); -- rst_n
INST5: synchronizer 		port map (clkin_50, synch_rst, pb(0), synch_ns); -- NS

INST6: holding_register port map (clkin_50, synch_rst, '0', synch_ew, hld_reg_ew); -- EW
INST7: holding_register port map (clkin_50, synch_rst, '0', synch_ns, hld_reg_ns); -- NS


INST8: State_Machine 	port map (clkin_50, sm_clken, synch_rst, hld_reg_ns, hld_reg_ew, NS_CROSSING, EW_CROSSING, ns_reg_clear, ew_reg_clear, NS_OUTPUT, EW_OUTPUT, state_num);

hexNS_7seg <= NS_OUTPUT(1) & "00" & NS_OUTPUT(0) & "00" & NS_OUTPUT(2);
hexEW_7seg <= EW_OUTPUT(1) & "00" & EW_OUTPUT(0) & "00" & EW_OUTPUT(2);
INST9: segment7_mux 		port map (clkin_50, hexNS_7seg, hexEW_7seg, seg7_data, seg7_char2, seg7_char1);



END SimpleCircuit;
