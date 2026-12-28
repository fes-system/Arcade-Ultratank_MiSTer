-- SPDX-License-Identifier: GPL-3.0-or-later
-- FES: infer RAM instead of instantiating the Cyclone V megafunction.
-- All writes use port A. Downloads can run on a different clock from B.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dpram is
    generic (
        addr_width_g : integer := 8;
        data_width_g : integer := 8
    );
    port (
        address_a, address_b : in std_logic_vector(addr_width_g-1 downto 0);
        clock_a, clock_b : in std_logic;
        data_a : in std_logic_vector(data_width_g-1 downto 0);
        enable_a, enable_b : in std_logic := '1';
        wren_a : in std_logic := '0';
        q_a, q_b : out std_logic_vector(data_width_g-1 downto 0)
    );
end entity;

architecture rtl of dpram is
    type ram_t is array (0 to 2**addr_width_g-1) of std_logic_vector(data_width_g-1 downto 0);
    signal ram : ram_t := (others => (others => '0'));
begin
    process (clock_a)
    begin
        if rising_edge(clock_a) and enable_a = '1' then
            if wren_a = '1' then
                ram(to_integer(unsigned(address_a))) <= data_a;
                q_a <= data_a;
            else
                q_a <= ram(to_integer(unsigned(address_a)));
            end if;
        end if;
    end process;

    process (clock_b)
    begin
        if rising_edge(clock_b) and enable_b = '1' then
            q_b <= ram(to_integer(unsigned(address_b)));
        end if;
    end process;
end architecture;
