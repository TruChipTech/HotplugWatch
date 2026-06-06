HotplugWatch — Simple Summary

Version: 1.0.0

This repository provides a single-purpose script, `hotplug-monitor.sh`, for the HotplugWatch project. The script records kernel hotplug invocations into `/tmp/hotplug-monitor.log` as ordered blocks. It is useful for quick debugging when you need to capture the exact environment and arguments the kernel supplies to a user-space hotplug handler.

Summary of tools used

- `hotplug-monitor.sh`: the script that the kernel can invoke for hotplug events.
- `flock`: used (when available) to lock the log file descriptor and serialize writes so concurrent invocations do not interleave lines.
- `printf` / `env` / shell redirection: used to format the block and capture the sorted environment.

Why this is useful

- Provides a simple, human-readable record of each hotplug invocation (timestamp, command, arguments, environment).
- Prevents jumbled/mixed log lines from concurrent kernel invocations using file locking.

Quick usage

Install and enable:

```sh
sudo cp hotplug-monitor.sh /usr/local/bin/
sudo chmod 755 /usr/local/bin/hotplug-monitor.sh
sudo sh -c 'echo /usr/local/bin/hotplug-monitor.sh > /proc/sys/kernel/hotplug'
```

Manual test (runs the script directly and shows log):

```sh
sudo /usr/local/bin/hotplug-monitor.sh test
sudo sed -n '1,200p' /tmp/hotplug-monitor.log
```

Trigger test (real hardware): plug/unplug a USB device and then:

```sh
sudo sed -n '1,400p' /tmp/hotplug-monitor.log
```

Notes

- Root required to set `/proc/sys/kernel/hotplug` and to view/modify `/tmp/hotplug-monitor.log` if owned by root.
- Many modern systems use `udev`; if you see no log entries after device changes, your system may not use the kernel hotplug mechanism. Use `udevadm monitor` to inspect udev events instead.
- To restore a previous handler, write its path back into `/proc/sys/kernel/hotplug`.

If you'd like, I can add a minimal `udev` rule or `systemd` service to capture events more reliably — tell me which you'd prefer.
---

If you want, I can also add a small systemd service file or a sample `udev` rule to capture events more reliably—would you like that?
