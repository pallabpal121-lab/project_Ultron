import os
import random

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge

from model import CounterModel


WIDTH = int(os.getenv("COUNTER_WIDTH", "32"))


async def start_clock(dut, period_ns=10):
    cocotb.start_soon(Clock(dut.i_clk, period_ns, unit="ns").start())


async def apply_reset(dut, cycles=2):
    dut.i_reset.value = 1
    for _ in range(cycles):
        await RisingEdge(dut.i_clk)
    dut.i_reset.value = 0
    await RisingEdge(dut.i_clk)


def check_output(dut, expected):
    actual = int(dut.o_out.value)
    assert actual == expected, f"expected 0x{expected:x}, got 0x{actual:x}"


@cocotb.test()
async def test_reset_clears_counter(dut):
    await start_clock(dut)
    dut.i_reset.value = 1

    for _ in range(3):
        await RisingEdge(dut.i_clk)
        check_output(dut, 0)


@cocotb.test()
async def test_counter_increments_after_reset_release(dut):
    model = CounterModel(WIDTH)

    await start_clock(dut)
    await apply_reset(dut)
    model.apply_reset()

    for _ in range(12):
        await RisingEdge(dut.i_clk)
        expected = model.tick(reset=False)
        check_output(dut, expected)


@cocotb.test()
async def test_randomized_resets_and_counting(dut):
    rng = random.Random(20260528)
    model = CounterModel(WIDTH)

    await start_clock(dut)
    dut.i_reset.value = 1
    await RisingEdge(dut.i_clk)
    model.apply_reset()
    check_output(dut, 0)

    for _ in range(40):
        reset = 1 if rng.randrange(0, 5) == 0 else 0
        dut.i_reset.value = reset
        await RisingEdge(dut.i_clk)
        expected = model.tick(reset=reset)
        check_output(dut, expected)
