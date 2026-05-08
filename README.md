# ZeroDDS Gentoo Overlay

Gentoo Linux overlay for [ZeroDDS](https://github.com/zero-objects/zero-dds),
the Pure-Rust OMG Data Distribution Service implementation.

## Usage

Add this overlay via `eselect-repository` (recommended) or `layman`:

```bash
# eselect-repository (modern Gentoo)
eselect repository add zerodds git https://github.com/zero-objects/gentoo-overlay.git
emerge --sync zerodds

# Install
emerge net-libs/zerodds
```

Or via `layman`:
```bash
layman -o https://raw.githubusercontent.com/zero-objects/gentoo-overlay/main/repositories.xml -f -a zerodds
emerge net-libs/zerodds
```

## Available packages

| Atom | Description |
|---|---|
| `net-libs/zerodds` | ZeroDDS DDS library + daemons (CoAP/MQTT/AMQP/gRPC/WebSocket bridges, CLI tools) |

Package versions track upstream
[GitHub releases](https://github.com/zero-objects/zero-dds/releases).
