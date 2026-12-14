# SPDX-License-Identifier: GPL-2.0-or-later
# Router-oriented fork of OpenWrt luci-app-shadowsocks-libev
# (github.com/lenik/luci-app-shadowsocks-u). Same UCI package
# shadowsocks-libev; predefined uxp section titles (uxpserv1.1, …).

include $(TOPDIR)/rules.mk

LUCI_TITLE:=Shadowsocks-libev (uxp / router)
LUCI_DEPENDS:=+luci-base +shadowsocks-libev-ss-local +shadowsocks-libev-ss-redir +shadowsocks-libev-ss-rules +shadowsocks-libev-ss-server +shadowsocks-libev-ss-tunnel +luci-lib-nixio
LUCI_PKGARCH:=all
PKG_LICENSE:=GPL-2.0-or-later
PKG_NAME:=luci-app-shadowsocks-u

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot only
# When copying via openwrt/ban2 Makefile, htdocs/ and root/ are used directly.
