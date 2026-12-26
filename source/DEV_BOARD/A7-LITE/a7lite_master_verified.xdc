# ============================================================================
# MicroPhase A7-Lite (XC7A35T / XC7A100T-2FGG484) — Master XDC Constraints
# ============================================================================
# Master constraints file using MicroPhase schematic port naming
# and hardware-verified pin assignments.
#
# Uncomment only the sections/ports used by your top-level module.
# ============================================================================

## ----------------------------------------------------------------------------
## System Clock (50 MHz, U10, Bank 15)
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN J19 [get_ports CLK_50M]
# set_property IOSTANDARD LVCMOS33 [get_ports CLK_50M]
# create_clock -name clk_50m -period 20.000 [get_ports CLK_50M]

## ----------------------------------------------------------------------------
## User LEDs, Push Buttons & Reset (K3)
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN M18 [get_ports LED1]
# set_property PACKAGE_PIN N18 [get_ports LED2]
# set_property IOSTANDARD LVCMOS33 [get_ports {LED1 LED2}]

# set_property PACKAGE_PIN AA1 [get_ports KEY1]
# set_property PACKAGE_PIN W1  [get_ports KEY2]
# set_property IOSTANDARD LVCMOS33 [get_ports {KEY1 KEY2}]
# set_property PULLUP true [get_ports {KEY1 KEY2}]

# set_property PACKAGE_PIN L18 [get_ports RESET]
# set_property IOSTANDARD LVCMOS33 [get_ports RESET]
# set_property PULLUP true [get_ports RESET]

## ----------------------------------------------------------------------------
## USB-UART (CH340E)
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN V2 [get_ports UART_TX]
# set_property PACKAGE_PIN U2 [get_ports UART_RX]
# set_property IOSTANDARD LVCMOS33 [get_ports {UART_TX UART_RX}]

## ----------------------------------------------------------------------------
## QSPI Flash (IS25LP128F)
## Note: QSPI_CLK uses dedicated CCLK (L12); user-mode access requires STARTUPE2.
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN L12 [get_ports QSPI_CLK]
# set_property PACKAGE_PIN T19 [get_ports QSPI_CS]
# set_property PACKAGE_PIN P22 [get_ports QSPI_DQ0]
# set_property PACKAGE_PIN R22 [get_ports QSPI_DQ1]
# set_property PACKAGE_PIN P21 [get_ports QSPI_DQ2]
# set_property PACKAGE_PIN R21 [get_ports QSPI_DQ3]
# set_property IOSTANDARD LVCMOS33 [get_ports {QSPI_CLK QSPI_CS QSPI_DQ0 QSPI_DQ1 QSPI_DQ2 QSPI_DQ3}]

## ----------------------------------------------------------------------------
## HDMI TX (J5, Bank 15)
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN K21 [get_ports HDMI1_D0_P]
# set_property PACKAGE_PIN K22 [get_ports HDMI1_D0_N]
# set_property PACKAGE_PIN J20 [get_ports HDMI1_D1_P]
# set_property PACKAGE_PIN J21 [get_ports HDMI1_D1_N]
# set_property PACKAGE_PIN G17 [get_ports HDMI1_D2_P]
# set_property PACKAGE_PIN G18 [get_ports HDMI1_D2_N]
# set_property PACKAGE_PIN L19 [get_ports HDMI1_CLK_P]
# set_property PACKAGE_PIN L20 [get_ports HDMI1_CLK_N]
# set_property IOSTANDARD TMDS_33 [get_ports {HDMI1_D0_P HDMI1_D0_N HDMI1_D1_P HDMI1_D1_N HDMI1_D2_P HDMI1_D2_N HDMI1_CLK_P HDMI1_CLK_N}]

