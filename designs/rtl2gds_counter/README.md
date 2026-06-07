This is a minimal LibreLane RTL-to-GDS example for the IIC-OSIC-TOOLS container.

Files:
- `counter.v`: RTL
- `counter.json`: LibreLane config
- `pin_order.cfg`: simple pin placement hint
- `run_flow_from_host.sh`: runs the flow inside the active VNC container

Expected flow:
1. Start the VNC container with `./start_vnc.sh` from `~/iic-osic-tools`.
2. Run `./run_flow_from_host.sh` in this directory.
3. Results will appear under `runs/`.
