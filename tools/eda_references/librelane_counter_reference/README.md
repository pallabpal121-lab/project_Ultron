# LibreLane Counter Reference

This is a small RTL-to-GDS reference for the IIC-OSIC-TOOLS / LibreLane environment.

Only the reusable source and config files are kept here. Generated run directories are intentionally ignored because they are large tool outputs and can be regenerated.

## Files

| File | Purpose |
| --- | --- |
| `counter.v` | Simple Verilog counter RTL. |
| `counter.json` | LibreLane configuration. |
| `pin_order.cfg` | Simple pin placement hint. |
| `run_flow_from_host.sh` | Host-side helper for launching the flow in the active VNC container. |

## Expected Flow

1. Start the VNC container from the IIC-OSIC-TOOLS checkout.
2. Set `HOST_DESIGN_DIR` to this folder if it differs from the default.
3. Run `./run_flow_from_host.sh`.
4. Generated results will appear under `runs/`, which is ignored by Git.