# set_property PACKAGE_PIN J14 [get_ports HDMI1_I2C_SCL]
# set_property PACKAGE_PIN H14 [get_ports HDMI1_I2C_SDA]
# set_property PACKAGE_PIN H15 [get_ports HDMI1_HPDN]
# set_property IOSTANDARD LVCMOS33 [get_ports {HDMI1_I2C_SCL HDMI1_I2C_SDA HDMI1_HPDN}]
# set_property PULLUP true [get_ports {HDMI1_I2C_SCL HDMI1_I2C_SDA HDMI1_HPDN}]

## ----------------------------------------------------------------------------
## On-board EEPROM I2C
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN J22 [get_ports EEPROM_I2C_SCL]
# set_property PACKAGE_PIN H22 [get_ports EEPROM_I2C_SDA]
# set_property IOSTANDARD LVCMOS33 [get_ports {EEPROM_I2C_SCL EEPROM_I2C_SDA}]
# set_property PULLUP true [get_ports {EEPROM_I2C_SCL EEPROM_I2C_SDA}]

## ----------------------------------------------------------------------------
## MicroSD
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN U7  [get_ports SD_CLK]
# set_property PACKAGE_PIN AA8 [get_ports SD_CMD]
# set_property PACKAGE_PIN W9  [get_ports SD_DATA0]
# set_property PACKAGE_PIN Y9  [get_ports SD_DATA1]
# set_property PACKAGE_PIN Y7  [get_ports SD_DATA2]
# set_property PACKAGE_PIN Y8  [get_ports SD_DATA3]
# set_property IOSTANDARD LVCMOS33 [get_ports {SD_CLK SD_CMD SD_DATA0 SD_DATA1 SD_DATA2 SD_DATA3}]
# set_property PULLUP true [get_ports {SD_CMD SD_DATA0 SD_DATA1 SD_DATA2 SD_DATA3}]
# set_property SLEW FAST [get_ports SD_CLK]

## ----------------------------------------------------------------------------
## Ethernet PHY (RTL8211E, PHYAD=001) — RGMII + MDIO
## Hardware straps: TXDLY=0, RXDLY=0 (use IDELAY on RX and TXDLY/90-deg TXC).
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN K16 [get_ports ETH_TXD0]
# set_property PACKAGE_PIN L15 [get_ports ETH_TXD1]
# set_property PACKAGE_PIN L13 [get_ports ETH_TXD2]
# set_property PACKAGE_PIN M13 [get_ports ETH_TXD3]
# set_property PACKAGE_PIN K17 [get_ports ETH_TXCK]
# set_property PACKAGE_PIN N20 [get_ports ETH_TXCTL]

# set_property PACKAGE_PIN L14 [get_ports ETH_RXD0]
# set_property PACKAGE_PIN M15 [get_ports ETH_RXD1]
# set_property PACKAGE_PIN L16 [get_ports ETH_RXD2]
# set_property PACKAGE_PIN M16 [get_ports ETH_RXD3]
# set_property PACKAGE_PIN K18 [get_ports ETH_RXCK]
# set_property PACKAGE_PIN K19 [get_ports ETH_RXCTL]

# set_property PACKAGE_PIN M22 [get_ports ETH_MDC]
# set_property PACKAGE_PIN M20 [get_ports ETH_MDIO]
# set_property PACKAGE_PIN N22 [get_ports ETH_nRST]

# set_property IOSTANDARD LVCMOS33 [get_ports { \
#   ETH_TXD0 ETH_TXD1 ETH_TXD2 ETH_TXD3 ETH_TXCK ETH_TXCTL \
#   ETH_RXD0 ETH_RXD1 ETH_RXD2 ETH_RXD3 ETH_RXCK ETH_RXCTL \
#   ETH_MDC ETH_MDIO ETH_nRST \
# }]
# set_property SLEW FAST [get_ports {ETH_TXD0 ETH_TXD1 ETH_TXD2 ETH_TXD3 ETH_TXCK ETH_TXCTL}]
# set_property PULLUP true [get_ports ETH_MDIO]
# create_clock -name eth_rxck -period 8.000 [get_ports ETH_RXCK]

