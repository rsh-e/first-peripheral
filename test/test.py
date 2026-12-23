# Tests for "Your first peripheral" (the coin counter). Run them with: make
# Each test checks one rule from the spec. Your job is to make all 5 PASS.
# You do not need to change this file.

# Tests for the coin counter practice peripheral.
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles
from tqv import TinyQV

PERIPHERAL_NUM = 0

COINS, ADD, CLEAR = 0x00, 0x04, 0x08


async def start(dut):
    cocotb.start_soon(Clock(dut.clk, 100, units="ns").start())
    tqv = TinyQV(dut, PERIPHERAL_NUM)
    await tqv.reset()
    return tqv


@cocotb.test()
async def t1_starts_at_zero(dut):
    tqv = await start(dut)
    assert await tqv.read_byte_reg(COINS) == 0


@cocotb.test()
async def t2_add_coins(dut):
    tqv = await start(dut)
    await tqv.write_byte_reg(ADD, 5)
    assert await tqv.read_byte_reg(COINS) == 5
    await tqv.write_byte_reg(ADD, 3)
    assert await tqv.read_byte_reg(COINS) == 8


@cocotb.test()
async def t3_clear(dut):
    tqv = await start(dut)
    await tqv.write_byte_reg(ADD, 42)
    await tqv.write_byte_reg(CLEAR, 1)
    assert await tqv.read_byte_reg(COINS) == 0


@cocotb.test()
async def t4_leds_show_count(dut):
    tqv = await start(dut)
    await tqv.write_byte_reg(ADD, 0b1010_0101)
    await ClockCycles(dut.clk, 1)
    assert dut.uo_out.value == 0b1010_0101


@cocotb.test()
async def t5_wraps_after_255(dut):
    tqv = await start(dut)
    await tqv.write_byte_reg(ADD, 250)
    await tqv.write_byte_reg(ADD, 10)
    assert await tqv.read_byte_reg(COINS) == 4   # 260 - 256
