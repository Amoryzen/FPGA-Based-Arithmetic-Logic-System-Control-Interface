library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparator_input is
	generic (
		DATA_WIDTH_ASCII : positive := 32;
		DATA_WIDTH_BCD : positive := 16;
		DATA_WIDTH_BIN : positive := 14
	);
    port (
        ascii_x_input: in std_logic_vector(DATA_WIDTH_ASCII-1 downto 0); -- Input x (ASCII)
        ascii_y_input: in std_logic_vector(DATA_WIDTH_ASCII-1 downto 0); -- Input y (ASCII)
        error_flag: out std_logic  -- Output error flag
    );
end comparator_input;

architecture behavioral of comparator_input is
begin
    process(ascii_x_input, ascii_y_input)
    begin
		if (ascii_x_input'length > DATA_WIDTH_ASCII) or (ascii_y_input'length > DATA_WIDTH_ASCII) then
			error_flag <= '1';
		else
			error_flag <= '0';
		end if;		
    end process;
end Behavioral;