## ----------------------------------------------------------------------------
## DDR3 SDRAM (MT41K256M16, Bank 35)
## Note: DDR3_nCS is tied low on-board (not routed from FPGA).
## ----------------------------------------------------------------------------
# set_property PACKAGE_PIN P1 [get_ports DDR3_A0]
# set_property PACKAGE_PIN M6 [get_ports DDR3_A1]
# set_property PACKAGE_PIN K3 [get_ports DDR3_A2]
# set_property PACKAGE_PIN K4 [get_ports DDR3_A3]
# set_property PACKAGE_PIN M5 [get_ports DDR3_A4]
# set_property PACKAGE_PIN J6 [get_ports DDR3_A5]
# set_property PACKAGE_PIN N2 [get_ports DDR3_A6]
# set_property PACKAGE_PIN K6 [get_ports DDR3_A7]
# set_property PACKAGE_PIN P2 [get_ports DDR3_A8]
# set_property PACKAGE_PIN L1 [get_ports DDR3_A9]
# set_property PACKAGE_PIN M2 [get_ports DDR3_A10]
# set_property PACKAGE_PIN P6 [get_ports DDR3_A11]
# set_property PACKAGE_PIN L4 [get_ports DDR3_A12]
# set_property PACKAGE_PIN L5 [get_ports DDR3_A13]
# set_property PACKAGE_PIN N5 [get_ports DDR3_A14]

# set_property PACKAGE_PIN J4 [get_ports DDR3_BA0]
# set_property PACKAGE_PIN R1 [get_ports DDR3_BA1]
# set_property PACKAGE_PIN M1 [get_ports DDR3_BA2]

# set_property PACKAGE_PIN N3 [get_ports DDR3_nCAS]
# set_property PACKAGE_PIN M3 [get_ports DDR3_nRAS]
# set_property PACKAGE_PIN L6 [get_ports DDR3_nWE]
# set_property PACKAGE_PIN N4 [get_ports DDR3_CKE]
# set_property PACKAGE_PIN L3 [get_ports DDR3_ODT]
# set_property PACKAGE_PIN F4 [get_ports DDR3_nRST]

# set_property PACKAGE_PIN P5 [get_ports DDR3_CK_P]
# set_property PACKAGE_PIN P4 [get_ports DDR3_CK_N]

# set_property PACKAGE_PIN B2 [get_ports DDR3_D0]
# set_property PACKAGE_PIN F1 [get_ports DDR3_D1]
# set_property PACKAGE_PIN B1 [get_ports DDR3_D2]
# set_property PACKAGE_PIN D2 [get_ports DDR3_D3]
# set_property PACKAGE_PIN C2 [get_ports DDR3_D4]
# set_property PACKAGE_PIN F3 [get_ports DDR3_D5]
# set_property PACKAGE_PIN A1 [get_ports DDR3_D6]
# set_property PACKAGE_PIN G1 [get_ports DDR3_D7]
# set_property PACKAGE_PIN J5 [get_ports DDR3_D8]
# set_property PACKAGE_PIN G2 [get_ports DDR3_D9]
# set_property PACKAGE_PIN K1 [get_ports DDR3_D10]
# set_property PACKAGE_PIN G3 [get_ports DDR3_D11]
# set_property PACKAGE_PIN H2 [get_ports DDR3_D12]
# set_property PACKAGE_PIN H5 [get_ports DDR3_D13]
# set_property PACKAGE_PIN J1 [get_ports DDR3_D14]
# set_property PACKAGE_PIN H4 [get_ports DDR3_D15]

# set_property PACKAGE_PIN E2 [get_ports DDR3_DM0]
# set_property PACKAGE_PIN H3 [get_ports DDR3_DM1]

