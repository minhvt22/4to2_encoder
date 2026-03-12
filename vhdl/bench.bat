ghdl -a encoder_4to2.vhd
ghdl -a tb_encoder.vhd
ghdl -e tb_encoder
ghdl -r tb_encoder --vcd=wave.vcd