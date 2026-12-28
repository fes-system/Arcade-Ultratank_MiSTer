-- SPDX-License-Identifier: GPL-3.0-or-later
-- FES: infer Ultra Tank's 128-byte and 1 KiB RAMs without Cyclone III IP.
-- Each access takes one edge and a write returns the new byte.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spram is
    generic (
        widthad_a : natural;
        width_a : natural := 8
    );
    port (
        address : in std_logic_vector(widthad_a-1 downto 0);
        clock : in std_logic;
        data : in std_logic_vector(width_a-1 downto 0);
        wren : in std_logic;
        q : out std_logic_vector(width_a-1 downto 0)
    );
end entity;

architecture rtl of spram is
    type ram_t is array (0 to 2**widthad_a-1) of std_logic_vector(width_a-1 downto 0);
    signal ram : ram_t := (others => (others => '0'));
begin
    process (clock)
    begin
        if rising_edge(clock) then
            if wren = '1' then
                ram(to_integer(unsigned(address))) <= data;
                q <= data;
            else
                q <= ram(to_integer(unsigned(address)));
            end if;
        end if;
    end process;
end architecture;