# set_property PACKAGE_PIN E1 [get_ports DDR3_DQS_P0]
# set_property PACKAGE_PIN D1 [get_ports DDR3_DQS_N0]
# set_property PACKAGE_PIN K2 [get_ports DDR3_DQS_P1]
# set_property PACKAGE_PIN J2 [get_ports DDR3_DQS_N1]

# set_property IOSTANDARD SSTL15 [get_ports { \
#   DDR3_A0 DDR3_A1 DDR3_A2 DDR3_A3 DDR3_A4 DDR3_A5 DDR3_A6 DDR3_A7 DDR3_A8 DDR3_A9 \
#   DDR3_A10 DDR3_A11 DDR3_A12 DDR3_A13 DDR3_A14 DDR3_BA0 DDR3_BA1 DDR3_BA2 \
#   DDR3_nCAS DDR3_nRAS DDR3_nWE DDR3_CKE DDR3_ODT DDR3_nRST \
#   DDR3_D0 DDR3_D1 DDR3_D2 DDR3_D3 DDR3_D4 DDR3_D5 DDR3_D6 DDR3_D7 \
#   DDR3_D8 DDR3_D9 DDR3_D10 DDR3_D11 DDR3_D12 DDR3_D13 DDR3_D14 DDR3_D15 \
#   DDR3_DM0 DDR3_DM1 \
# }]
# set_property IOSTANDARD DIFF_SSTL15 [get_ports {DDR3_CK_P DDR3_CK_N DDR3_DQS_P0 DDR3_DQS_N0 DDR3_DQS_P1 DDR3_DQS_N1}]
# set_property IN_TERM UNTUNED_SPLIT_40 [get_ports { \
#   DDR3_D0 DDR3_D1 DDR3_D2 DDR3_D3 DDR3_D4 DDR3_D5 DDR3_D6 DDR3_D7 \
#   DDR3_D8 DDR3_D9 DDR3_D10 DDR3_D11 DDR3_D12 DDR3_D13 DDR3_D14 DDR3_D15 \
#   DDR3_DQS_P0 DDR3_DQS_N0 DDR3_DQS_P1 DDR3_DQS_N1 \
# }]

