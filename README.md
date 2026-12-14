# luci-app-shadowsocks-u

Router-oriented fork of OpenWrt **`luci-app-shadowsocks-libev`**
(successor UI to the older `shadowsocks/luci-app-shadowsocks`).

- GitHub: https://github.com/lenik/luci-app-shadowsocks-u
- Still configures UCI package **`shadowsocks-libev`** (compatible with stock `ss-*`)
- Section titles show dotted uxp names: `ss_server.uxpserv1.1`, `ss_redir.ss_redir_tcp1.0`, …

## Why fork

Stock LuCI treats every instance as an anonymous short name (`hi`, `local1`).
uxptools OpenWrt profiles use stable IDs (`uxpserv1_1`, `ss_redir_tcp1_0`, …)
so scripts, docs, and LuCI stay aligned. This package keeps the upstream form
model and adds readable titles + room for router defaults.

## Install (without SDK)

```bash
make -C scripts/openwrt/ban2 luci OPENWRT_HOST=ban2
```

Or rsync `htdocs/` + `root/` onto the router and restart `rpcd` / `uhttpd`.

## Layout

| Path | Role |
|------|------|
| `htdocs/.../shadowsocks-u.js` | Shared form helpers (from shadowsocks-libev.js) |
| `htdocs/.../view/shadowsocks-u/` | instances / servers / rules views |
| `root/usr/share/luci/menu.d/` | Services → Shadowsocks-u |
