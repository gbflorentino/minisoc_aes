# Directories
RTL_DIR   = rtl
TB_DIR    = tb
SYNTH_DIR = synth

# Lib
LIB = work

# Files
RTL_FILES = \
	$(RTL_DIR)/minisoc_aes/minisoc_aes_sbox.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_sub_bytes.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_shift_rows.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_mix_columns.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_inv_mix_columns.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_add_round_key.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_sub_word.sv \
  $(RTL_DIR)/minisoc_aes/minisoc_aes_key_exp.sv 

TB_FILES = \
  $(TB_DIR)/minisoc_aes_sbox_tb.sv \
  $(TB_DIR)/minisoc_aes_sub_bytes_tb.sv \
  $(TB_DIR)/minisoc_aes_shift_rows_tb.sv \
	$(TB_DIR)/minisoc_aes_mix_columns_tb.sv \
  $(TB_DIR)/minisoc_aes_key_exp_tb.sv 

PKG_FILES = \
	$(RTL_DIR)/minisoc_aes_pkg.sv

# Test Top-Module
TEST_TOP_MODULE = minisoc_aes_key_exp_tb

# Rules
syntax:
	vlogan -full64 -kdb -sverilog $(PKG_FILES) $(RTL_FILES) $(TB_FILES) +lint=all

compile: syntax
	vcs -full64 -debug_access+all -kdb -top $(TEST_TOP_MODULE) 

run: compile
	./simv