## ----------------------------------------------------------------------------
## GPIO Header JP1 (GPIO1_*) — Default VCCIO_A = 3.3 V
## (Commented JP1_PIN* aliases shown inline)
## ----------------------------------------------------------------------------
# set_property IOSTANDARD LVCMOS33 [get_ports { \
#   GPIO1_0P GPIO1_0N GPIO1_1P GPIO1_1N GPIO1_2P GPIO1_2N GPIO1_3P GPIO1_3N \
#   GPIO1_4P GPIO1_4N GPIO1_5P GPIO1_5N GPIO1_6P GPIO1_6N GPIO1_7P GPIO1_7N \
#   GPIO1_8P GPIO1_8N GPIO1_9P GPIO1_9N GPIO1_10P GPIO1_10N GPIO1_11P GPIO1_11N \
#   GPIO1_12P GPIO1_12N GPIO1_13P GPIO1_13N GPIO1_14P GPIO1_14N GPIO1_15P GPIO1_15N \
#   GPIO1_16P GPIO1_16N GPIO1_17P GPIO1_17N GPIO1_18P GPIO1_18N GPIO1_19P GPIO1_19N \
#   GPIO1_20P GPIO1_20N GPIO1_21P GPIO1_21N \
# }]
# set_property PACKAGE_PIN F13 [get_ports GPIO1_0P]   ;# alias: JP1_PIN1
# set_property PACKAGE_PIN F14 [get_ports GPIO1_0N]   ;# alias: JP1_PIN2
# set_property PACKAGE_PIN E13 [get_ports GPIO1_1P]   ;# alias: JP1_PIN3
# set_property PACKAGE_PIN E14 [get_ports GPIO1_1N]   ;# alias: JP1_PIN4
# set_property PACKAGE_PIN D14 [get_ports GPIO1_2P]   ;# alias: JP1_PIN5
# set_property PACKAGE_PIN D15 [get_ports GPIO1_2N]   ;# alias: JP1_PIN6
# set_property PACKAGE_PIN E16 [get_ports GPIO1_3P]   ;# alias: JP1_PIN7
# set_property PACKAGE_PIN D16 [get_ports GPIO1_3N]   ;# alias: JP1_PIN8
# set_property PACKAGE_PIN D17 [get_ports GPIO1_4P]   ;# alias: JP1_PIN9
# set_property PACKAGE_PIN C17 [get_ports GPIO1_4N]   ;# alias: JP1_PIN10
# JP1_PIN11 : VCC_5V  (non-FPGA power pin 5V input rail)
# JP1_PIN12 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN C13 [get_ports GPIO1_5P]   ;# alias: JP1_PIN13
# set_property PACKAGE_PIN B13 [get_ports GPIO1_5N]   ;# alias: JP1_PIN14
# set_property PACKAGE_PIN A13 [get_ports GPIO1_6P]   ;# alias: JP1_PIN15
# set_property PACKAGE_PIN A14 [get_ports GPIO1_6N]   ;# alias: JP1_PIN16
# set_property PACKAGE_PIN C14 [get_ports GPIO1_7P]   ;# alias: JP1_PIN17
# set_property PACKAGE_PIN C15 [get_ports GPIO1_7N]   ;# alias: JP1_PIN18
# set_property PACKAGE_PIN A15 [get_ports GPIO1_8P]   ;# alias: JP1_PIN19
# set_property PACKAGE_PIN A16 [get_ports GPIO1_8N]   ;# alias: JP1_PIN20
# set_property PACKAGE_PIN B15 [get_ports GPIO1_9P]   ;# alias: JP1_PIN21
# set_property PACKAGE_PIN B16 [get_ports GPIO1_9N]   ;# alias: JP1_PIN22
# set_property PACKAGE_PIN F16 [get_ports GPIO1_10P]  ;# alias: JP1_PIN23
# set_property PACKAGE_PIN E17 [get_ports GPIO1_10N]  ;# alias: JP1_PIN24
# set_property PACKAGE_PIN A18 [get_ports GPIO1_11P]  ;# alias: JP1_PIN25
# set_property PACKAGE_PIN A19 [get_ports GPIO1_11N]  ;# alias: JP1_PIN26
# set_property PACKAGE_PIN B17 [get_ports GPIO1_12P]  ;# alias: JP1_PIN27
# set_property PACKAGE_PIN B18 [get_ports GPIO1_12N]  ;# alias: JP1_PIN28
# JP1_PIN29 : VCC_3V3 (non-FPGA power pin)
# JP1_PIN30 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN B20 [get_ports GPIO1_13P]  ;# alias: JP1_PIN31
# set_property PACKAGE_PIN A20 [get_ports GPIO1_13N]  ;# alias: JP1_PIN32
# set_property PACKAGE_PIN F19 [get_ports GPIO1_14P]  ;# alias: JP1_PIN33
# set_property PACKAGE_PIN F20 [get_ports GPIO1_14N]  ;# alias: JP1_PIN34
# set_property PACKAGE_PIN E19 [get_ports GPIO1_15P]  ;# alias: JP1_PIN35
# set_property PACKAGE_PIN D19 [get_ports GPIO1_15N]  ;# alias: JP1_PIN36
# set_property PACKAGE_PIN C18 [get_ports GPIO1_16P]  ;# alias: JP1_PIN37
# set_property PACKAGE_PIN C19 [get_ports GPIO1_16N]  ;# alias: JP1_PIN38
# set_property PACKAGE_PIN F18 [get_ports GPIO1_17P]  ;# alias: JP1_PIN39
# set_property PACKAGE_PIN E18 [get_ports GPIO1_17N]  ;# alias: JP1_PIN40
# JP1_PIN41 : VCCIO_A (non-FPGA bank reference/power rail for setting JP1 I/O voltage)
# JP1_PIN42 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN D20 [get_ports GPIO1_18P]  ;# alias: JP1_PIN43
# set_property PACKAGE_PIN C20 [get_ports GPIO1_18N]  ;# alias: JP1_PIN44
# set_property PACKAGE_PIN B21 [get_ports GPIO1_19P]  ;# alias: JP1_PIN45
# set_property PACKAGE_PIN A21 [get_ports GPIO1_19N]  ;# alias: JP1_PIN46
# set_property PACKAGE_PIN D21 [get_ports GPIO1_20P]  ;# alias: JP1_PIN47
# set_property PACKAGE_PIN G21 [get_ports GPIO1_20N]  ;# alias: JP1_PIN48
# set_property PACKAGE_PIN C22 [get_ports GPIO1_21P]  ;# alias: JP1_PIN49
# set_property PACKAGE_PIN B22 [get_ports GPIO1_21N]  ;# alias: JP1_PIN50

