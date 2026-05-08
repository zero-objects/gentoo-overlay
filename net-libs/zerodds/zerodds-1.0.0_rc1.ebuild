# Copyright 2026 ZeroDDS Contributors
# Distributed under the terms of the Apache License 2.0

EAPI=8

CRATES=""
inherit cargo

DESCRIPTION="Pure-Rust OMG Data Distribution Service implementation"
HOMEPAGE="https://zerodds.org https://github.com/zero-objects/zero-dds"
SRC_URI="https://github.com/zero-objects/zero-dds/archive/refs/tags/v${PV/_rc/-rc.}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="bridges security xtypes"

# 1.88 ist das MSRV-Feld in Cargo.toml (workspace.package.rust-version).
RDEPEND=""
DEPEND="${RDEPEND}
        >=virtual/rust-1.88
"

S="${WORKDIR}/zero-dds-${PV/_rc/-rc.}"

src_compile() {
        local features=()
        use bridges  && features+=( "all-bridges" )
        use security && features+=( "security" )
        use xtypes   && features+=( "xtypes-full" )
        cargo build --release --workspace || die
}

src_install() {
        # CLI-Daemons + Tools.
        local bin
        for bin in zerodds-{ws,mqtt,coap,amqp,grpc,corba}-bridged \
                   zerodds-{admin,idlc,xmlc,record,replay,bench,monitor,mq,pcap,perf} \
                   zerodds-ros2-shim; do
                if [[ -f target/release/${bin} ]]; then
                        dobin "target/release/${bin}"
                fi
        done

        # Manpages aus packaging/.
        if [[ -d packaging/linux/man ]]; then
                doman packaging/linux/man/*
        fi

        # Default-Konfigs.
        insinto /etc/zerodds
        local cfg
        for cfg in packaging/linux/configs/*.yaml.example; do
                [[ -f ${cfg} ]] && doins "${cfg}"
        done

        # Systemd-Units.
        if [[ -d packaging/linux/systemd ]]; then
                systemd_dounit packaging/linux/systemd/*.service
        fi

        einstalldocs
}

pkg_postinst() {
        elog "ZeroDDS daemons require local IPv4 multicast for SPDP discovery."
        elog "If your firewall blocks multicast, configure unicast peers via"
        elog "ZERODDS_UNICAST_PEERS or in /etc/zerodds/<daemon>.yaml."
        elog ""
        elog "Bridges (CoAP/MQTT/AMQP/gRPC/WebSocket): see"
        elog "  https://github.com/zero-objects/zero-dds/tree/main/documentation/05-integration"
}