## ----------------------------------------------------------------------------
## GPIO Header JP2 (GPIO2_*) — 3.3 V
## (Commented JP2_PIN* aliases shown inline)
## ----------------------------------------------------------------------------
# set_property IOSTANDARD LVCMOS33 [get_ports { \
#   GPIO2_0P GPIO2_0N GPIO2_1P GPIO2_1N GPIO2_2P GPIO2_2N GPIO2_3P GPIO2_3N \
#   GPIO2_4P GPIO2_4N GPIO2_5P GPIO2_5N GPIO2_6P GPIO2_6N GPIO2_7P GPIO2_7N \
#   GPIO2_8P GPIO2_8N GPIO2_9P GPIO2_9N GPIO2_10P GPIO2_10N GPIO2_11P GPIO2_11N \
#   GPIO2_12P GPIO2_12N GPIO2_13P GPIO2_13N GPIO2_14P GPIO2_14N GPIO2_15P GPIO2_15N \
#   GPIO2_16P GPIO2_16N GPIO2_17P GPIO2_17N GPIO2_18P GPIO2_18N GPIO2_19P GPIO2_19N \
#   GPIO2_20P GPIO2_20N GPIO2_21P GPIO2_21N \
# }]
# set_property PACKAGE_PIN W21  [get_ports GPIO2_0P]   ;# alias: JP2_PIN1
# set_property PACKAGE_PIN W22  [get_ports GPIO2_0N]   ;# alias: JP2_PIN2
# set_property PACKAGE_PIN N17  [get_ports GPIO2_1P]   ;# alias: JP2_PIN3
# set_property PACKAGE_PIN P17  [get_ports GPIO2_1N]   ;# alias: JP2_PIN4
# set_property PACKAGE_PIN P19  [get_ports GPIO2_2P]   ;# alias: JP2_PIN5
# set_property PACKAGE_PIN R19  [get_ports GPIO2_2N]   ;# alias: JP2_PIN6
# set_property PACKAGE_PIN R18  [get_ports GPIO2_3P]   ;# alias: JP2_PIN7
# set_property PACKAGE_PIN T18  [get_ports GPIO2_3N]   ;# alias: JP2_PIN8
# set_property PACKAGE_PIN T21  [get_ports GPIO2_4P]   ;# alias: JP2_PIN9
# set_property PACKAGE_PIN U21  [get_ports GPIO2_4N]   ;# alias: JP2_PIN10
# JP2_PIN11 : VCC_5V  (non-FPGA power pin 5V input rail)
# JP2_PIN12 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN U22  [get_ports GPIO2_5P]   ;# alias: JP2_PIN13
# set_property PACKAGE_PIN V22  [get_ports GPIO2_5N]   ;# alias: JP2_PIN14
# set_property PACKAGE_PIN Y21  [get_ports GPIO2_6P]   ;# alias: JP2_PIN15
# set_property PACKAGE_PIN Y22  [get_ports GPIO2_6N]   ;# alias: JP2_PIN16
# set_property PACKAGE_PIN AA20 [get_ports GPIO2_7P]   ;# alias: JP2_PIN17
# set_property PACKAGE_PIN AA21 [get_ports GPIO2_7N]   ;# alias: JP2_PIN18
# set_property PACKAGE_PIN AB21 [get_ports GPIO2_8P]   ;# alias: JP2_PIN19
# set_property PACKAGE_PIN AB22 [get_ports GPIO2_8N]   ;# alias: JP2_PIN20
# set_property PACKAGE_PIN AA19 [get_ports GPIO2_9P]   ;# alias: JP2_PIN21
# set_property PACKAGE_PIN AB20 [get_ports GPIO2_9N]   ;# alias: JP2_PIN22
# set_property PACKAGE_PIN U20  [get_ports GPIO2_10P]  ;# alias: JP2_PIN23
# set_property PACKAGE_PIN V20  [get_ports GPIO2_10N]  ;# alias: JP2_PIN24
# set_property PACKAGE_PIN Y18  [get_ports GPIO2_11P]  ;# alias: JP2_PIN25
# set_property PACKAGE_PIN Y19  [get_ports GPIO2_11N]  ;# alias: JP2_PIN26
# set_property PACKAGE_PIN W19  [get_ports GPIO2_12P]  ;# alias: JP2_PIN27
# set_property PACKAGE_PIN W20  [get_ports GPIO2_12N]  ;# alias: JP2_PIN28
# JP2_PIN29 : VCC_3V3 (non-FPGA power pin onboard regulator output)
# JP2_PIN30 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN AA18 [get_ports GPIO2_13P]  ;# alias: JP2_PIN31
# set_property PACKAGE_PIN AB18 [get_ports GPIO2_13N]  ;# alias: JP2_PIN32
# set_property PACKAGE_PIN V18  [get_ports GPIO2_14P]  ;# alias: JP2_PIN33
# set_property PACKAGE_PIN V19  [get_ports GPIO2_14N]  ;# alias: JP2_PIN34
# set_property PACKAGE_PIN V17  [get_ports GPIO2_15P]  ;# alias: JP2_PIN35
# set_property PACKAGE_PIN W17  [get_ports GPIO2_15N]  ;# alias: JP2_PIN36
# set_property PACKAGE_PIN U17  [get_ports GPIO2_16P]  ;# alias: JP2_PIN37
# set_property PACKAGE_PIN U18  [get_ports GPIO2_16N]  ;# alias: JP2_PIN38
# set_property PACKAGE_PIN P14  [get_ports GPIO2_17P]  ;# alias: JP2_PIN39
# set_property PACKAGE_PIN R14  [get_ports GPIO2_17N]  ;# alias: JP2_PIN40
# JP2_PIN41 : NC      (unconnected)
# JP2_PIN42 : GND     (non-FPGA ground pin)
# set_property PACKAGE_PIN P16  [get_ports GPIO2_18P]  ;# alias: JP2_PIN43
# set_property PACKAGE_PIN R17  [get_ports GPIO2_18N]  ;# alias: JP2_PIN44
# set_property PACKAGE_PIN N13  [get_ports GPIO2_19P]  ;# alias: JP2_PIN45
# set_property PACKAGE_PIN N14  [get_ports GPIO2_19N]  ;# alias: JP2_PIN46
# set_property PACKAGE_PIN P15  [get_ports GPIO2_20P]  ;# alias: JP2_PIN47
# set_property PACKAGE_PIN R16  [get_ports GPIO2_20N]  ;# alias: JP2_PIN48
# set_property PACKAGE_PIN AB7  [get_ports GPIO2_21P]  ;# alias: JP2_PIN49
# set_property PACKAGE_PIN AB6  [get_ports GPIO2_21N]  ;# alias: JP2_PIN50
